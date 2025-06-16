import 'package:famrise/pages/couple/self_care/self_care_details_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/self_care_tile.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/self_care_tile_service.dart';
import 'package:famrise/shared/core/utils/responsive_utils.dart';
import 'package:flutter/material.dart';

class SelfCarePage extends StatefulWidget {
  final Mode mode = Mode.couple;

  const SelfCarePage({
    super.key,
  });

  @override
  State<SelfCarePage> createState() => _SelfCarePageState();
}

class _SelfCarePageState extends State<SelfCarePage> {
  final SelfCareTileService _selfCareService = SelfCareTileService();
  final ScrollController _scrollController = ScrollController();

  List<SelfCareTile> _selfCareTiles = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  int _currentPage = 0;
  final int _pageSize = 12;
  bool _hasMoreData = true;

  final double _baseTitleFontSize = 15.0;
  final double _baseDescriptionFontSize = 12.0;
  final double _baseIconSize = 40.0;
  final double _baseEmptyIconSize = 60.0;
  final double _baseBorderRadius = 16.0;
  final double _baseBorderWidth = 1.5;
  final double _basePadding = 12.0;
  final double _baseSpacing = 12.0;

  @override
  void initState() {
    super.initState();
    _loadSelfCareTiles();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_isLoading &&
        !_isLoadingMore &&
        _hasMoreData) {
      _loadMoreSelfCareTiles();
    }
  }

  Future<void> _loadSelfCareTiles() async {
    setState(() {
      _isLoading = true;
      _currentPage = 0;
      _hasMoreData = true;
      _selfCareTiles = [];
    });

    try {
      final tiles = await _selfCareService.getSelfCareTilesPaginated(
        page: _currentPage,
        pageSize: _pageSize,
      );

      setState(() {
        _selfCareTiles = tiles;
        _isLoading = false;
        _hasMoreData = tiles.length == _pageSize;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMoreSelfCareTiles() async {
    if (!_hasMoreData) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      final moreTiles = await _selfCareService.getSelfCareTilesPaginated(
        page: _currentPage + 1,
        pageSize: _pageSize,
      );

      setState(() {
        _currentPage++;
        _selfCareTiles.addAll(moreTiles);
        _isLoadingMore = false;
        _hasMoreData = moreTiles.length == _pageSize;
      });
    } catch (e) {
      setState(() {
        _isLoadingMore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = ResponsiveUtils.isLandscape(context);
    final screenWidth = ResponsiveUtils.getScreenWidth(context);
    final scaleFactor = ResponsiveUtils.getScaleFactor(context);

    final titleFontSize = _baseTitleFontSize * scaleFactor;
    final descriptionFontSize = _baseDescriptionFontSize * scaleFactor;
    final iconSize = _baseIconSize * scaleFactor;
    final emptyIconSize = _baseEmptyIconSize * scaleFactor;
    final borderRadius = _baseBorderRadius * scaleFactor;
    final borderWidth = _baseBorderWidth * (scaleFactor * 0.8);
    final padding = _basePadding * scaleFactor;
    final spacing = _baseSpacing * scaleFactor;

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
      childAspectRatio = 4 / 4.5;
    } else {
      if (screenWidth > 600) {
        crossAxisCount = 3;
      } else {
        crossAxisCount = 2;
      }
      childAspectRatio = 4 / 5;
    }

    return Scaffold(
      backgroundColor: FamRiseColorPalette.blackGreySwatch[50],
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: widget.mode.color[500],
              ),
            )
          : _selfCareTiles.isEmpty
              ? _buildEmptyView(emptyIconSize)
              : _buildSelfCareGrid(
                  crossAxisCount,
                  childAspectRatio,
                  padding,
                  spacing,
                  borderRadius,
                  borderWidth,
                  titleFontSize,
                  descriptionFontSize,
                  iconSize,
                ),
    );
  }

  Widget _buildSelfCareGrid(
    int crossAxisCount,
    double childAspectRatio,
    double padding,
    double spacing,
    double borderRadius,
    double borderWidth,
    double titleFontSize,
    double descriptionFontSize,
    double iconSize,
  ) {
    return GridView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(padding),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: _selfCareTiles.length + (_hasMoreData ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _selfCareTiles.length) {
          return _buildLoadingIndicator();
        }

        final selfCareTile = _selfCareTiles[index];
        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(borderRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () async {
              await Future.delayed(const Duration(milliseconds: 150));
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SelfCareDetailsPage(
                      selfCareTile: selfCareTile,
                      mode: widget.mode,
                    ),
                  ),
                );
              }
            },
            splashColor: widget.mode.color[300]!.withValues(alpha: 0.3),
            highlightColor: widget.mode.color[200]!.withValues(alpha: 0.1),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: widget.mode.color[300]!,
                  width: borderWidth,
                ),
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              child: Column(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(borderRadius - 1.5),
                          topRight: Radius.circular(borderRadius - 1.5),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(borderRadius - 2),
                          topRight: Radius.circular(borderRadius - 2),
                        ),
                        child: Image.network(
                          selfCareTile.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: widget.mode.color[100],
                              child: Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  color: widget.mode.color[300],
                                  size: iconSize,
                                ),
                              ),
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              color: widget.mode.color[50],
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: widget.mode.color[300],
                                  value: loadingProgress.expectedTotalBytes !=
                                          null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: EdgeInsets.all(padding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selfCareTile.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: titleFontSize,
                              color: FamRiseColorPalette.blackGreySwatch[800],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: spacing / 2),
                          Expanded(
                            child: Text(
                              selfCareTile.description,
                              style: TextStyle(
                                fontSize: descriptionFontSize,
                                color: FamRiseColorPalette.blackGreySwatch[600],
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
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

  Widget _buildLoadingIndicator() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CircularProgressIndicator(
          color: widget.mode.color[500],
        ),
      ),
    );
  }

  Widget _buildEmptyView(double iconSize) {
    final scaleFactor = ResponsiveUtils.getScaleFactor(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sentiment_dissatisfied,
            size: iconSize,
            color: widget.mode.color[300],
          ),
          SizedBox(height: 16 * scaleFactor),
          Text(
            'No self-care items available',
            style: TextStyle(
              fontSize: 18 * scaleFactor,
              fontWeight: FontWeight.w500,
              color: FamRiseColorPalette.blackGreySwatch[700],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16 * scaleFactor),
          ElevatedButton(
            onPressed: _loadSelfCareTiles,
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.mode.color[500],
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
              'Refresh',
              style: TextStyle(
                fontSize: 16 * scaleFactor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
