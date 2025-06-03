class SelfCareDetails {
  final String id;
  final String note;
  final List<String> benefits;
  final String boundaryGuidance;
  final String partnerConsiderations;
  final List<String> avoidBehaviors;
  final String selfValidation;
  final String? readMoreUrl;
  final String selfCareTileId;

  SelfCareDetails({
    required this.id,
    required this.note,
    required this.benefits,
    required this.boundaryGuidance,
    required this.partnerConsiderations,
    required this.avoidBehaviors,
    required this.selfValidation,
    this.readMoreUrl,
    required this.selfCareTileId,
  });
}
