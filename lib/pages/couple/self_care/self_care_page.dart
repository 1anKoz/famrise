import 'package:famrise/pages/couple/self_care/self_care_details_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/self_care_tile.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/self_care_tile_service.dart';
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
  final int _pageSize = 6;
  bool _hasMoreData = true;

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

  Widget _buildSelfCareGrid() {
    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 4 / 5,
      ),
      itemCount: _selfCareTiles.length + (_hasMoreData ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _selfCareTiles.length) {
          return _buildLoadingIndicator();
        }

        final selfCareTile = _selfCareTiles[index];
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
                  builder: (context) => SelfCareDetailsPage(
                    selfCareTile: selfCareTile,
                    mode: widget.mode,
                  ),
                ),
              );
            },
            splashColor: widget.mode.color[300]!.withValues(alpha: 0.3),
            highlightColor: widget.mode.color[200]!.withValues(alpha: 0.1),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: widget.mode.color[300]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  // Image section with clipping to respect border radius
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
                                  size: 40,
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
                  // Content section
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selfCareTile.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: FamRiseColorPalette.blackGreySwatch[800],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: Text(
                              selfCareTile.description,
                              style: TextStyle(
                                fontSize: 12,
                                color: FamRiseColorPalette.blackGreySwatch[600],
                              ),
                              maxLines: 2,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FamRiseColorPalette.blackGreySwatch[50],
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: widget.mode.color[500],
              ),
            )
          : _selfCareTiles.isEmpty
              ? _buildEmptyView()
              : _buildSelfCareGrid(),
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sentiment_dissatisfied,
            size: 60,
            color: widget.mode.color[300],
          ),
          const SizedBox(height: 16),
          Text(
            'No self-care items available',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadSelfCareTiles,
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.mode.color[500],
              foregroundColor: Colors.white,
            ),
            child: const Text('Refresh'),
          ),
        ],
      ),
    );
  }
}
