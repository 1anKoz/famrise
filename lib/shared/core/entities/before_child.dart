class BeforeChild {
  final String id;
  final String title;
  final String introduction;
  final List<String> benefits;
  final String homework;
  final int order;
  final String? readMoreUrl;

  BeforeChild(
      {required this.id,
      required this.title,
      required this.introduction,
      required this.benefits,
      required this.homework,
      required this.order,
      this.readMoreUrl});
}
