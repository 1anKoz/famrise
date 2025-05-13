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
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] as String,
      blogId: json['blog']?['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      url: json['url'] as String,
      published: DateTime.parse(json['published'] as String),
      updated: DateTime.parse(json['updated'] as String),
      authorId: json['author']?['id'] as String,
      authorName: json['author']?['displayName'] as String,
      authorUrl: json['author']?['url'] as String?,
      authorImageUrl: json['author']?['image']?['url'] as String?,
    );
  }
}
