import 'package:famrise/shared/core/enums/before_child_step.dart';

class BeforeChild {
  final String id;
  final String title;
  final String introduction;
  final List<String> benefits;
  final String homework;
  final BeforeChildStep step;
  final String? readMoreUrl;

  BeforeChild(
      {required this.id,
      required this.title,
      required this.introduction,
      required this.benefits,
      required this.homework,
      required this.step,
      this.readMoreUrl});
}
