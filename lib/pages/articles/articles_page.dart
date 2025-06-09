import 'package:famrise/pages/articles/article_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/article.dart';
import 'package:famrise/shared/core/services/article_service.dart';
import 'package:flutter/material.dart';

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

  // Base sizes for responsive scaling
  final double _baseTitleFontSize = 15.0;
  final double _baseAuthorFontSize = 13.0;
  final double _baseDateFontSize = 12.0;
  final double _baseIconSize = 60.0;
  final double _baseBorderRadius = 16.0;
  final double _baseBorderWidth = 1.5;
  final double _basePadding = 16.0;
  final double _baseSpacing = 12.0;
  final double _baseSearchHeight = 48.0;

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
    // Calculate responsive values
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final scaleFactor = 0.9 + (screenWidth / 2500);

    // Calculate responsive sizes
    final titleFontSize = _baseTitleFontSize * scaleFactor;
    final authorFontSize = _baseAuthorFontSize * scaleFactor;
    final dateFontSize = _baseDateFontSize * scaleFactor;
    final iconSize = _baseIconSize * scaleFactor;
    final borderRadius = _baseBorderRadius * scaleFactor;
    final borderWidth = _baseBorderWidth * (scaleFactor * 0.8);
    final padding = _basePadding * scaleFactor;
    final spacing = _baseSpacing * scaleFactor;
    final searchHeight = _baseSearchHeight * scaleFactor;

    return GestureDetector(
      onTap: () {
        _searchFocusNode.unfocus();
      },
      child: Scaffold(
        backgroundColor: FamRiseColorPalette.blackGreySwatch[50],
        body: Column(
          children: [
            // Search bar with responsive sizing
            Padding(
              padding: EdgeInsets.all(padding * 0.75),
              child: SizedBox(
                height: searchHeight,
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  cursorColor: FamRiseColorPalette.blackGreySwatch[700],
                  style: TextStyle(fontSize: titleFontSize * 0.9),
                  decoration: InputDecoration(
                    hintText: 'Search articles...',
                    hintStyle: TextStyle(
                      color: FamRiseColorPalette.blackGreySwatch[400],
                      fontSize: titleFontSize * 0.9,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: FamRiseColorPalette.blackGreySwatch[500],
                      size: titleFontSize * 1.2,
                    ),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_searchQuery != null && _searchQuery!.isNotEmpty)
                          IconButton(
                            icon: Icon(
                              Icons.clear,
                              color: FamRiseColorPalette.blackGreySwatch[500],
                              size: titleFontSize * 1.2,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              _handleSearch('');
                            },
                          ),
                        Padding(
                          padding: EdgeInsets.only(right: padding * 0.5),
                          child: IconButton(
                            icon: Icon(
                              Icons.arrow_forward,
                              color: FamRiseColorPalette.blackGreySwatch[500],
                              size: titleFontSize * 1.2,
                            ),
                            onPressed: () {
                              _handleSearch(_searchController.text);
                              _searchFocusNode.unfocus();
                            },
                          ),
                        ),
                      ],
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: padding * 0.75,
                      horizontal: padding * 0.5,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30 * scaleFactor),
                      borderSide: BorderSide(
                        color: FamRiseColorPalette.blackGreySwatch[300]!,
                        width: borderWidth * 0.66,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30 * scaleFactor),
                      borderSide: BorderSide(
                        color: FamRiseColorPalette.blackGreySwatch[500]!,
                        width: borderWidth * 1.33,
                      ),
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
            ),
            Expanded(
              child: RefreshIndicator(
                color: FamRiseColorPalette.blackGreySwatch[700],
                backgroundColor: Colors.white,
                onRefresh: () => _loadArticles(refresh: true),
                child: _hasError && _articles.isEmpty
                    ? _buildErrorView(iconSize, titleFontSize, scaleFactor)
                    : _articles.isEmpty && !_isLoading
                        ? _buildEmptyView(iconSize, titleFontSize, scaleFactor)
                        : _buildArticlesGrid(
                            isLandscape,
                            screenWidth,
                            padding,
                            spacing,
                            borderRadius,
                            borderWidth,
                            titleFontSize,
                            authorFontSize,
                            dateFontSize,
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorView(double iconSize, double fontSize, double scaleFactor) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(_basePadding * scaleFactor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: iconSize,
              color: Colors.red,
            ),
            SizedBox(height: 16 * scaleFactor),
            Text(
              'Error loading articles',
              style: TextStyle(
                fontSize: fontSize * 1.2,
                fontWeight: FontWeight.bold,
                color: FamRiseColorPalette.blackGreySwatch[800],
              ),
            ),
            SizedBox(height: 8 * scaleFactor),
            Text(
              _errorMessage ?? 'An unknown error occurred',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: fontSize,
                color: FamRiseColorPalette.blackGreySwatch[600],
              ),
            ),
            SizedBox(height: 16 * scaleFactor),
            ElevatedButton(
              onPressed: () => _loadArticles(refresh: true),
              style: ElevatedButton.styleFrom(
                backgroundColor: FamRiseColorPalette.blackGreySwatch[700],
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: 16 * scaleFactor,
                  vertical: 12 * scaleFactor,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8 * scaleFactor),
                ),
              ),
              child: Text(
                'Try Again',
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyView(double iconSize, double fontSize, double scaleFactor) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(_basePadding * scaleFactor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.article_outlined,
              size: iconSize,
              color: FamRiseColorPalette.blackGreySwatch[400],
            ),
            SizedBox(height: 16 * scaleFactor),
            Text(
              _searchQuery != null
                  ? 'No results found for "$_searchQuery"'
                  : 'No articles available',
              style: TextStyle(
                fontSize: fontSize * 1.2,
                fontWeight: FontWeight.bold,
                color: FamRiseColorPalette.blackGreySwatch[800],
              ),
              textAlign: TextAlign.center,
            ),
            if (_searchQuery != null) ...[
              SizedBox(height: 16 * scaleFactor),
              ElevatedButton(
                onPressed: () {
                  _searchController.clear();
                  _handleSearch('');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: FamRiseColorPalette.blackGreySwatch[700],
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16 * scaleFactor,
                    vertical: 12 * scaleFactor,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8 * scaleFactor),
                  ),
                ),
                child: Text(
                  'Clear Search',
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildArticlesGrid(
    bool isLandscape,
    double screenWidth,
    double padding,
    double spacing,
    double borderRadius,
    double borderWidth,
    double titleFontSize,
    double authorFontSize,
    double dateFontSize,
  ) {
    // Determine grid layout based on screen size and orientation
    int crossAxisCount;
    double childAspectRatio;

    if (isLandscape) {
      if (screenWidth > 1200) {
        crossAxisCount = 4;
      } else if (screenWidth > 800) {
        crossAxisCount = 3;
      } else {
        crossAxisCount = 2;
      }
      childAspectRatio = 4 / 4.5; // Wider tiles in landscape
    } else {
      if (screenWidth > 600) {
        crossAxisCount = 3;
      } else {
        crossAxisCount = 2;
      }
      childAspectRatio = 4 / 5; // Taller tiles in portrait
    }

    return GridView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(padding),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemCount:
          _articles.length + (_isLoading && _articles.isNotEmpty ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _articles.length) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(spacing),
              child: CircularProgressIndicator(
                color: FamRiseColorPalette.blackGreySwatch[700],
              ),
            ),
          );
        }

        final article = _articles[index];

        // Calculate responsive border radius values
        final outerRadius = borderRadius;
        final innerRadius = borderRadius - 2;

        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(outerRadius),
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
                .withValues(alpha: 0.3),
            highlightColor: FamRiseColorPalette.blackGreySwatch[300]!
                .withValues(alpha: 0.1),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: FamRiseColorPalette.blackGreySwatch[300]!,
                  width: borderWidth,
                ),
                borderRadius: BorderRadius.circular(outerRadius),
              ),
              child: Column(
                children: [
                  // Image section with clipping to respect border radius
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(outerRadius - 1.5),
                          topRight: Radius.circular(outerRadius - 1.5),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(innerRadius),
                          topRight: Radius.circular(innerRadius),
                        ),
                        child: article.thumbnailUrl != null
                            ? Image.network(
                                article.thumbnailUrl!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: FamRiseColorPalette
                                        .blackGreySwatch[100],
                                    child: Center(
                                      child: Icon(
                                        Icons.image_not_supported,
                                        color: FamRiseColorPalette
                                            .blackGreySwatch[300],
                                        size: titleFontSize * 1.5,
                                      ),
                                    ),
                                  );
                                },
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    color:
                                        FamRiseColorPalette.blackGreySwatch[50],
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: FamRiseColorPalette
                                            .blackGreySwatch[300],
                                        value: loadingProgress
                                                    .expectedTotalBytes !=
                                                null
                                            ? loadingProgress
                                                    .cumulativeBytesLoaded /
                                                loadingProgress
                                                    .expectedTotalBytes!
                                            : null,
                                      ),
                                    ),
                                  );
                                },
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
                  // Content section
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: EdgeInsets.all(padding * 0.5),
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
                                fontSize: titleFontSize,
                                color: FamRiseColorPalette.blackGreySwatch[800],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: spacing * 0.5),
                            Text(
                              article.authorName,
                              style: TextStyle(
                                fontSize: authorFontSize,
                                color: FamRiseColorPalette.blackGreySwatch[600],
                              ),
                            ),
                            SizedBox(height: spacing * 0.25),
                            Text(
                              "${article.published.year}-${article.published.month.toString().padLeft(2, '0')}-${article.published.day.toString().padLeft(2, '0')}",
                              style: TextStyle(
                                fontSize: dateFontSize,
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
