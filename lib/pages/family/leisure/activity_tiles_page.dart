import 'package:famrise/pages/family/leisure/activity_details_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/activity_tile.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/activity_tile_service.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class ActivityTilesPage extends StatefulWidget {
  final Mode mode = Mode.family;

  const ActivityTilesPage({super.key});

  @override
  State<ActivityTilesPage> createState() => _ActivityTilesPageState();
}

class _ActivityTilesPageState extends State<ActivityTilesPage> {
  final ActivityTileService _activityService = ActivityTileService();
  List<ActivityTile> _activityTiles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadActivityTiles();
  }

  void _loadActivityTiles() {
    setState(() {
      _isLoading = true;
    });

    // Simple implementation without pagination
    _activityTiles = _activityService.getAllActivityTiles();

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: "Activities",
      mode: widget.mode,
      child: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: widget.mode.color[500],
              ),
            )
          : _buildActivityGrid(),
    );
  }

  Widget _buildActivityGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 4 / 5,
      ),
      itemCount: _activityTiles.length,
      itemBuilder: (context, index) {
        final activityTile = _activityTiles[index];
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
                  builder: (context) => ActivityDetailsPage(
                    activityTile: activityTile,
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
                  // Image section with proper border handling
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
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
                          activityTile.imageUrl,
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
                            activityTile.name,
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
                              activityTile.description,
                              style: TextStyle(
                                fontSize: 12,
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
}
