import 'package:famrise/pages/cards_page.dart';
import 'package:famrise/shared/core/entities/deck.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class CoupleDecksPage extends StatelessWidget {
  // Category is needed to pass it later to the service
  final CoupleConversationCategory category;
  final Mode mode = Mode.couple;
  final List<CoupleDeck> decks = [
    CoupleDeck(
      id: '1',
      name: 'Deck 1',
      description: 'Description of Deck 1',
      cards: [],
      category: CoupleConversationCategory.activities,
    ),
    CoupleDeck(
      id: '2',
      name: 'Deck 2',
      description: 'Description of Deck 2',
      cards: [],
      category: CoupleConversationCategory.familyRelationships,
    ),
    CoupleDeck(
      id: '3',
      name: 'Deck 3',
      description: 'Description of Deck 3',
      cards: [],
      category: CoupleConversationCategory.dreams,
    )
  ];

  CoupleDecksPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
        title: CoupleConversationCategoryValues.names[category] ?? '',
        mode: mode,
        child: ListView.separated(
          padding: const EdgeInsets.all(16.0),
          itemCount: decks.length,
          itemBuilder: (context, index) {
            final deck = decks[index];
            return Material(
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
                side: BorderSide(
                  color: mode.color[500]!,
                  width: 1.0,
                ),
              ),
              color: Colors.white,
              child: InkWell(
                onTap: () {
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
                },
                splashColor: mode.color[500]!.withValues(alpha: 0.3),
                highlightColor: mode.color[500]!.withValues(alpha: 0.1),
                //TODO: Fix splash so that it won't be covered by an image
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        CoupleConversationCategoryValues.imageUrls[category]!,
                        width: 100,
                        height: 100,
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              deck.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              deck.description,
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return Padding(padding: const EdgeInsets.all(8.0));
          },
        ));
  }
}
