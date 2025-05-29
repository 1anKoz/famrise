import 'package:famrise/shared/core/enums/guidance_age.dart';

class GuidanceTile {
  final String id;
  final String title;
  final String description;
  final GuidanceAge age;

  GuidanceTile(
      {required this.id,
      required this.title,
      required this.description,
      required this.age});
}
