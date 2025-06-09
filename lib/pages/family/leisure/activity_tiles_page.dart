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

  // Base sizes for responsive scaling
  final double _baseTitleFontSize = 15.0;
  final double _baseDescriptionFontSize = 12.0;
  final double _baseIconSize = 40.0;
  final double _baseBorderRadius = 16.0;
  final double _baseBorderWidth = 1.5;
  final double _basePadding = 12.0;
  final double _baseSpacing = 12.0;

  @override
  void initState() {
    super.initState();
    _loadActivityTiles();
  }

  void _loadActivityTiles() {
    setState(() {
      _isLoading = true;
    });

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
    // Calculate responsive values
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final scaleFactor = 0.9 + (screenWidth / 2500);

    // Calculate responsive sizes
    final titleFontSize = _baseTitleFontSize * scaleFactor;
    final descriptionFontSize = _baseDescriptionFontSize * scaleFactor;
    final iconSize = _baseIconSize * scaleFactor;
    final borderRadius = _baseBorderRadius * scaleFactor;
    final borderWidth = _baseBorderWidth * (scaleFactor * 0.8);
    final padding = _basePadding * scaleFactor;
    final spacing = _baseSpacing * scaleFactor;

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
      padding: EdgeInsets.all(padding),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: _activityTiles.length,
      itemBuilder: (context, index) {
        final activityTile = _activityTiles[index];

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
                  // Content section
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: EdgeInsets.all(padding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activityTile.name,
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
                              activityTile.description,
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

  // Helper method for empty state (if needed)
  Widget _buildEmptyView() {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = 0.9 + (screenWidth / 2500);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sentiment_dissatisfied,
            size: _baseIconSize * scaleFactor * 1.5,
            color: widget.mode.color[300],
          ),
          SizedBox(height: 16 * scaleFactor),
          Text(
            'No activities available',
            style: TextStyle(
              fontSize: 18 * scaleFactor,
              fontWeight: FontWeight.w500,
              color: FamRiseColorPalette.blackGreySwatch[700],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16 * scaleFactor),
          ElevatedButton(
            onPressed: _loadActivityTiles,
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
