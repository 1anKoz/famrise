import 'package:famrise/shared/core/entities/guidance.dart';
import 'package:famrise/shared/core/enums/guidance_age.dart';

class GuidanceService {
  List<Guidance> getGuidancesByAge(GuidanceAge age) {
    return _getMockGuidances()
        .where((guidance) => guidance.age == age)
        .toList();
  }

  List<Guidance> _getMockGuidances() {
    return [
      Guidance(
        id: '1',
        title: 'Guidance 1',
        description: 'Description of Guidance 1',
        note: 'Note for Guidance 1',
        examples: ['Example 1', 'Example 2'],
        benefits: ['Benefit 1', 'Benefit 2'],
        tips: ['Tip 1', 'Tip 2'],
        tags: ['Tag1', 'Tag2'],
        age: GuidanceAge.toddlers,
      ),
      Guidance(
        id: '2',
        title: 'Guidance 2',
        description: 'Description of Guidance 2',
        note: 'Note for Guidance 2',
        examples: ['Example A', 'Example B'],
        benefits: ['Benefit A', 'Benefit B'],
        tips: ['Tip A', 'Tip B'],
        tags: ['TagA', 'TagB'],
        age: GuidanceAge.preschoolers,
      ),
      Guidance(
        id: '3',
        title: 'Guidance 3',
        description: 'Description of Guidance 3',
        note: 'Note for Guidance 3',
        examples: ['Example X', 'Example Y'],
        benefits: ['Benefit X', 'Benefit Y'],
        tips: ['Tip X', 'Tip Y'],
        tags: ['TagX', 'TagY'],
        age: GuidanceAge.gradeSchoolers,
      ),
      Guidance(
        id: '4',
        title: 'Guidance 4',
        description: 'Description of Guidance 4',
        note: 'Note for Guidance 4',
        examples: ['Example I', 'Example II'],
        benefits: ['Benefit I', 'Benefit II'],
        tips: ['Tip I', 'Tip II'],
        tags: ['TagI', 'TagII'],
        age: GuidanceAge.teens,
      ),
      Guidance(
        id: '5',
        title: 'Guidance 5',
        description: 'Description of Guidance 5',
        note: 'Note for Guidance 5',
        examples: ['Example One', 'Example Two'],
        benefits: ['Benefit One', 'Benefit Two'],
        tips: ['Tip One', 'Tip Two'],
        tags: ['TagOne', 'TagTwo'],
        age: GuidanceAge.youngAdults,
      ),
      Guidance(
        id: '6',
        title: 'Guidance 6',
        description: 'Description of Guidance 6',
        note: 'Note for Guidance 6',
        examples: ['Example Alpha', 'Example Beta'],
        benefits: ['Benefit Alpha', 'Benefit Beta'],
        tips: ['Tip Alpha', 'Tip Beta'],
        tags: ['TagAlpha', 'TagBeta'],
        age: GuidanceAge.babies,
      ),
      Guidance(
        id: '6',
        title: 'Guidance 6',
        description: 'Description of Guidance 6',
        note: 'Note for Guidance 6',
        examples: ['Example Alpha', 'Example Beta'],
        benefits: ['Benefit Alpha', 'Benefit Beta'],
        tips: ['Tip Alpha', 'Tip Beta'],
        tags: ['TagAlpha', 'TagBeta'],
        age: GuidanceAge.babies,
      ),
      Guidance(
        id: '6',
        title: 'Guidance 6',
        description: 'Description of Guidance 6',
        note: 'Note for Guidance 6',
        examples: ['Example Alpha', 'Example Beta'],
        benefits: ['Benefit Alpha', 'Benefit Beta'],
        tips: ['Tip Alpha', 'Tip Beta'],
        tags: ['TagAlpha', 'TagBeta'],
        age: GuidanceAge.babies,
      ),
      Guidance(
        id: '6',
        title: 'Guidance 6',
        description: 'Description of Guidance 6',
        note: 'Note for Guidance 6',
        examples: ['Example Alpha', 'Example Beta'],
        benefits: ['Benefit Alpha', 'Benefit Beta'],
        tips: ['Tip Alpha', 'Tip Beta'],
        tags: ['TagAlpha', 'TagBeta'],
        age: GuidanceAge.babies,
      ),
    ];
  }
}
