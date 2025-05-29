import 'dart:convert';
import 'package:famrise/shared/core/entities/article.dart';
import 'package:famrise/shared/core/entities/article_list_result.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ArticleService {
  final String blogId = dotenv.env['BLOG_ID']!;
  final String apiKey = dotenv.env['BLOGGER_API_KEY']!;
  final String apiUrl = 'www.googleapis.com';
  final String apiPath = '/blogger/v3/blogs/';

  Future<ArticleListResult> fetchArticles({
    String? pageToken,
    int maxResults = 5,
    String? searchQuery,
  }) async {
    final Map<String, String> queryParams = {
      'key': apiKey,
      'maxResults': '$maxResults',
      'fetchImages': 'true',
      'fetchBodies': 'true',
      if (searchQuery != null && searchQuery.isNotEmpty) 'q': searchQuery,
      if (pageToken != null) 'pageToken': pageToken,
    };

    final uri = Uri.https(
      apiUrl,
      '$apiPath$blogId/posts',
      queryParams,
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body) as Map<String, dynamic>;
      return ArticleListResult.fromJson(jsonData);
    } else {
      throw Exception('Failed to load articles: ${response.statusCode}');
    }
  }

  Future<Article> fetchArticleByUrl(String postUrl) async {
    final uri = Uri.parse(postUrl);

    final uriWithKey = uri.replace(
      queryParameters: {
        ...uri.queryParameters,
        'key': apiKey,
      },
    );

    final response = await http.get(uriWithKey);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body) as Map<String, dynamic>;
      return Article.fromJson(jsonData);
    } else {
      throw Exception('Failed to load article: ${response.statusCode}');
    }
  }
}
