import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/utils/responsive_utils.dart';
import 'package:flutter/material.dart';

class ZigZagLayout extends StatelessWidget {
  /// The items to display in the zigzag layout
  final List<Widget> items;

  /// The final item displayed at the bottom of the zigzag (optional)
  final Widget? finalItem;

  /// The app mode, used for coloring
  final Mode mode;

  /// The padding between the zigzag line and the screen edge
  final double horizontalPadding;

  /// The padding between items and the zigzag line
  final double itemLinePadding;

  final double dotRadius;

  /// The width of the zigzag line
  final double lineWidth;

  /// The radius of the corners in the zigzag
  final double cornerRadius;

  /// The standard height for each section
  final double sectionHeight;

  /// The height of the final section (if finalItem is provided)
  final double finalSectionHeight;

  /// Whether to start the zigzag with right-aligned item (otherwise starts left)
  final bool startWithRightAlign;

  /// Custom color for the zigzag line (if null, uses mode.color[100])
  final Color? lineColor;

  const ZigZagLayout({
    super.key,
    required this.items,
    required this.mode,
    this.finalItem,
    this.horizontalPadding = 40.0,
    this.itemLinePadding = 38.0,
    this.dotRadius = 8.0,
    this.lineWidth = 4.0,
    this.cornerRadius = 20.0,
    this.sectionHeight = 340.0,
    this.finalSectionHeight = 120.0,
    this.startWithRightAlign = true,
    this.lineColor,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = ResponsiveUtils.getScreenWidth(context);

    return ListView.builder(
      padding: const EdgeInsets.only(top: 20.0, bottom: 40.0),
      itemCount: items.length + (finalItem != null ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < items.length) {
          final isRightAligned =
              startWithRightAlign ? index % 2 == 0 : index % 2 != 0;
          final isFirst = index == 0;
          // Special handling for the last section before finalItem
          final isLast =
              finalItem == null ? (index == items.length - 1) : false;

          // Special handling for the section before finalItem
          final isPreFinal = finalItem != null && index == items.length - 1;

          return ZigZagSection(
            item: items[index],
            isRightAligned: isRightAligned,
            mode: mode,
            screenWidth: screenWidth,
            isFirst: isFirst,
            isLast: isLast,
            isPreFinal: isPreFinal,
            horizontalPadding: horizontalPadding,
            itemLinePadding: itemLinePadding,
            dotRadius: dotRadius,
            lineWidth: lineWidth,
            cornerRadius: cornerRadius,
            sectionHeight: sectionHeight,
            lineColor: lineColor ?? mode.color[100]!,
          );
        } else {
          // This is the final item section
          return FinalSection(
            finalItem: finalItem!,
            mode: mode,
            screenWidth: screenWidth,
            sectionHeight: finalSectionHeight,
            lineColor: lineColor ?? mode.color[100]!,
            lineWidth: lineWidth,
          );
        }
      },
    );
  }
}

class ZigZagSection extends StatelessWidget {
  final Widget item;
  final bool isRightAligned;
  final Mode mode;
  final double screenWidth;
  final bool isFirst;
  final bool isLast;
  final bool isPreFinal;
  final double horizontalPadding;
  final double itemLinePadding;
  final double dotRadius;
  final double lineWidth;
  final double cornerRadius;
  final double sectionHeight;
  final Color lineColor;

  const ZigZagSection({
    required this.item,
    required this.isRightAligned,
    required this.mode,
    required this.screenWidth,
    required this.isFirst,
    required this.isLast,
    this.isPreFinal = false, // Default to false
    required this.horizontalPadding,
    required this.itemLinePadding,
    required this.dotRadius,
    required this.lineWidth,
    required this.cornerRadius,
    required this.sectionHeight,
    required this.lineColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: sectionHeight,
      width: screenWidth,
      child: Stack(
        children: [
          // Draw the line for this section
          CustomPaint(
            painter: ZigZagSectionPainter(
              lineColor: lineColor,
              screenWidth: screenWidth,
              isRightAligned: isRightAligned,
              isFirst: isFirst,
              isLast: isLast,
              isPreFinal: isPreFinal, // Pass the new flag
              horizontalPadding: horizontalPadding,
              dotRadius: dotRadius,
              lineWidth: lineWidth,
              cornerRadius: cornerRadius,
            ),
            size: Size(screenWidth, sectionHeight),
          ),

          // Position the content item
          Positioned(
            left: isRightAligned ? itemLinePadding : null,
            right: isRightAligned ? null : itemLinePadding,
            top: 0,
            bottom: 0,
            child: Center(child: item),
          ),
        ],
      ),
    );
  }
}

