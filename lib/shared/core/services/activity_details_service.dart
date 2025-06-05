import 'package:famrise/shared/core/entities/activity_details.dart';

class ActivityDetailsService {
  ActivityDetails getActivityDetailsByTileId(String activityTileId) {
    return _mockActivityDetails().firstWhere(
      (details) => details.activityTileId == activityTileId,
      orElse: () => throw Exception(
          'Activity details for tile ID $activityTileId not found'),
    );
  }

  // Mock data for activity details
  List<ActivityDetails> _mockActivityDetails() {
    return [
      ActivityDetails(
        id: '1',
        activityTileId: '1',
        note:
            'Family game night promotes friendly competition and teaches important social skills like taking turns and being a good sport. It also creates lasting memories and family traditions.',
        benefits: [
          'Strengthens family bonds',
          'Develops strategic thinking',
          'Teaches handling winning and losing gracefully',
          'Reduces screen time',
          'Improves communication skills'
        ],
      ),
      ActivityDetails(
        id: '2',
        activityTileId: '2',
        note:
            'Nature hikes allow families to disconnect from technology and reconnect with each other. The peaceful setting provides an opportunity for meaningful conversations and shared discoveries.',
        benefits: [
          'Physical exercise for the whole family',
          'Appreciation for nature and environment',
          'Stress reduction',
          'Learning about local flora and fauna',
          'Creating shared experiences'
        ],
      ),
      ActivityDetails(
        id: '3',
        activityTileId: '3',
        note:
            'Cooking together teaches children valuable life skills and gives them a sense of accomplishment. It also introduces them to nutrition concepts and food from different cultures.',
        benefits: [
          'Teaches practical life skills',
          'Improves following directions',
          'Introduces math concepts through measuring',
          'Encourages trying new foods',
          'Creates a sense of contribution to the family'
        ],
      ),
      ActivityDetails(
        id: '4',
        activityTileId: '4',
        note:
            'Movie marathons provide a relaxed environment for family bonding. Choose films with positive messages or themes that can spark meaningful family discussions afterward.',
        benefits: [
          'Relaxed family bonding time',
          'Exposure to different stories and perspectives',
          'Opportunity for family discussions about film themes',
          'Creating shared cultural references',
          'Comfortable way to discuss complex topics'
        ],
      ),
      ActivityDetails(
        id: '5',
        activityTileId: '5',
        note:
            'Arts and crafts activities foster creativity and self-expression. They also develop fine motor skills and patience as children work on projects that require focus and attention to detail.',
        benefits: [
          'Develops creativity and imagination',
          'Improves fine motor skills',
          'Teaches patience and focus',
          'Boosts self-esteem through creating something',
          'Provides keepsakes and mementos'
        ],
      ),
      ActivityDetails(
        id: '6',
        activityTileId: '6',
        note:
            'Backyard camping provides the adventure of camping without the extensive planning. It\'s a great introduction to camping for young children and can become a special family tradition.',
        benefits: [
          'Introduces children to outdoor skills',
          'Creates sense of adventure close to home',
          'Teaches basic survival skills',
          'Opportunity for stargazing and nature observation',
          'Builds resilience and adaptability'
        ],
      ),
    ];
  }
}
