import 'package:famrise/shared/core/entities/self_care_tile.dart';

class SelfCareTileService {
  List<SelfCareTile> getAllSelfCareTiles() {
    return _mockSelfCareTiles();
  }

  SelfCareTile getSelfCareTileById(String id) {
    return _mockSelfCareTiles().firstWhere(
      (tile) => tile.id == id,
      orElse: () => throw Exception('Self-care tile with ID $id not found'),
    );
  }

  Future<List<SelfCareTile>> getSelfCareTilesPaginated({
    int page = 0,
    int pageSize = 10,
    String? searchQuery,
  }) async {
    //TODO: remove this delay in production
    await Future.delayed(const Duration(milliseconds: 300));

    final allTiles = _mockSelfCareTiles();

    final filteredTiles = searchQuery != null && searchQuery.isNotEmpty
        ? _searchTiles(allTiles, searchQuery)
        : allTiles;

    final startIndex = page * pageSize;
    final endIndex = (startIndex + pageSize) < filteredTiles.length
        ? startIndex + pageSize
        : filteredTiles.length;

    if (startIndex >= filteredTiles.length) {
      return [];
    }

    return filteredTiles.sublist(startIndex, endIndex);
  }

  List<SelfCareTile> _searchTiles(List<SelfCareTile> tiles, String query) {
    final lowerQuery = query.toLowerCase();

    return tiles.where((tile) {
      if (tile.title.toLowerCase().contains(lowerQuery)) {
        return true;
      }

      if (tile.description.toLowerCase().contains(lowerQuery)) {
        return true;
      }

      for (final tag in tile.tags) {
        if (tag.toLowerCase().contains(lowerQuery)) {
          return true;
        }
      }

      return false;
    }).toList();
  }

  List<SelfCareTile> _mockSelfCareTiles() {
    return [
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
      SelfCareTile(
        id: '1',
        title: 'Setting Healthy Boundaries',
        description:
            'Learn how to establish and maintain healthy boundaries with your partner, family, and colleagues.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-protecting-her-personal-data-privacy_74855-11189.jpg?w=740&t=st=1706292532~exp=1706293132~hmac=5ccf2f1ea593a789ef1e9f3e2d8d4a3c6af82fcb489f3c31abd7ab02b9300849',
        tags: ['boundaries', 'relationships', 'mental health', 'communication'],
      ),
      SelfCareTile(
        id: '2',
        title: 'Taking Me-Time Without Guilt',
        description:
            'Strategies for carving out personal time while balancing family responsibilities and avoiding guilt.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['me-time', 'guilt-free', 'parenting', 'self-care', 'balance'],
      ),
      SelfCareTile(
        id: '3',
        title: 'Managing Parental Burnout',
        description:
            'Recognize the signs of parental burnout and discover effective ways to recover and prevent future episodes.',
        imageUrl:
            'https://img.freepik.com/free-vector/modern-style-stress-management-concept_23-2147792464.jpg?w=740&t=st=1706292668~exp=1706293268~hmac=b7c0e84bc58fea44d3de4f75ae4b4a2a1e37fa55089b3dcc6b88acef12f35f3a',
        tags: ['burnout', 'stress', 'parenting', 'mental health', 'recovery'],
      ),
      SelfCareTile(
        id: '4',
        title: 'Mindful Parenting Practices',
        description:
            'Incorporate mindfulness into your parenting approach to reduce stress and improve your connection with your children.',
        imageUrl:
            'https://img.freepik.com/free-vector/peaceful-meditation-concept-illustration_114360-8103.jpg?w=740&t=st=1706292703~exp=1706293303~hmac=86b4f8df8aba58a0f6bd69d30eb1fa63af54be25fc70eef00cc54abfe7c538be',
        tags: [
          'mindfulness',
          'parenting',
          'presence',
          'stress reduction',
          'connection'
        ],
      ),
      SelfCareTile(
        id: '5',
        title: 'Communicating Your Needs Effectively',
        description:
            'Learn how to articulate your needs to your partner and family members in a way that promotes understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/business-team-discussing-ideas-startup_74855-4380.jpg?w=740&t=st=1706292739~exp=1706293339~hmac=fa5e2a62835b27f6dfc33e06f9e86c7e0b5ee9b24ce6bc07ec9dd686d141e6cb',
        tags: [
          'communication',
          'assertiveness',
          'relationships',
          'needs',
          'family'
        ],
      ),
      SelfCareTile(
        id: '6',
        title: 'Creating a Personal Support Network',
        description:
            'Build and nurture relationships that provide emotional support, practical help, and understanding.',
        imageUrl:
            'https://img.freepik.com/free-vector/multicultural-people-standing-together_74855-6583.jpg?w=740&t=st=1706292778~exp=1706293378~hmac=0b75ca4f1a5e5a65e17f7b44be05ede37a03dd01c7a96d5c4cf9cb7c9a3cbd19',
        tags: ['support', 'community', 'relationships', 'social', 'network'],
      ),
      SelfCareTile(
        id: '7',
        title: 'Practicing Self-Compassion',
        description:
            'Learn to treat yourself with the same kindness and understanding you offer to others.',
        imageUrl:
            'https://img.freepik.com/free-vector/woman-meditating-self-acceptance-illustration_23-2148882349.jpg?w=740&t=st=1706292816~exp=1706293416~hmac=9e50d9ab69d51214c0fa16262ed1fbaf5ebad4c3ab9ec7dc2d9307d0cce7da6a',
        tags: [
          'self-compassion',
          'kindness',
          'mental health',
          'acceptance',
          'inner critic'
        ],
      ),
      SelfCareTile(
        id: '8',
        title: 'Managing Digital Overwhelm',
        description:
            'Strategies for creating healthy technology boundaries and reducing information overload.',
        imageUrl:
            'https://img.freepik.com/free-vector/digital-detox-illustration_23-2148816224.jpg?w=740&t=st=1706292847~exp=1706293447~hmac=bd65fbbe7b3f12345aa63df54abfaa5fa4ed8723df7ec80bff65c2a2cbaf8b0a',
        tags: [
          'digital',
          'technology',
          'boundaries',
          'mental health',
          'overload'
        ],
      ),
    ];
  }
}
