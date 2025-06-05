import 'package:famrise/shared/core/entities/activity_tile.dart';

class ActivityTileService {
  List<ActivityTile> getAllActivityTiles() {
    return _mockActivityTiles();
  }

  // Get activity tile by ID
  ActivityTile getActivityTileById(String id) {
    return _mockActivityTiles().firstWhere(
      (tile) => tile.id == id,
      orElse: () => throw Exception('Activity tile with ID $id not found'),
    );
  }

  // Mock data for activity tiles
  List<ActivityTile> _mockActivityTiles() {
    return [
      ActivityTile(
        id: '1',
        name: 'Family Game Night',
        description:
            'Bring the family together with board games and card games.',
        tags: ['indoor', 'games', 'family', 'evening'],
        imageUrl:
            'https://images.unsplash.com/photo-1551632811-561732d1e306?q=80&w=400',
      ),
      ActivityTile(
        id: '2',
        name: 'Nature Hike',
        description:
            'Explore local trails and connect with nature as a family.',
        tags: ['outdoor', 'exercise', 'nature', 'weekend'],
        imageUrl:
            'https://images.unsplash.com/photo-1551632811-561732d1e306?q=80&w=400',
      ),
      ActivityTile(
        id: '3',
        name: 'Cooking Together',
        description:
            'Prepare a meal as a family and enjoy the fruits of your labor.',
        tags: ['kitchen', 'food', 'learning', 'teamwork'],
        imageUrl:
            'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?q=80&w=400',
      ),
      ActivityTile(
        id: '4',
        name: 'Movie Marathon',
        description:
            'Select a series of family-friendly movies and enjoy them together.',
        tags: ['indoor', 'relaxing', 'entertainment', 'weekend'],
        imageUrl:
            'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=400',
      ),
      ActivityTile(
        id: '5',
        name: 'Arts and Crafts',
        description:
            'Get creative with various art supplies and make something together.',
        tags: ['creative', 'indoor', 'projects', 'afternoon'],
        imageUrl:
            'https://images.unsplash.com/photo-1607457561901-e6ec3a6d16cf?q=80&w=400',
      ),
      ActivityTile(
        id: '6',
        name: 'Backyard Camping',
        description:
            'Set up a tent in your backyard for a family camping adventure.',
        tags: ['outdoor', 'adventure', 'night', 'summer'],
        imageUrl:
            'https://images.unsplash.com/photo-1504851149312-7a075b496cc7?q=80&w=400',
      ),
    ];
  }
}
