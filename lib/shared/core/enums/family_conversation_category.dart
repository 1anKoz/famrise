enum FamilyConversationCategory { dreams, future, relatives }

class FamilyConversationCategoryValues {
  static const Map<FamilyConversationCategory, String> names = {
    FamilyConversationCategory.dreams: "Dreams",
    FamilyConversationCategory.future: "Future",
    FamilyConversationCategory.relatives: "Relatives",
  };

  static const Map<FamilyConversationCategory, String> imageUrls = {
    FamilyConversationCategory.dreams:
        'https://img.freepik.com/free-vector/dreaming-concept-illustration_114360-1731.jpg',
    FamilyConversationCategory.future:
        'https://img.freepik.com/free-vector/future-technology-concept-illustration_114360-1732.jpg',
    FamilyConversationCategory.relatives:
        'https://img.freepik.com/free-vector/big-happy-family-portrait_74855-5255.jpg',
  };
}
