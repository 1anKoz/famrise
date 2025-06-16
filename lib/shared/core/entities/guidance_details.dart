class GuidanceDetails {
  final String id;
  final String note;
  final List<String> examples;
  final List<String> benefits;
  final List<String> tips;
  final String? readMoreUrl;
  final String guidanceTileId;

  GuidanceDetails(
      {required this.id,
      required this.note,
      required this.examples,
      required this.benefits,
      required this.tips,
      this.readMoreUrl,
      required this.guidanceTileId});
}
