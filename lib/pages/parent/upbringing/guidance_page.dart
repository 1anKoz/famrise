import 'package:famrise/pages/parent/upbringing/guidance_tiles_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/guidance_age.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/utils/responsive_utils.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:famrise/shared/core/widgets/zig_zag_layout.dart';
import 'package:flutter/material.dart';

class GuidancePage extends StatelessWidget {
  final Mode mode = Mode.parent;

  const GuidancePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = ResponsiveUtils.getScreenWidth(context);
    final ages = GuidanceAge.values;

    final itemTiles =
        ages.map((age) => _buildAgeTile(context, age, screenWidth)).toList();

    final finalItem = _buildFinalItem(context);

    return SecondaryLayout(
      title: "Guidance",
      mode: mode,
      child: ZigZagLayout(
        items: itemTiles,
        finalItem: finalItem,
        mode: mode,
        // Optional customizations can be added here
        // horizontalPadding: 40.0,
        itemLinePadding: 20.0,
        dotRadius: 12.0,
        // lineWidth: 4.0,
        // cornerRadius: 20.0,
        // sectionHeight: 340.0,
        // finalSectionHeight: 120.0,
        // startWithRightAlign: true,
      ),
    );
  }

  Widget _buildAgeTile(
      BuildContext context, GuidanceAge age, double screenWidth) {
    final tileWidth = screenWidth * 0.70;
    final tileHeight = 280.0;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          await Future.delayed(const Duration(milliseconds: 150));
          if (context.mounted) {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => GuidanceTilesPage(
                        guidanceAge: age,
                        mode: mode,
                      )),
            );
          }
        },
        splashColor: mode.color[500]!.withValues(alpha: 0.3),
        highlightColor: mode.color[500]!.withValues(alpha: 0.1),
        child: Ink(
          width: tileWidth,
          height: tileHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: mode.color[500]!,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image: NetworkImage(GuidanceAgeValues.imageUrls[age]!),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 12.0),
                  decoration: BoxDecoration(
                    color: FamRiseColorPalette.blackGreySwatch[100]!
                        .withValues(alpha: 0.8),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(18),
                      bottomRight: Radius.circular(18),
                    ),
                  ),
                  child: Text(
                    GuidanceAgeValues.names[age]!,
                    style: TextStyle(
                      color: mode.color[700],
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFinalItem(BuildContext context) {
    return SizedBox(
      height: 80.0,
      child: CustomPaint(
        painter: VerticalLinePainter(
          lineColor: mode.color[100]!,
          lineWidth: 4.0,
        ),
        child: Container(),
      ),
    );
  }
}

class VerticalLinePainter extends CustomPainter {
  final Color lineColor;
  final double lineWidth;

  VerticalLinePainter({
    required this.lineColor,
    required this.lineWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = lineWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width / 2, size.height * 3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
