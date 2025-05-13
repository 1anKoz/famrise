enum CoupleConversationCategory {
  // Chores,
  // FreeTime,
  activities,
  // School,
  // Friends,
  familyRelationships,
  // Money,
  // Future,
  dreams,
  // Hobbys,
  // Traditions,
  // Emotions,
  // GetToKnow,
  // WorldView,
  // Religion,
  // Culture,
  // Growth,
  // Holidays,
  // Goals,
}

class CoupleConversationCategoryValues {
  static const Map<CoupleConversationCategory, String> names = {
    // ConversationCasualCategory.Chores: "Chores",
    // ConversationCasualCategory.FreeTime: "Free Time",
    CoupleConversationCategory.activities: "Activities",
    // ConversationCasualCategory.School: "School",
    // ConversationCasualCategory.Friends: "Friends",
    CoupleConversationCategory.familyRelationships: "Family Relationships",
    // ConversationCasualCategory.Money: "Money",
    // ConversationCasualCategory.Future: "Future",
    CoupleConversationCategory.dreams: "Dreams",
    // ConversationCasualCategory.Hobbys: "Hobbys",
    // ConversationCasualCategory.Traditions: "Traditions",
    // ConversationCasualCategory.Emotions: "Emotions",
    // ConversationCasualCategory.GetToKnow: "Get To Know",
    // ConversationCasualCategory.WorldView: "World View",
    // ConversationCasualCategory.Religion: "Religion",
    // ConversationCasualCategory.Culture: "Culture",
    // ConversationCasualCategory.Growth: "Growth",
    // ConversationCasualCategory.Holidays: "Holidays",
    // ConversationCasualCategory.Goals: "Goals",
  };

  static const Map<CoupleConversationCategory, String> imageUrls = {
    CoupleConversationCategory.activities:
        'https://img.freepik.com/free-vector/couple-doing-leisure-outdoor-activities_74855-5267.jpg',
    CoupleConversationCategory.familyRelationships:
        'https://img.freepik.com/free-vector/big-happy-family-portrait_74855-5255.jpg',
    CoupleConversationCategory.dreams:
        'https://img.freepik.com/free-vector/dreaming-concept-illustration_114360-1731.jpg',
  };
}
