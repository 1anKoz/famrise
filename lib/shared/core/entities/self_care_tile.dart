class SelfCareTile {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  //TODO: Move tags from all details to tiles (this will allow proper searching)
  final List<String> tags;

  SelfCareTile({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.tags,
  });
}
