import 'package:famrise/shared/core/entities/deck.dart';
import 'package:famrise/shared/core/enums/family_conversation_category.dart';

class FamilyDeckService {
  List<FamilyDeck> getDecks(FamilyConversationCategory category) {
    return _getMockDecks().where((deck) => deck.category == category).toList();
  }

  List<FamilyDeck> _getMockDecks() {
    return [
      FamilyDeck(
        id: '4',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: FamilyConversationCategory.dreams,
      ),
      FamilyDeck(
        id: '5',
        name: 'Deck 2',
        description: 'Description of Deck 2',
        category: FamilyConversationCategory.future,
      ),
      FamilyDeck(
        id: '6',
        name: 'Deck 3',
        description: 'Description of Deck 3',
        category: FamilyConversationCategory.relatives,
      ),
    ];
  }
}
