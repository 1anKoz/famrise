import 'package:famrise/shared/core/entities/tip.dart';
import 'dart:math';

class TipService {
  final Random _random = Random();
  final List<String> _usedTipIds = [];

  /// Get all tips
  List<Tip> getAllTips() {
    return _mockTips();
  }

  /// Get tip by ID
  Tip getTipById(String id) {
    return _mockTips().firstWhere(
      (tip) => tip.id == id,
      orElse: () => throw Exception('Tip with ID $id not found'),
    );
  }

  /// Get tips by tag
  List<Tip> getTipsByTag(String tag) {
    return _mockTips()
        .where((tip) => tip.tags.contains(tag.toLowerCase()))
        .toList();
  }

  /// Get random tip (ensuring no repetition if possible)
  Tip getRandomTip() {
    final allTips = _mockTips();

    // If we've used all tips, reset the used list
    if (_usedTipIds.length >= allTips.length) {
      _usedTipIds.clear();
    }

    // Filter out used tips
    final availableTips =
        allTips.where((tip) => !_usedTipIds.contains(tip.id)).toList();

    // Select a random tip
    final randomIndex = _random.nextInt(availableTips.length);
    final selectedTip = availableTips[randomIndex];

    // Track this tip as used
    _usedTipIds.add(selectedTip.id);

    return selectedTip;
  }

  /// Clear the used tips history
  void clearHistory() {
    _usedTipIds.clear();
  }

  /// Mock data for tips
  List<Tip> _mockTips() {
    return [
      Tip(
        id: '1',
        content:
            'Practice active listening by giving your full attention when someone is speaking, and responding thoughtfully.',
        tags: ['communication', 'relationships', 'family'],
      ),
      Tip(
        id: '2',
        content:
            'Start the day with a short gratitude practice by naming three things you appreciate about your family.',
        tags: ['gratitude', 'morning routine', 'positivity'],
      ),
      // ... other tips with proper escape characters for apostrophes
      Tip(
        id: '3',
        content:
            'Create a family ritual, like a weekly game night or monthly outing, to strengthen bonds through shared experiences.',
        tags: ['rituals', 'family time', 'connection'],
      ),
      Tip(
        id: '4',
        content:
            'When feeling overwhelmed, take three deep breaths before responding to a stressful situation.',
        tags: ['stress management', 'self-care', 'emotional regulation'],
      ),
      Tip(
        id: '5',
        content:
            'Set aside 10-15 minutes of undivided attention for each family member daily to strengthen individual connections.',
        tags: ['quality time', 'relationships', 'parenting'],
      ),
      Tip(
        id: '6',
        content:
            'Replace "you always" or "you never" statements with specific observations about behaviors to reduce defensiveness.',
        tags: ['communication', 'conflict resolution', 'relationships'],
      ),
      Tip(
        id: '7',
        content:
            'Create a technology-free zone or time period in your home to encourage more face-to-face interaction.',
        tags: ['digital wellness', 'family time', 'connection'],
      ),
      Tip(
        id: '8',
        content:
            'Practice the "sandwich method" when giving feedback: start with positive observation, add constructive feedback, end with encouragement.',
        tags: ['communication', 'parenting', 'relationships'],
      ),
      Tip(
        id: '9',
        content:
            'When disagreeing with your partner, try to understand their perspective before defending your position.',
        tags: ['conflict resolution', 'empathy', 'marriage'],
      ),
      Tip(
        id: '10',
        content:
            'Schedule regular check-ins with your partner about family goals, challenges, and celebrations to stay aligned.',
        tags: ['communication', 'marriage', 'planning'],
      ),
      Tip(
        id: '11',
        content:
            'Respond to children\'s mistakes with curiosity rather than judgment to encourage growth mindset.',
        tags: ['parenting', 'growth mindset', 'emotional intelligence'],
      ),
      Tip(
        id: '12',
        content:
            'Create a family mission statement together to clarify your shared values and goals.',
        tags: ['values', 'planning', 'family identity'],
      ),
    ];
  }
}
