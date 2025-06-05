import 'package:famrise/pages/articles/article_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/article.dart';
import 'package:famrise/shared/core/services/article_service.dart';
import 'package:flutter/material.dart';

//TODO: Fix search functionality
class ArticlesPage extends StatefulWidget {
  const ArticlesPage({super.key});

  @override
  State<ArticlesPage> createState() => _ArticlesPageState();
}

class _ArticlesPageState extends State<ArticlesPage> {
  final ArticleService _articleService = ArticleService();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _searchFocusNode = FocusNode();

  List<Article> _articles = [];
  String? _nextPageToken;
  bool _isLoading = false;
  bool _hasError = false;
  String? _errorMessage;
  bool _hasReachedEnd = false;
  String? _searchQuery;

  @override
  void initState() {
    super.initState();
    _loadArticles();

    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadArticles({bool refresh = false}) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMessage = null;
      if (refresh) {
        _articles = [];
        _nextPageToken = null;
        _hasReachedEnd = false;
      }
    });

    try {
      final result = await _articleService.fetchArticles(
        searchQuery: _searchQuery,
      );
      setState(() {
        _articles = result.articles;
        _nextPageToken = result.nextPageToken;
        _isLoading = false;
        _hasReachedEnd = result.nextPageToken == null;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
    }
  }

  Future<void> _loadMoreArticles() async {
    if (_isLoading || _hasReachedEnd || _nextPageToken == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final result = await _articleService.fetchArticles(
        pageToken: _nextPageToken,
        searchQuery: _searchQuery,
      );

      setState(() {
        _articles.addAll(result.articles);
        _nextPageToken = result.nextPageToken;
        _isLoading = false;
        _hasReachedEnd = result.nextPageToken == null;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
    }
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreArticles();
    }
  }

  void _handleSearch(String query) {
    if (query != _searchQuery) {
      setState(() {
        _searchQuery = query.isEmpty ? null : query;
        _searchController.text = query;
      });
      _loadArticles(refresh: true);
    }
    _searchFocusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          _searchFocusNode.unfocus();
        },
        child: Scaffold(
          backgroundColor: FamRiseColorPalette.blackGreySwatch[50],
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  cursorColor: FamRiseColorPalette.blackGreySwatch[700],
                  decoration: InputDecoration(
                    hintText: 'Search articles...',
                    hintStyle: TextStyle(
                        color: FamRiseColorPalette.blackGreySwatch[400]),
                    prefixIcon: Icon(Icons.search,
                        color: FamRiseColorPalette.blackGreySwatch[500]),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_searchQuery != null && _searchQuery!.isNotEmpty)
                          IconButton(
                            icon: Icon(Icons.clear,
                                color:
                                    FamRiseColorPalette.blackGreySwatch[500]),
                            onPressed: () {
                              _searchController.clear();
                              _handleSearch('');
                            },
                          ),
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: IconButton(
                            icon: Icon(Icons.arrow_forward,
                                color:
                                    FamRiseColorPalette.blackGreySwatch[500]),
                            onPressed: () {
                              _handleSearch(_searchController.text);
                              _searchFocusNode.unfocus();
                            },
                          ),
                        ),
                      ],
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                          color: FamRiseColorPalette.blackGreySwatch[300]!,
                          width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                          color: FamRiseColorPalette.blackGreySwatch[500]!,
                          width: 2.0),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onSubmitted: (value) {
                    _handleSearch(value);
                    _searchFocusNode.unfocus();
                  },
                  textInputAction: TextInputAction.search,
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  color: FamRiseColorPalette.blackGreySwatch[700],
                  backgroundColor: Colors.white,
                  onRefresh: () => _loadArticles(refresh: true),
                  child: _hasError && _articles.isEmpty
                      ? _buildErrorView()
                      : _articles.isEmpty && !_isLoading
                          ? _buildEmptyView()
                          : _buildArticlesGrid(),
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 60,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          Text(
            'Error loading articles',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            _errorMessage ?? 'An unknown error occurred',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _loadArticles(refresh: true),
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.article_outlined,
            size: 60,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            _searchQuery != null
                ? 'No results found for "$_searchQuery"'
                : 'No articles available',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          if (_searchQuery != null) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _searchController.clear();
                _handleSearch('');
              },
              child: const Text('Clear Search'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildArticlesGrid() {
    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 4 / 5,
      ),
      itemCount:
          _articles.length + (_isLoading && _articles.isNotEmpty ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _articles.length) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircularProgressIndicator(
                color: FamRiseColorPalette.blackGreySwatch[700],
              ),
            ),
          );
        }

        final article = _articles[index];
        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () async {
              await Future.delayed(const Duration(milliseconds: 150));
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ArticlePage(article: article),
                ),
              );
            },
            splashColor: FamRiseColorPalette.blackGreySwatch[300]!
                .withValues(alpha: 0.2),
            highlightColor: FamRiseColorPalette.blackGreySwatch[300]!
                .withValues(alpha: 0.1),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: FamRiseColorPalette.blackGreySwatch[300]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(14.5),
                          topRight: Radius.circular(14.5),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(14),
                          topRight: Radius.circular(14),
                        ),
                        child: article.thumbnailUrl != null
                            ? Image.network(
                                article.thumbnailUrl!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              )
                            : Image.asset(
                                "assets/images/logo.png",
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              article.title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: FamRiseColorPalette.blackGreySwatch[800],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              article.authorName,
                              style: TextStyle(
                                fontSize: 13,
                                color: FamRiseColorPalette.blackGreySwatch[600],
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "${article.published.year}-${article.published.month.toString().padLeft(2, '0')}-${article.published.day.toString().padLeft(2, '0')}",
                              style: TextStyle(
                                fontSize: 12,
                                color: FamRiseColorPalette.blackGreySwatch[400],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
