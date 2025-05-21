import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class BeforeChildPage extends StatelessWidget {
  const BeforeChildPage({super.key});
  final Mode mode = Mode.parent;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SecondaryLayout(
      title: "Before child",
      mode: mode,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 20.0, bottom: 40.0),
        itemCount: 10, // Number of zig-zag sections
        itemBuilder: (context, index) {
          final isRightAligned = index % 2 == 0;
          return ZigZagSection(
            isRightAligned: isRightAligned,
            mode: mode,
            screenWidth: screenWidth,
            isFirst: index == 0,
            isLast: index == 9,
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
    final tileWidth = screenWidth * 0.65;
    final sectionHeight = 340.0;
    final tileHeight = 280.0;

    return SizedBox(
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
            left: isRightAligned ? 20.0 : null,
            right: isRightAligned ? null : 20.0,
            top: (sectionHeight - tileHeight) / 2,
            child: Container(
              width: tileWidth,
              height: tileHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: mode.color[500]!,
                  width: 4.0,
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
    );
  }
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

    if (isFirst) {
      // First section starts from the middle top
      path.moveTo(-screenWidth, 0);

      if (isRightAligned) {
        // Draw line to the right edge
        path.lineTo(screenWidth - horizontalPadding - cornerRadius, 0);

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
      } else {
        // Draw line to the left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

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
      } else {
        // Left aligned section - vertical part on left

        // Top horizontal line to left edge
        path.lineTo(horizontalPadding + cornerRadius, 0);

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
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
