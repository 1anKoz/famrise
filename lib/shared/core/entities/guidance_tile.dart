import 'package:famrise/shared/core/enums/guidance_age.dart';

class GuidanceTile {
  final String id;
  final String title;
  final String description;
  final GuidanceAge age;
  final List<String> tags;

  GuidanceTile({
    required this.id,
    required this.title,
    required this.description,
    required this.age,
    required this.tags,
  });
}
