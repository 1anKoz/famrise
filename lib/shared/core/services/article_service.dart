import 'dart:convert';
import 'package:famrise/shared/core/entities/article_list_result.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ArticleService {
  final String blogId = dotenv.env['BLOG_ID']!;
  final String apiKey = dotenv.env['BLOGGER_API_KEY']!;

  Future<ArticleListResult> fetchArticles(
      {String? pageToken, int maxResults = 10}) async {
    final uri = Uri.https(
      'www.googleapis.com',
      '/blogger/v3/blogs/$blogId/posts',
      {
        'key': apiKey,
        if (pageToken != null) 'pageToken': pageToken,
        'maxResults': '$maxResults',
      },
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body) as Map<String, dynamic>;
      return ArticleListResult.fromJson(jsonData);
    } else {
      throw Exception('Failed to load articles: ${response.statusCode}');
    }
  }
}
