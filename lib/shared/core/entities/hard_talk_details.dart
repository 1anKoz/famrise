class HardTalkDetails {
  final String id;
  final String before;
  final String during;
  final String after;
  final List<String> adviceForParents;
  final List<String> adviceForChildren;
  final List<String> potentialQuestions;
  final List<String> importantTopics;
  final String? readMoreUrl;

  final String hardTalkId;

  HardTalkDetails({
    required this.id,
    required this.before,
    required this.during,
    required this.after,
    required this.adviceForParents,
    required this.adviceForChildren,
    required this.potentialQuestions,
    required this.importantTopics,
    required this.readMoreUrl,
    required this.hardTalkId,
  });
}
