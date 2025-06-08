import 'package:famrise/shared/core/entities/conversation_card.dart';

class CardService {
  List<ConversationCard> getCards(String deckId) {
    List<ConversationCard> allCards = _getMockCards();
    return allCards.where((card) => card.deckId == deckId).toList();
  }

  List<ConversationCard> _getMockCards() {
    return [
      ConversationCard(
        id: '1',
        question: 'What is your favorite color?',
        deckId: '1',
      ),
      ConversationCard(
        id: '2',
        question:
            'What is your dream vacation destination?What is your dream vacation destination?What is your dream vacation destination?',
        deckId: '1',
      ),
      ConversationCard(
        id: '3',
        question: 'What is your favorite childhood memory?',
        deckId: '1',
      ),
      ConversationCard(
        id: '4',
        question: 'What is your favorite movie?',
        deckId: '1',
      ),
      ConversationCard(
        id: '5',
        question: 'What is your favorite book?',
        deckId: '1',
      ),
      ConversationCard(
        id: '6',
        question: 'What is your favorite food?',
        deckId: '3',
      ),
      ConversationCard(
        id: '7',
        question: 'What is your favorite hobby?',
        deckId: '3',
      ),
      ConversationCard(
        id: '8',
        question: 'What is your favorite sport?',
        deckId: '3',
      ),
      ConversationCard(
        id: '9',
        question: 'What is your favorite music genre?',
        deckId: '3',
      ),
      ConversationCard(
        id: '10',
        question: 'What is your favorite season?',
        deckId: '3',
      ),
      ConversationCard(
        id: '11',
        question: 'What is your favorite animal?',
        deckId: '2',
      ),
      ConversationCard(
        id: '12',
        question: 'What is your favorite place to visit?',
        deckId: '2',
      ),
      ConversationCard(
        id: '13',
        question: 'What is your favorite time of day?',
        deckId: '2',
      ),
      ConversationCard(
        id: '14',
        question: 'What is your favorite way to relax?',
        deckId: '2',
      ),
      ConversationCard(
        id: '15',
        question: 'What is your favorite way to spend time with family?',
        deckId: '2',
      ),
      ConversationCard(
        id: '16',
        question: 'What is your favorite way to spend time with friends?',
        deckId: '2',
      ),
      ConversationCard(
        id: '16',
        question: 'What is your favorite way to spend time with friends?',
        deckId: '4',
      ),
      ConversationCard(
        id: '17',
        question: 'What is your favorite way to spend time alone?',
        deckId: '4',
      ),
      ConversationCard(
        id: '18',
        question: 'What is your favorite way to spend time with a partner?',
        deckId: '4',
      ),
      ConversationCard(
        id: '19',
        question: 'What is your favorite way to spend time with a pet?',
        deckId: '4',
      ),
      ConversationCard(
        id: '20',
        question: 'What is your favorite way to spend time with friends?',
        deckId: '5',
      ),
      ConversationCard(
        id: '21',
        question: 'What is your favorite way to spend time with family?',
        deckId: '5',
      ),
      ConversationCard(
        id: '22',
        question: 'What is your favorite way to spend time with a partner?',
        deckId: '5',
      ),
      ConversationCard(
        id: '23',
        question: 'What is your favorite way to spend time with a pet?',
        deckId: '5',
      ),
      ConversationCard(
        id: '23',
        question: 'What is your favorite way to spend time with a pet?',
        deckId: '6',
      ),
      ConversationCard(
        id: '24',
        question: 'What is your favorite way to spend time with a partner?',
        deckId: '6',
      ),
      ConversationCard(
        id: '25',
        question: 'What is your favorite way to spend time with family?',
        deckId: '6',
      ),
      ConversationCard(
        id: '26',
        question: 'What is your favorite way to spend time with friends?',
        deckId: '6',
      ),
      ConversationCard(
        id: '27',
        question: 'What is your favorite way to spend time with a partner?',
        deckId: '7',
      ),
      ConversationCard(
        id: '28',
        question: 'What is your favorite way to spend time with a pet?',
        deckId: '7',
      ),
    ];
  }
}
