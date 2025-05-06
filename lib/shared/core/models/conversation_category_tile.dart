import 'package:famrise/shared/core/enums/couple_conversation_category.dart';

class ConversationCategoryTile {
  final String name;
  final CoupleConversationCategory category;
  final String coverUrl;

  ConversationCategoryTile(
      {required this.name, required this.category, required this.coverUrl});
}
