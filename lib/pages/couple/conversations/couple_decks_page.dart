import 'package:famrise/pages/cards_page.dart';
import 'package:famrise/shared/core/entities/deck.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/couple_deck_service.dart';
import 'package:famrise/shared/core/widgets/list_item_card.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class CoupleDecksPage extends StatelessWidget {
  final CoupleConversationCategory category;
  final Mode mode = Mode.couple;
  late final List<CoupleDeck> decks;

  CoupleDecksPage({super.key, required this.category}) {
    decks = CoupleDeckService().getDecks(category);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: CoupleConversationCategoryValues.names[category] ?? '',
      mode: mode,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        itemCount: decks.length,
        itemBuilder: (context, index) {
          final deck = decks[index];
          return ListItemCard(
            title: deck.name,
            description: deck.description,
            imageUrl: CoupleConversationCategoryValues.imageUrls[category]!,
            themeColor: mode.color[500]!,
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
          return const SizedBox(height: 16.0);
        },
      ),
    );
  }
}
