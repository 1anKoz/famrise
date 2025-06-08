import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

class SecondaryMenuSelectionCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final Mode mode;
  final VoidCallback onTap;
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? margin;
  final TextStyle? titleStyle;
  final Color? overlayColor;

  const SecondaryMenuSelectionCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.mode,
    required this.onTap,
    this.height = 150.0,
    this.width,
    this.margin,
    this.titleStyle,
    this.overlayColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTitleStyle = titleStyle ??
        TextStyle(
          color: mode.color[700],
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        );

    final effectiveOverlayColor = overlayColor ??
        FamRiseColorPalette.blackGreySwatch[100]!.withValues(alpha: 0.8);

    return Container(
      margin: margin,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () async {
            await Future.delayed(const Duration(milliseconds: 150));
            onTap();
          },
          splashColor: mode.color[500]!.withValues(alpha: 0.3),
          highlightColor: mode.color[500]!.withValues(alpha: 0.1),
          child: Ink(
            height: height,
            width: width,
            decoration: BoxDecoration(
              border: Border.all(
                color: mode.color[500]!,
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: NetworkImage(imagePath),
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
                      vertical: 4.0,
                      horizontal: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: effectiveOverlayColor,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(14),
                        bottomRight: Radius.circular(14),
                      ),
                    ),
                    child: Text(
                      title,
                      style: effectiveTitleStyle,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
