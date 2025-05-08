import 'package:famrise/shared/core/entities/deck.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:flutter/material.dart';

class CoupleDecksPage extends StatelessWidget {
  final String category;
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
    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: ListView.builder(
        itemCount: decks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(decks[index].name),
            onTap: () {
              // Handle deck selection
            },
          );
        },
      ),
    );
  }
}
