import 'package:famrise/shared/core/entities/deck.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';

class CoupleDeckService {
  List<CoupleDeck> getDecks(CoupleConversationCategory category) {
    return _getMockDecks().where((deck) => deck.category == category).toList();
  }

  List<CoupleDeck> _getMockDecks() {
    return [
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description:
            'Po uzgodnieniu możliwe są ustalone indywidualnie terminy konsultacji, zarówno osobistych ja i za pomocą platformy Microsoft "Teams".Po uzgodnieniu możliwe są ustalone indywidualnie terminy konsultacji, zarówno osobistych ja i za pomocą platformy Microsoft "Teams".',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '2',
        name: 'Deck 2',
        description: 'Description of Deck 2',
        category: CoupleConversationCategory.familyRelationships,
      ),
      CoupleDeck(
        id: '3',
        name: 'Deck 3',
        description: 'Description of Deck 3',
        category: CoupleConversationCategory.dreams,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
      CoupleDeck(
        id: '1',
        name: 'Deck 1',
        description: 'Description of Deck 1',
        category: CoupleConversationCategory.activities,
      ),
    ];
  }
}
