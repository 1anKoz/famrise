import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';

class ListItemCard extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final Color themeColor;
  final VoidCallback onTap;
  final double imageWidth;
  final double imageHeight;
  final double borderRadius;
  final double borderWidth;
  final EdgeInsetsGeometry contentPadding;

  const ListItemCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.themeColor,
    required this.onTap,
    this.imageWidth = 100,
    this.imageHeight = 100,
    this.borderRadius = 8.0,
    this.borderWidth = 1.0,
    this.contentPadding = const EdgeInsets.all(8.0),
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: BorderSide(
          color: themeColor,
          width: borderWidth,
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Ink.image(
              image: NetworkImage(imageUrl),
              width: imageWidth,
              height: imageHeight,
              fit: BoxFit.cover,
              child: Container(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: contentPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
