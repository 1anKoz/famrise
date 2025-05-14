class Article {
  final String id;
  final String blogId;
  final String title;
  final String content;
  final String url;
  final DateTime published;
  final DateTime updated;
  final String authorId;
  final String authorName;
  final String? authorUrl;
  final String? authorImageUrl;
  final String? thumbnailUrl;
  final List<String>? labels;

  Article({
    required this.id,
    required this.blogId,
    required this.title,
    required this.content,
    required this.url,
    required this.published,
    required this.updated,
    required this.authorId,
    required this.authorName,
    this.authorUrl,
    this.authorImageUrl,
    this.thumbnailUrl,
    this.labels,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    final content = json['content'] as String;
    return Article(
      id: json['id'] as String,
      blogId: json['blog']?['id'] as String,
      title: json['title'] as String,
      content: content,
      labels: (json['labels'] as List<dynamic>?)
              ?.map((label) => label.toString())
              .toList() ??
          [],
      url: json['url'] as String,
      published: DateTime.parse(json['published'] as String),
      updated: DateTime.parse(json['updated'] as String),
      authorId: json['author']?['id'] as String,
      authorName: json['author']?['displayName'] as String,
      authorUrl: json['author']?['url'] as String?,
      authorImageUrl: json['author']?['image']?['url'] as String?,
      thumbnailUrl: _extractThumbnail(content),
    );
  }

  static String? _extractThumbnail(String htmlContent) {
    final imgTag = RegExp(r'<img[^>]+src="([^">]+)"', caseSensitive: false);
    final match = imgTag.firstMatch(htmlContent);
    return match?.group(1);
  }
}
