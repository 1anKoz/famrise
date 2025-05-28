import 'package:famrise/shared/core/entities/guidance_tile.dart';
import 'package:famrise/shared/core/enums/guidance_age.dart';

class GuidanceTileService {
  List<GuidanceTile> getGuidancesByAge(GuidanceAge age) {
    return _mockGuidanceTiles().where((tile) => tile.age == age).toList();
  }

  List<GuidanceTile> _mockGuidanceTiles() {
    return [
      GuidanceTile(
        id: '1',
        title: 'Guidance 1',
        description: 'Description for Guidance 1',
        age: GuidanceAge.toddlers,
      ),
      GuidanceTile(
        id: '2',
        title: 'Guidance 2',
        description: 'Description for Guidance 2',
        age: GuidanceAge.preschoolers,
      ),
      GuidanceTile(
        id: '3',
        title: 'Guidance 3',
        description: 'Description for Guidance 3',
        age: GuidanceAge.gradeSchoolers,
      ),
      GuidanceTile(
        id: '4',
        title: 'Guidance 4',
        description: 'Description for Guidance 4',
        age: GuidanceAge.teens,
      ),
      GuidanceTile(
        id: '5',
        title: 'Guidance 5',
        description: 'Description for Guidance 5',
        age: GuidanceAge.youngAdults,
      ),
      GuidanceTile(
        id: '6',
        title: 'Guidance 6',
        description: 'Description for Guidance 6',
        age: GuidanceAge.babies,
      ),
      GuidanceTile(
        id: '7',
        title: 'Guidance 7',
        description: 'Description for Guidance 7',
        age: GuidanceAge.babies,
      ),
      GuidanceTile(
        id: '8',
        title: 'Guidance 8',
        description: 'Description for Guidance 8',
        age: GuidanceAge.babies,
      ),
    ];
  }
}
