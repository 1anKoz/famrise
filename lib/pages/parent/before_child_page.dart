import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class BeforeChildPage extends StatelessWidget {
  const BeforeChildPage({super.key});
  final Mode mode = Mode.parent;

  final int itemCount = 5;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SecondaryLayout(
      title: "Before child",
      mode: mode,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 20.0, bottom: 40.0),
        itemCount: itemCount, // Number of zig-zag sections
        itemBuilder: (context, index) {
          final isRightAligned = index % 2 == 0;
          return ZigZagSection(
            isRightAligned: isRightAligned,
            mode: mode,
            screenWidth: screenWidth,
            isFirst: index == 0,
            isLast: index == itemCount - 1,
          );
        },
      ),
    );
  }
}

class ZigZagSection extends StatelessWidget {
  final bool isRightAligned;
  final Mode mode;
  final double screenWidth;
  final bool isFirst;
  final bool isLast;

  const ZigZagSection({
    required this.isRightAligned,
    required this.mode,
    required this.screenWidth,
    required this.isFirst,
    required this.isLast,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final tileWidth = screenWidth * 0.70;
    // Use standard height for all sections, but add extra container height for last section
    final sectionHeight = 340.0;
    final tileHeight = 280.0;
    final extraBottomSpace = isLast ? 120.0 : 0.0;

    return Column(
      children: [
        SizedBox(
          height: sectionHeight,
          width: screenWidth,
          child: Stack(
            children: [
              // Draw the line for this section
              CustomPaint(
                painter: ZigZagSectionPainter(
                  mode: mode,
                  screenWidth: screenWidth,
                  isRightAligned: isRightAligned,
                  isFirst: isFirst,
                  isLast: isLast,
                ),
                size: Size(screenWidth, sectionHeight),
              ),

              // Add the content tile
              Positioned(
                left: isRightAligned ? 38.0 : null,
                right: isRightAligned ? null : 38.0,
                top: (sectionHeight - tileHeight) / 2,
                child: Container(
                  width: tileWidth,
                  height: tileHeight,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: mode.color[500]!,
                      width: 2.0,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      "Tile ${!isRightAligned ? 'Right' : 'Left'}",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: FamRiseColorPalette.blackGreySwatch[900],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Add extra space and "Done" button for last section
        if (isLast)
          SizedBox(
            height: extraBottomSpace,
            width: screenWidth,
            child: Stack(
              children: [
                // Draw continuation of the vertical line
                CustomPaint(
                  painter: FinalLinePainter(
                    mode: mode,
                    screenWidth: screenWidth,
                  ),
                  size: Size(screenWidth, extraBottomSpace),
                ),

                // Add the "Done" button
                Positioned(
                  bottom: 20.0,
                  left: (screenWidth - 120) / 2, // Center horizontally
                  child: Container(
                    width: 120,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: mode.color[100]!,
                        width: 4.0,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "Done",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: FamRiseColorPalette.blackGreySwatch[900],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class FinalLinePainter extends CustomPainter {
  final Mode mode;
  final double screenWidth;

  FinalLinePainter({
    required this.mode,
    required this.screenWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = mode.color[100]! // Use [500] for better visibility
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke;

    final path = Path();

    // Start from the top middle
    path.moveTo(screenWidth / 2, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ZigZagSectionPainter extends CustomPainter {
  final Mode mode;
  final double screenWidth;
  final bool isRightAligned;
  final bool isFirst;
  final bool isLast;

  ZigZagSectionPainter({
    required this.mode,
    required this.screenWidth,
    required this.isRightAligned,
    required this.isFirst,
    required this.isLast,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = mode.color[100]!
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    final cornerRadius = 20.0;
    final horizontalPadding = 40.0;
    final sectionHeight = size.height;

    // List to store horizontal line segments for arrow placement
    List<_LineSegment> horizontalSegments = [];

    if (isFirst) {
      // First section starts from the middle top
      path.moveTo(-screenWidth, 0);

      if (isRightAligned) {
        // Draw line to the right edge
        path.lineTo(screenWidth - horizontalPadding - cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(_LineSegment(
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
        horizontalSegments.add(_LineSegment(
            screenWidth - horizontalPadding - cornerRadius,
            horizontalPadding + cornerRadius,
            sectionHeight,
            isLeftToRight: false));
      } else {
        // Draw line to the left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(_LineSegment(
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
        horizontalSegments.add(_LineSegment(horizontalPadding + cornerRadius,
            screenWidth - horizontalPadding - cornerRadius, sectionHeight,
            isLeftToRight: true));
      }
    } else if (isLast) {
      // Last section - with corrected path pattern
      double startX = isRightAligned
          ? horizontalPadding + cornerRadius
          : screenWidth - horizontalPadding - cornerRadius;

      path.moveTo(startX, 0);

      if (isRightAligned) {
        // Top horizontal line to right edge
        path.lineTo(screenWidth - horizontalPadding - cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(_LineSegment(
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

        // Horizontal line to middle
        path.lineTo(screenWidth / 2 + cornerRadius, sectionHeight);

        // Store middle horizontal line segment
        horizontalSegments.add(_LineSegment(
            screenWidth - horizontalPadding - cornerRadius,
            screenWidth / 2 + cornerRadius,
            sectionHeight,
            isLeftToRight: false));

        // Rounded corner to turn down
        path.arcToPoint(
          Offset(screenWidth / 2, sectionHeight + cornerRadius),
          radius: Radius.circular(cornerRadius),
          clockwise: false,
        );
      } else {
        // Top horizontal line to left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(_LineSegment(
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

        // Horizontal line to middle
        path.lineTo(screenWidth / 2 - cornerRadius, sectionHeight);

        // Store middle horizontal line segment
        horizontalSegments.add(_LineSegment(horizontalPadding + cornerRadius,
            screenWidth / 2 - cornerRadius, sectionHeight,
            isLeftToRight: true));

        // Rounded corner to turn down
        path.arcToPoint(
          Offset(screenWidth / 2, sectionHeight + cornerRadius),
          radius: Radius.circular(cornerRadius),
        );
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
        horizontalSegments.add(_LineSegment(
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
        horizontalSegments.add(_LineSegment(
            screenWidth - horizontalPadding - cornerRadius,
            horizontalPadding + cornerRadius,
            sectionHeight,
            isLeftToRight: false));
      } else {
        // Left aligned section - vertical part on left

        // Top horizontal line to left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

        // Store top horizontal line segment
        horizontalSegments.add(_LineSegment(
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
        horizontalSegments.add(_LineSegment(horizontalPadding + cornerRadius,
            screenWidth - horizontalPadding - cornerRadius, sectionHeight,
            isLeftToRight: true));
      }
    }

    // Draw the main path
    canvas.drawPath(path, paint);

    // Draw arrows on horizontal segments
    for (var segment in horizontalSegments) {
      if (segment.length > 100) {
        // Only draw arrows on segments long enough to display them
        drawArrowsOnSegment(canvas, segment, paint);
      }
    }
  }

  void drawArrowsOnSegment(Canvas canvas, _LineSegment segment, Paint paint) {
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
class _LineSegment {
  final double startX;
  final double endX;
  final double y;
  final bool isLeftToRight;

  _LineSegment(this.startX, this.endX, this.y, {required this.isLeftToRight});

  double get length => (endX - startX).abs();
}
