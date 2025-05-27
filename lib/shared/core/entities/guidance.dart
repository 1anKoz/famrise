import 'package:famrise/shared/core/enums/guidance_age.dart';

class Guidance {
  final String id;
  final String title;
  final String description;
  final String note;
  final List<String> examples;
  final List<String> benefits;
  final List<String> tips;
  final List<String> tags;
  final GuidanceAge age;
  final String? readMoreUrl;

  Guidance(
      {required this.id,
      required this.title,
      required this.description,
      required this.note,
      required this.examples,
      required this.benefits,
      required this.tips,
      required this.tags,
      required this.age,
      this.readMoreUrl});
}
