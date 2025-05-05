import 'package:famrise/shared/core/entities/card.dart';

class Deck {
  final String id;
  final String name;
  final String description;
  final List<Card> cards;

  Deck(
      {required this.id,
      required this.name,
      required this.description,
      required this.cards});
}
