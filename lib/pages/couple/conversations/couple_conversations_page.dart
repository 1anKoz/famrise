import 'package:famrise/pages/couple/conversations/couple_decks_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/utils/responsive_utils.dart';
import 'package:flutter/material.dart';

class CoupleConversationsPage extends StatelessWidget {
  final Mode mode = Mode.couple;
  final categories = CoupleConversationCategory.values;

  final double _baseTitleFontSize = 16.0;
  final double _baseBorderRadius = 16.0;
  final double _baseBorderWidth = 2.0;

  const CoupleConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isLandscape = ResponsiveUtils.isLandscape(context);
    final scaleFactor = ResponsiveUtils.getScaleFactor(context);

    final titleFontSize = _baseTitleFontSize * scaleFactor;

    final borderRadius = _baseBorderRadius * scaleFactor;
    final borderWidth = _baseBorderWidth * (scaleFactor * 0.8);

    final crossAxisCount = isLandscape ? 4 : 2;
    final aspectRatio = isLandscape ? 1.2 : 0.8;
    final padding = EdgeInsets.all(16.0 * scaleFactor);
    final spacing = 12.0 * scaleFactor;

    return Container(
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: GridView.builder(
        padding: padding,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          childAspectRatio: aspectRatio,
        ),
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {
          final category = categories[index];
          return Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(borderRadius),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () async {
                await Future.delayed(const Duration(milliseconds: 150));
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          CoupleDecksPage(category: categories[index]),
                    ),
                  );
                }
              },
              splashColor: mode.color[500]!.withValues(alpha: 0.3),
              highlightColor: mode.color[500]!.withValues(alpha: 0.1),
              child: Ink(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: mode.color[500]!,
                    width: borderWidth,
                  ),
                  borderRadius: BorderRadius.circular(borderRadius),
                  image: DecorationImage(
                    image: NetworkImage(
                        CoupleConversationCategoryValues.imageUrls[category]!),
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
                        padding: EdgeInsets.symmetric(
                          vertical: 4.0 * scaleFactor,
                          horizontal: 8.0 * scaleFactor,
                        ),
                        decoration: BoxDecoration(
                          color: FamRiseColorPalette.blackGreySwatch[100]!
                              .withValues(alpha: 0.8),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(borderRadius - 2),
                            bottomRight: Radius.circular(borderRadius - 2),
                          ),
                        ),
                        child: Text(
                          CoupleConversationCategoryValues.names[category]!,
                          style: TextStyle(
                            color: mode.color[700],
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
