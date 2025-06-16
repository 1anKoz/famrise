import 'package:famrise/pages/cards_page.dart';
import 'package:famrise/shared/core/entities/deck.dart';
import 'package:famrise/shared/core/enums/family_conversation_category.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/family_deck_service.dart';
import 'package:famrise/shared/core/utils/responsive_utils.dart';
import 'package:famrise/shared/core/widgets/list_item_card.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class FamilyDecksPage extends StatelessWidget {
  final FamilyConversationCategory category;
  final Mode mode = Mode.family;
  late final List<FamilyDeck> decks;

  FamilyDecksPage({super.key, required this.category}) {
    decks = FamilyDeckService().getDecks(category);
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = ResponsiveUtils.isLandscape(context);
    final scaleFactor = ResponsiveUtils.getScaleFactor(context);
    final spacing = 16.0 * scaleFactor;
    return SecondaryLayout(
      title: FamilyConversationCategoryValues.names[category] ?? '',
      mode: mode,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(spacing),
        itemCount: decks.length,
        itemBuilder: (context, index) {
          final deck = decks[index];
          return ListItemCard(
            title: deck.name,
            description: deck.description,
            imageUrl: FamilyConversationCategoryValues.imageUrls[category]!,
            themeColor: mode.color[500]!,
            baseImageWidth: isLandscape ? 150 : 120,
            baseImageHeight: isLandscape ? 112 : 90,
            borderRadius: 8.0 * scaleFactor,
            borderWidth: 1.0 * scaleFactor,
            contentPadding: EdgeInsets.all(8.0 * scaleFactor),
            onTap: () async {
              await Future.delayed(const Duration(milliseconds: 150));
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CardsPage(
                      title: deck.name,
                      deckId: deck.id,
                      mode: mode,
                    ),
                  ),
                );
              }
            },
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(height: spacing);
        },
      ),
    );
  }
}
