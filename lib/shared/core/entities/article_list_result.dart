import 'package:famrise/shared/core/entities/article.dart';

class ArticleListResult {
  final List<Article> articles;
  final String? nextPageToken;

  ArticleListResult({
    required this.articles,
    this.nextPageToken,
  });

  factory ArticleListResult.fromJson(Map<String, dynamic> json) {
    return ArticleListResult(
      articles: (json['items'] as List<dynamic>? ?? [])
          .map((item) => Article.fromJson(item as Map<String, dynamic>))
          .toList(),
      nextPageToken: json['nextPageToken'] as String?,
    );
  }
}
