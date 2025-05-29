import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:famrise/shared/core/enums/family_conversation_category.dart';

class CoupleDeck extends _Deck {
  final CoupleConversationCategory category;

  CoupleDeck(
      {required super.id,
      required super.name,
      //TODO: Make it max 100 chars long
      required super.description,
      // required super.cards,
      required this.category});
}

class FamilyDeck extends _Deck {
  final FamilyConversationCategory category;

  FamilyDeck(
      {required super.id,
      required super.name,
      required super.description,
      // required super.cards,
      required this.category});
}

class _Deck {
  final String id;
  final String name;
  final String description;
  // final List<Card> cards;

  _Deck({
    required this.id,
    required this.name,
    required this.description,
    // required this.cards
  });
}
