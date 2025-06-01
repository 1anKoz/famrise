import 'package:famrise/shared/core/entities/guidance_details.dart';

class GuidanceDetailsService {
  GuidanceDetails getGuidanceByTileId(String tileId) {
    final guidances = _getMockGuidances();
    return guidances.firstWhere(
      (guidance) => guidance.guidanceTileId == tileId,
    );
  }

  List<GuidanceDetails> _getMockGuidances() {
    return [
      GuidanceDetails(
        id: '1',
        note: 'Note for Guidance 1',
        examples: ['Example 1', 'Example 2'],
        benefits: ['Benefit 1', 'Benefit 2'],
        tips: ['Tip 1', 'Tip 2'],
        tags: ['Tag1', 'Tag2'],
        guidanceTileId: '1',
      ),
      GuidanceDetails(
        id: '2',
        note: 'Note for Guidance 2',
        examples: ['Example A', 'Example B'],
        benefits: ['Benefit A', 'Benefit B'],
        tips: ['Tip A', 'Tip B'],
        tags: ['TagA', 'TagB'],
        guidanceTileId: '2',
      ),
      GuidanceDetails(
        id: '3',
        note: 'Note for Guidance 3',
        examples: ['Example X', 'Example Y'],
        benefits: ['Benefit X', 'Benefit Y'],
        tips: ['Tip X', 'Tip Y'],
        tags: ['TagX', 'TagY'],
        guidanceTileId: '3',
      ),
      GuidanceDetails(
        id: '4',
        note: 'Note for Guidance 4',
        examples: ['Example I', 'Example II'],
        benefits: ['Benefit I', 'Benefit II'],
        tips: ['Tip I', 'Tip II'],
        tags: ['TagI', 'TagII'],
        guidanceTileId: '4',
      ),
      GuidanceDetails(
        id: '5',
        note: 'Note for Guidance 5',
        examples: ['Example One', 'Example Two'],
        benefits: ['Benefit One', 'Benefit Two'],
        tips: ['Tip One', 'Tip Two'],
        tags: ['TagOne', 'TagTwo'],
        guidanceTileId: '5',
      ),
      GuidanceDetails(
          id: '6',
          note:
              'To use this class, make sure you set uses-material-design: true in your project\'s pubspec.yaml file in the flutter section. This ensures that the Material Icons font is included in your application. This font is used to display the icons.',
          examples: [
            'Search and find the perfect icon on the Google Fonts website.',
            'Search and find the perfect icon on the Google Fonts website.'
          ],
          benefits: [
            'Use with the Icon class to show specific icons.a',
            'Benefit Beta'
          ],
          tips: [
            'Use with the Icon class to show specific icons.',
            'Use with the Icon class to show specific icons.'
          ],
          tags: ['TagAlpha', 'TagBeta', 'parenting', 'chores', 'misbehaviour'],
          readMoreUrl:
              'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
          guidanceTileId: '6'),
      GuidanceDetails(
        id: '6',
        note: 'Note for Guidance 6',
        examples: ['Example Alpha', 'Example Beta'],
        benefits: ['Benefit Alpha', 'Benefit Beta'],
        tips: ['Tip Alpha', 'Tip Beta'],
        tags: ['TagAlpha', 'TagBeta'],
        guidanceTileId: '7',
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
      ),
      GuidanceDetails(
        id: '6',
        note: 'Note for Guidance 6',
        examples: ['Example Alpha', 'Example Beta'],
        benefits: ['Benefit Alpha', 'Benefit Beta'],
        tips: ['Tip Alpha', 'Tip Beta'],
        tags: ['TagAlpha', 'TagBeta'],
        guidanceTileId: '8',
      ),
      GuidanceDetails(
        id: '6',
        note: 'Note for Guidance 6',
        examples: ['Example Alpha', 'Example Beta'],
        benefits: ['Benefit Alpha', 'Benefit Beta'],
        tips: ['Tip Alpha', 'Tip Beta'],
        tags: ['TagAlpha', 'TagBeta'],
        guidanceTileId: '9',
      ),
    ];
  }
}
