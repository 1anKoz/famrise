import 'package:famrise/pages/couple/conversations/couple_decks_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

class CoupleConversationsPage extends StatelessWidget {
  final Mode mode = Mode.couple;
  final categories = CoupleConversationCategory.values;

  const CoupleConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        color: FamRiseColorPalette.blackGreySwatch[50],
        child: GridView.builder(
          padding: const EdgeInsets.all(16.0),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12.0,
            crossAxisSpacing: 12.0,
            childAspectRatio: 4 / 5,
          ),
          itemCount: categories.length,
          itemBuilder: (BuildContext context, int index) {
            final category = categories[index];
            return Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () async {
                  await Future.delayed(const Duration(milliseconds: 150));
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          CoupleDecksPage(category: categories[index]),
                    ),
                  );
                },
                splashColor: mode.color[500]!.withValues(alpha: 0.2),
                highlightColor: mode.color[500]!.withValues(alpha: 0.1),
                child: Ink(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: mode.color[500]!,
                      width: 2.0,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: NetworkImage(CoupleConversationCategoryValues
                          .imageUrls[category]!),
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
                              vertical: 4.0, horizontal: 8.0),
                          decoration: BoxDecoration(
                            color: FamRiseColorPalette.blackGreySwatch[100]!
                                .withValues(alpha: 0.8),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(14),
                              bottomRight: Radius.circular(14),
                            ),
                          ),
                          child: Text(
                            CoupleConversationCategoryValues.names[category]!,
                            style: TextStyle(
                              color: mode.color[700],
                              fontSize: 16.0,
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
          },
        ));
  }
}
