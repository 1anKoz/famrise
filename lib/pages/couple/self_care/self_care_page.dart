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
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _searchFocusNode = FocusNode();

  List<SelfCareTile> _allSelfCareTiles = [];
  List<SelfCareTile> _filteredSelfCareTiles = [];
  bool _isLoading = false;
  String? _searchQuery;

  @override
  void initState() {
    super.initState();
    _loadSelfCareTiles();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _loadSelfCareTiles() {
    setState(() {
      _isLoading = true;
    });

    try {
      final tiles = _selfCareService.getAllSelfCareTiles();
      setState(() {
        _allSelfCareTiles = tiles;
        _filteredSelfCareTiles = tiles;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _handleSearch(String query) {
    if (query == _searchQuery) return;

    setState(() {
      _searchQuery = query.trim();

      if (_searchQuery!.isEmpty) {
        _filteredSelfCareTiles = _allSelfCareTiles;
      } else {
        final lowerQuery = _searchQuery!.toLowerCase();
        _filteredSelfCareTiles = _allSelfCareTiles.where((tile) {
          // Search in title
          if (tile.title.toLowerCase().contains(lowerQuery)) {
            return true;
          }

          // Search in tags
          for (final tag in tile.tags) {
            if (tag.toLowerCase().contains(lowerQuery)) {
              return true;
            }
          }

          return false;
        }).toList();
      }
    });

    _searchFocusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FamRiseColorPalette.blackGreySwatch[50],
      body: GestureDetector(
        onTap: () {
          _searchFocusNode.unfocus();
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                cursorColor: widget.mode.color[700],
                decoration: InputDecoration(
                  hintText: 'Search by title or tag...',
                  hintStyle: TextStyle(
                    color: widget.mode.color[500],
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: widget.mode.color[500],
                  ),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_searchQuery != null && _searchQuery!.isNotEmpty)
                        IconButton(
                          icon: Icon(
                            Icons.clear,
                            color: widget.mode.color[500],
                          ),
                          onPressed: () {
                            _searchController.clear();
                            _handleSearch('');
                          },
                        ),
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_forward,
                            color: widget.mode.color[500],
                          ),
                          onPressed: () {
                            _handleSearch(_searchController.text);
                          },
                        ),
                      ),
                    ],
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: widget.mode.color[500]!,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(
                      color: widget.mode.color[500]!,
                      width: 2.0,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onSubmitted: (value) {
                  _handleSearch(value);
                },
                textInputAction: TextInputAction.search,
              ),
            ),
            Expanded(
              child: _isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: widget.mode.color[500],
                      ),
                    )
                  : _filteredSelfCareTiles.isEmpty
                      ? _buildEmptyView()
                      : _buildSelfCareGrid(),
            ),
          ],
        ),
      ),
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
            _searchQuery != null && _searchQuery!.isNotEmpty
                ? 'No results found for "$_searchQuery"'
                : 'No self-care items available',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          if (_searchQuery != null && _searchQuery!.isNotEmpty) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _searchController.clear();
                _handleSearch('');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.mode.color[500],
                foregroundColor: Colors.white,
              ),
              child: const Text('Clear Search'),
            ),
          ],
        ],
      ),
    );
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
      itemCount: _filteredSelfCareTiles.length,
      itemBuilder: (context, index) {
        final selfCareTile = _filteredSelfCareTiles[index];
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
                  // Image section
                  Expanded(
                      flex: 3,
                      child: Ink.image(
                        image: NetworkImage(selfCareTile.imageUrl)
                            as ImageProvider,
                        fit: BoxFit.cover,
                      )),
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
}
