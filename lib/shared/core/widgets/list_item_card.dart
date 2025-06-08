import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';

class ListItemCard extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final Color themeColor;
  final VoidCallback onTap;

  final double baseImageWidth;
  final double baseImageHeight;
  final double borderRadius;
  final double borderWidth;
  final EdgeInsetsGeometry contentPadding;

  final double imageAspectRatio;

  final double _baseTitleFontSize = 16.0;
  final double _baseDescriptionFontSize = 14.0;

  const ListItemCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.themeColor,
    required this.onTap,
    this.baseImageWidth = 120,
    this.baseImageHeight = 90,
    this.imageAspectRatio = 4 / 3,
    this.borderRadius = 8.0,
    this.borderWidth = 1.0,
    this.contentPadding = const EdgeInsets.all(8.0),
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final widthScaleFactor = 0.9 + (screenWidth / 2500);
    final heightScaleFactor = 0.9 + (screenHeight / 1500);

    final cardHeight = (baseImageHeight * 1.2) * heightScaleFactor;

    final titleFontSize = _baseTitleFontSize * widthScaleFactor;
    final descriptionFontSize = _baseDescriptionFontSize * widthScaleFactor;

    final horizontalSpacing = 12.0 * widthScaleFactor;
    final verticalSpacing = 6.0 * heightScaleFactor;

    final scaledPadding = contentPadding is EdgeInsets
        ? EdgeInsets.only(
            left: (contentPadding as EdgeInsets).left * widthScaleFactor,
            top: (contentPadding as EdgeInsets).top * heightScaleFactor,
            right: (contentPadding as EdgeInsets).right * widthScaleFactor,
            bottom: (contentPadding as EdgeInsets).bottom * heightScaleFactor,
          )
        : contentPadding;

    return Material(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius * widthScaleFactor),
        side: BorderSide(
          color: themeColor,
          width: borderWidth * (widthScaleFactor * 0.8),
        ),
      ),
      color: FamRiseColorPalette.white,
      child: InkWell(
        onTap: () async {
          await Future.delayed(const Duration(milliseconds: 150));
          onTap();
        },
        splashColor: themeColor.withValues(alpha: 0.3),
        highlightColor: themeColor.withValues(alpha: 0.1),
        child: SizedBox(
          height: cardHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: imageAspectRatio,
                child: Ink.image(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                  child: Container(),
                ),
              ),
              SizedBox(width: horizontalSpacing),
              Expanded(
                child: Padding(
                  padding: scaledPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: verticalSpacing),
                      Text(
                        description,
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: descriptionFontSize,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: horizontalSpacing / 2),
            ],
          ),
        ),
      ),
    );
  }
}
