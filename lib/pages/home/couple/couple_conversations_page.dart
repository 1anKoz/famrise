import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/couple_conversation_category.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/models/conversation_category_tile.dart';
import 'package:famrise/shared/core/widgets/category_list.dart';
import 'package:flutter/material.dart';

class CoupleConversationsPage extends StatelessWidget {
  CoupleConversationsPage({super.key});

  final List<ConversationCategoryTile> coupleConversationCategories = [
    ConversationCategoryTile(
      name: 'Daily Life',
      category: CoupleConversationCategory.Activities,
      coverUrl:
          'https://img.freepik.com/free-vector/young-couple-cooking-together-kitchen_74855-5240.jpg',
    ),
    ConversationCategoryTile(
      name: 'Future Plans',
      category: CoupleConversationCategory.Dreams,
      coverUrl:
          'https://img.freepik.com/free-vector/couple-planning-their-wedding_23-2148507022.jpg',
    ),
    ConversationCategoryTile(
      name: 'Relationship',
      category: CoupleConversationCategory.FamilyRelationships,
      coverUrl:
          'https://img.freepik.com/free-vector/hand-drawn-couple-talking-illustration_23-2149163148.jpg',
    ),
    ConversationCategoryTile(
      name: 'Intimacy',
      category: CoupleConversationCategory.Dreams,
      coverUrl:
          'https://img.freepik.com/free-vector/hand-drawn-couple-love_23-2149143548.jpg',
    ),
    ConversationCategoryTile(
      name: 'Finances',
      category: CoupleConversationCategory.Activities,
      coverUrl:
          'https://img.freepik.com/free-vector/family-budget-planning-flat-vector-illustration_74855-4830.jpg',
    ),
    ConversationCategoryTile(
      name: 'Personal Growth',
      category: CoupleConversationCategory.FamilyRelationships,
      coverUrl:
          'https://img.freepik.com/free-vector/therapy-concept-illustration_114360-2965.jpg',
    ),
    ConversationCategoryTile(
      name: 'Intimacy',
      category: CoupleConversationCategory.Dreams,
      coverUrl:
          'https://img.freepik.com/free-vector/hand-drawn-couple-love_23-2149143548.jpg',
    ),
    ConversationCategoryTile(
      name: 'Finances',
      category: CoupleConversationCategory.Activities,
      coverUrl:
          'https://img.freepik.com/free-vector/family-budget-planning-flat-vector-illustration_74855-4830.jpg',
    ),
    ConversationCategoryTile(
      name: 'Personal Growth',
      category: CoupleConversationCategory.FamilyRelationships,
      coverUrl:
          'https://img.freepik.com/free-vector/therapy-concept-illustration_114360-2965.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: CategoryList(
          categories: coupleConversationCategories, mode: Mode.couple),
    );
  }
}
