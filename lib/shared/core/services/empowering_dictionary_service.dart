import 'package:famrise/shared/core/entities/empowering_dictionary.dart';
import 'dart:math';

class EmpoweringDictionaryService {
  final Random _random = Random();
  //TODO: Refactor this
  final List<String> _usedEntryIds = [];

  EmpoweringDictionary getRandomEntry() {
    final allEntries = _mockEntries();

    if (_usedEntryIds.length >= allEntries.length) {
      _usedEntryIds.clear();
    }

    // Filter out used entries
    final availableEntries =
        allEntries.where((entry) => !_usedEntryIds.contains(entry.id)).toList();

    // Select a random entry
    final randomIndex = _random.nextInt(availableEntries.length);
    final selectedEntry = availableEntries[randomIndex];

    // Track this entry as used
    _usedEntryIds.add(selectedEntry.id);

    return selectedEntry;
  }

  void clearHistory() {
    _usedEntryIds.clear();
  }

  List<EmpoweringDictionary> _mockEntries() {
    return [
      EmpoweringDictionary(
        id: '1',
        insteadOf:
            'I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.I have to cook dinner tonight.',
        trySaying:
            'I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.I get to nourish my family with a home-cooked meal tonight.',
        tags: ['reframing', 'gratitude', 'chores'],
      ),
      EmpoweringDictionary(
        id: '2',
        insteadOf: 'My child never listens to me.',
        trySaying:
            'I\'m working on finding effective ways to communicate with my child.',
        tags: ['parenting', 'communication', 'growth mindset'],
      ),
      EmpoweringDictionary(
        id: '3',
        insteadOf: 'I\'m a terrible parent for losing my temper.',
        trySaying:
            'I\'m learning to manage my emotions and working on responding rather than reacting.',
        tags: ['self-compassion', 'parenting', 'emotional regulation'],
      ),
      EmpoweringDictionary(
        id: '4',
        insteadOf:
            'My partner should know what I need without me having to say it.',
        trySaying:
            'I will clearly communicate my needs to my partner so they can understand me better.',
        tags: ['communication', 'relationships', 'expectations'],
      ),
      EmpoweringDictionary(
        id: '5',
        insteadOf: 'I failed at potty training my child.',
        trySaying:
            'We\'re still learning the potty training process and finding what works for us.',
        tags: ['parenting', 'growth mindset', 'developmental milestones'],
      ),
      EmpoweringDictionary(
        id: '6',
        insteadOf: 'I don\'t have time for self-care.',
        trySaying:
            'I prioritize small moments of self-care because I\'m worth it and it helps me be more present.',
        tags: ['self-care', 'boundaries', 'time management'],
      ),
      EmpoweringDictionary(
        id: '7',
        insteadOf: 'My house is always a mess; I\'m so disorganized.',
        trySaying:
            'I\'m creating systems that work for our family\'s unique needs and lifestyle.',
        tags: ['home management', 'self-compassion', 'organization'],
      ),
      EmpoweringDictionary(
        id: '8',
        insteadOf: 'I can\'t believe my child is throwing another tantrum.',
        trySaying:
            'My child is having big feelings and needs support with emotional regulation right now.',
        tags: ['parenting', 'emotional intelligence', 'reframing'],
      ),
      EmpoweringDictionary(
        id: '9',
        insteadOf: 'My partner never helps around the house.',
        trySaying:
            'I\'d like to discuss how we can create a more balanced approach to household responsibilities.',
        tags: ['relationships', 'communication', 'chores'],
      ),
      EmpoweringDictionary(
        id: '10',
        insteadOf: 'I\'m too exhausted to play with my kids.',
        trySaying:
            'I can offer quality connection in small doses that honor my energy levels.',
        tags: ['parenting', 'self-care', 'balance'],
      ),
      EmpoweringDictionary(
        id: '11',
        insteadOf: 'Why can\'t I get everything done like other parents do?',
        trySaying:
            'Every family has different capacities and circumstances. I\'m doing what works for us.',
        tags: ['comparison', 'self-compassion', 'social media'],
      ),
      EmpoweringDictionary(
        id: '12',
        insteadOf: 'I\'m ruining my kids by letting them have screen time.',
        trySaying:
            'I\'m teaching balanced technology use and being intentional about our media choices.',
        tags: ['digital wellness', 'parenting', 'guilt'],
      ),
    ];
  }
}