class FinalSection extends StatelessWidget {
  final Widget finalItem;
  final Mode mode;
  final double screenWidth;
  final double sectionHeight;
  final Color lineColor;
  final double lineWidth;

  const FinalSection({
    required this.finalItem,
    required this.mode,
    required this.screenWidth,
    required this.sectionHeight,
    required this.lineColor,
    required this.lineWidth,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: sectionHeight,
      width: screenWidth,
      child: Stack(
        children: [
          Center(child: finalItem),
        ],
      ),
    );
  }
}

class ZigZagSectionPainter extends CustomPainter {
  final Color lineColor;
  final double screenWidth;
  final bool isRightAligned;
  final bool isFirst;
  final bool isLast;
  final bool isPreFinal;
  final double horizontalPadding;
  final double dotRadius;
  final double lineWidth;
  final double cornerRadius;

  ZigZagSectionPainter({
    required this.lineColor,
    required this.screenWidth,
    required this.isRightAligned,
    required this.isFirst,
    required this.isLast,
    this.isPreFinal = false,
    required this.horizontalPadding,
    required this.dotRadius,
    required this.lineWidth,
    required this.cornerRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke;

    final path = Path();
    final sectionHeight = size.height;

    // List to store horizontal line segments for arrow placement
    List<LineSegment> horizontalSegments = [];

    if (isFirst) {
      // First section starts from the middle top
      path.moveTo(-screenWidth, 0);

      if (isRightAligned) {
        // Draw line to the right edge
        path.lineTo(screenWidth - horizontalPadding - cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(LineSegment(
            -screenWidth, screenWidth - horizontalPadding - cornerRadius, 0,
            isLeftToRight: true));

        // Draw top-right rounded corner
        path.arcToPoint(
          Offset(screenWidth - horizontalPadding, cornerRadius),
          radius: Radius.circular(cornerRadius),
          clockwise: true,
        );

        // Vertical line down on right side
        path.lineTo(
            screenWidth - horizontalPadding, sectionHeight - cornerRadius);

        // Rounded corner from right-down to bottom-right
        path.arcToPoint(
          Offset(screenWidth - horizontalPadding - cornerRadius, sectionHeight),
          radius: Radius.circular(cornerRadius),
          clockwise: true,
        );

        // Bottom horizontal line to left
        path.lineTo(horizontalPadding + cornerRadius, sectionHeight);

        // Store bottom horizontal line segment
        horizontalSegments.add(LineSegment(
            screenWidth - horizontalPadding - cornerRadius,
            horizontalPadding + cornerRadius,
            sectionHeight,
            isLeftToRight: false));
      } else {
        // Draw line to the left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(LineSegment(
            -screenWidth, horizontalPadding + cornerRadius, 0,
            isLeftToRight: true));

        // Draw top-left rounded corner
        path.arcToPoint(
          Offset(horizontalPadding, cornerRadius),
          radius: Radius.circular(cornerRadius),
          clockwise: false,
        );

        // Vertical line down on left side
        path.lineTo(horizontalPadding, sectionHeight - cornerRadius);

        // Rounded corner from left-down to bottom-left
        path.arcToPoint(
          Offset(horizontalPadding + cornerRadius, sectionHeight),
          radius: Radius.circular(cornerRadius),
          clockwise: false,
        );

        // Bottom horizontal line to right
        path.lineTo(
            screenWidth - horizontalPadding - cornerRadius, sectionHeight);

        // Store bottom horizontal line segment
        horizontalSegments.add(LineSegment(horizontalPadding + cornerRadius,
            screenWidth - horizontalPadding - cornerRadius, sectionHeight,
            isLeftToRight: true));
      }
    } else if (isLast || isPreFinal) {
      // Handle both true last section and section before final item
      double startX = isRightAligned
          ? horizontalPadding + cornerRadius
          : screenWidth - horizontalPadding - cornerRadius;

      path.moveTo(startX, 0);

      if (isRightAligned) {
        // Top horizontal line to right edge
        path.lineTo(screenWidth - horizontalPadding - cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(LineSegment(
            startX, screenWidth - horizontalPadding - cornerRadius, 0,
            isLeftToRight: true));

        // Top-right rounded corner
        path.arcToPoint(
          Offset(screenWidth - horizontalPadding, cornerRadius),
          radius: Radius.circular(cornerRadius),
          clockwise: true,
        );

        // Vertical line down on right side (partial)
        path.lineTo(
            screenWidth - horizontalPadding, sectionHeight - cornerRadius);

        // Rounded corner to turn inward
        path.arcToPoint(
          Offset(screenWidth - horizontalPadding - cornerRadius, sectionHeight),
          radius: Radius.circular(cornerRadius),
          clockwise: true,
        );

        if (isPreFinal) {
          // For section before final item, draw to exact middle minus corner radius
          path.lineTo(
              screenWidth / 2 + (isRightAligned ? cornerRadius : -cornerRadius),
              sectionHeight);

          // Store middle horizontal line segment
          horizontalSegments.add(LineSegment(
              isRightAligned
                  ? screenWidth - horizontalPadding - cornerRadius
                  : horizontalPadding + cornerRadius,
              screenWidth / 2 + (isRightAligned ? cornerRadius : -cornerRadius),
              sectionHeight,
              isLeftToRight: isRightAligned ? false : true));

          // Add the rounded corner to turn down
          path.arcToPoint(
            Offset(screenWidth / 2, sectionHeight + cornerRadius),
            radius: Radius.circular(cornerRadius),
            clockwise: isRightAligned ? false : true,
          );
        } else {
          // For last section (no final item), draw to left side
          path.lineTo(horizontalPadding + cornerRadius, sectionHeight);

          // Store bottom horizontal line segment
          horizontalSegments.add(LineSegment(
              screenWidth - horizontalPadding - cornerRadius,
              horizontalPadding + cornerRadius,
              sectionHeight,
              isLeftToRight: false));
        }
      } else {
        // Top horizontal line to left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(LineSegment(
            startX, horizontalPadding + cornerRadius, 0,
            isLeftToRight: false));

        // Top-left rounded corner
        path.arcToPoint(
          Offset(horizontalPadding, cornerRadius),
          radius: Radius.circular(cornerRadius),
          clockwise: false,
        );

        // Vertical line down on left side (partial)
        path.lineTo(horizontalPadding, sectionHeight - cornerRadius);

        // Rounded corner to turn inward
        path.arcToPoint(
          Offset(horizontalPadding + cornerRadius, sectionHeight),
          radius: Radius.circular(cornerRadius),
          clockwise: false,
        );

        if (isPreFinal) {
          // For section before final item, draw to exact middle minus corner radius
          path.lineTo(screenWidth / 2 - cornerRadius, sectionHeight);

          // Store middle horizontal line segment
          horizontalSegments.add(LineSegment(horizontalPadding + cornerRadius,
              screenWidth / 2 - cornerRadius, sectionHeight,
              isLeftToRight: true));

          // Add the rounded corner to turn down
          path.arcToPoint(
            Offset(screenWidth / 2, sectionHeight + cornerRadius),
            radius: Radius.circular(cornerRadius),
            clockwise: true,
          );
        }
      }
    } else {
      // Non-first sections start from where the previous section ended
      double startX = isRightAligned
          ? horizontalPadding + cornerRadius
          : screenWidth - horizontalPadding - cornerRadius;

      path.moveTo(startX, 0);

      if (isRightAligned) {
        // Right aligned section - vertical part on right

        // Top horizontal line to right edge
        path.lineTo(screenWidth - horizontalPadding - cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(LineSegment(
            startX, screenWidth - horizontalPadding - cornerRadius, 0,
            isLeftToRight: true));

        // Top-right rounded corner
        path.arcToPoint(
          Offset(screenWidth - horizontalPadding, cornerRadius),
          radius: Radius.circular(cornerRadius),
          clockwise: true,
        );

        // Vertical line down on right side
        path.lineTo(
            screenWidth - horizontalPadding, sectionHeight - cornerRadius);

        // Rounded corner from right-down to bottom-right
        path.arcToPoint(
          Offset(screenWidth - horizontalPadding - cornerRadius, sectionHeight),
          radius: Radius.circular(cornerRadius),
          clockwise: true,
        );

        // Bottom horizontal line to left
        path.lineTo(horizontalPadding + cornerRadius, sectionHeight);

        // Store bottom horizontal line segment
        horizontalSegments.add(LineSegment(
            screenWidth - horizontalPadding - cornerRadius,
            horizontalPadding + cornerRadius,
            sectionHeight,
            isLeftToRight: false));
      } else {
        // Left aligned section - vertical part on left

        // Top horizontal line to left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(LineSegment(
            startX, horizontalPadding + cornerRadius, 0,
            isLeftToRight: false));

        // Top-left rounded corner
        path.arcToPoint(
          Offset(horizontalPadding, cornerRadius),
          radius: Radius.circular(cornerRadius),
          clockwise: false,
        );

        // Vertical line down on left side
        path.lineTo(horizontalPadding, sectionHeight - cornerRadius);

        // Rounded corner from left-down to bottom-left
        path.arcToPoint(
          Offset(horizontalPadding + cornerRadius, sectionHeight),
          radius: Radius.circular(cornerRadius),
          clockwise: false,
        );

        // Bottom horizontal line to right
        path.lineTo(
            screenWidth - horizontalPadding - cornerRadius, sectionHeight);

        // Store bottom horizontal line segment
        horizontalSegments.add(LineSegment(horizontalPadding + cornerRadius,
            screenWidth - horizontalPadding - cornerRadius, sectionHeight,
            isLeftToRight: true));
      }
    }

    canvas.drawPath(path, paint);

    // Draw arrows on horizontal segments
    for (var segment in horizontalSegments) {
      if (segment.length > 100) {
        drawArrowsOnSegment(canvas, segment, paint);
      }
    }

    // Now add dots at specific vertical line positions
    final dotPaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.fill;

    // Draw dots based on the current section type
    if (isFirst) {
      if (isRightAligned) {
        // Dot on the right vertical line
        canvas.drawCircle(
            Offset(screenWidth - horizontalPadding,
                (sectionHeight + cornerRadius) / 2),
            dotRadius,
            dotPaint);
      } else {
        // Dot on the left vertical line
        canvas.drawCircle(
            Offset(horizontalPadding, (sectionHeight + cornerRadius) / 2),
            dotRadius,
            dotPaint);
      }
    } else {
      // Middle sections
      if (isRightAligned) {
        // Dot on the right vertical line
        canvas.drawCircle(
            Offset(screenWidth - horizontalPadding,
                (sectionHeight + cornerRadius) / 2),
            dotRadius,
            dotPaint);
      } else {
        // Dot on the left vertical line
        canvas.drawCircle(
            Offset(horizontalPadding, (sectionHeight + cornerRadius) / 2),
            dotRadius,
            dotPaint);
      }
    }
  }

  void drawArrowsOnSegment(Canvas canvas, LineSegment segment, Paint paint) {
    final arrowSize = 20.0;

    // Calculate middle point for arrow placement
    double midX = (segment.startX + segment.endX) / 2;

    final arrowPath = Path();
    if (segment.isLeftToRight) {
      // Left to right arrow
      arrowPath.moveTo(midX - arrowSize, segment.y - arrowSize / 2);
      arrowPath.lineTo(midX, segment.y);
      arrowPath.lineTo(midX - arrowSize, segment.y + arrowSize / 2);
    } else {
      // Right to left arrow
      arrowPath.moveTo(midX + arrowSize, segment.y - arrowSize / 2);
      arrowPath.lineTo(midX, segment.y);
      arrowPath.lineTo(midX + arrowSize, segment.y + arrowSize / 2);
    }

    canvas.drawPath(arrowPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Helper class to store horizontal line segment information
class LineSegment {
  final double startX;
  final double endX;
  final double y;
  final bool isLeftToRight;

  LineSegment(this.startX, this.endX, this.y, {required this.isLeftToRight});

  double get length => (endX - startX).abs();
}
