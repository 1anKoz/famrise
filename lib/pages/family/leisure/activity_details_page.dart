import 'package:famrise/shared/core/entities/activity_details.dart';
import 'package:famrise/shared/core/entities/activity_tile.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/activity_details_service.dart';
import 'package:famrise/shared/core/widgets/details_page_layout.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class ActivityDetailsPage extends StatefulWidget {
  final ActivityTile activityTile;
  final Mode mode;

  const ActivityDetailsPage({
    super.key,
    required this.activityTile,
    required this.mode,
  });

  @override
  State<ActivityDetailsPage> createState() => _ActivityDetailsPageState();
}

class _ActivityDetailsPageState extends State<ActivityDetailsPage> {
  final ActivityDetailsService _activityService = ActivityDetailsService();
  late final ActivityTile _activityTile;
  late ActivityDetails _activityDetails;
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _activityTile = widget.activityTile;
    _loadActivityDetails();
  }

  Future<void> _loadActivityDetails() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMessage = null;
    });

    try {
      _activityDetails =
          _activityService.getActivityDetailsByTileId(_activityTile.id);

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return SecondaryLayout(
        title: "Activity Details",
        mode: widget.mode,
        child: Center(
          child: CircularProgressIndicator(
            color: widget.mode.color[500],
          ),
        ),
      );
    }

    if (_hasError) {
      return SecondaryLayout(
        title: "Activity Details",
        mode: widget.mode,
        child: _buildErrorView(),
      );
    }

    return SecondaryLayout(
      title: "Activity Details",
      mode: widget.mode,
      child: DetailPageContainer(
        imagePath: _activityTile.imageUrl,
        subtitle: _activityTile.name,
        overlayColor: widget.mode.color[700]!,
        sections: [
          DetailTextSection(
            icon: Icons.lightbulb_outline,
            title: "Why try this activity?",
            content: _activityDetails.note,
            mode: widget.mode,
          ),
          const SizedBox(height: 24),
          DetailListSection(
            icon: Icons.check_circle_outline,
            title: "Benefits",
            items: _activityDetails.benefits,
            mode: widget.mode,
          ),
          const SizedBox(height: 24),
          DetailTagsSection(
            tags: _activityTile.tags,
            mode: widget.mode,
            isLastSection: true,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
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
              'Error loading activity details',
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
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.mode.color[500],
                foregroundColor: Colors.white,
              ),
              onPressed: _loadActivityDetails,
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}
