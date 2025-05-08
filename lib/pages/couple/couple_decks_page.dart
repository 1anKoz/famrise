import 'package:famrise/shared/core/entities/deck.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class CoupleDecksPage extends StatelessWidget {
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
            return ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: SizedBox(
                  width: 100,
                  height: double.infinity,
                  child: Image.network(
                    'https://img.freepik.com/free-vector/flat-propose-day-illustration_52683-103695.jpg?t=st=1746740583~exp=1746744183~hmac=fbe45be15f91c886cdef8c9d89368f0273614359d930d707df2d86e03487dca7&w=996',
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
                side: BorderSide(
                  color: mode.color[500]!,
                  width: 1.0,
                ),
              ),
              //TODO: Change color that appears while holding on the tile
              splashColor: mode.color[100]!.withValues(alpha: 0.6),
              title: Text(deck.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(deck.description),
                ],
              ),
              onTap: () {
                // Navigate to deck details page
              },
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return Padding(padding: const EdgeInsets.all(8.0));
          },
        ));
  }
}
