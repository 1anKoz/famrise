import 'package:famrise/pages/articles/article_page.dart';
import 'package:famrise/shared/core/entities/article.dart';
import 'package:famrise/shared/core/entities/guidance_details.dart';
import 'package:famrise/shared/core/entities/guidance_tile.dart';
import 'package:famrise/shared/core/enums/guidance_age.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/article_service.dart';
import 'package:famrise/shared/core/services/guidance_details_service.dart';
import 'package:famrise/shared/core/widgets/details_page_layout.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class GuidanceTileDetails extends StatelessWidget {
  final GuidanceAge age;
  final Mode mode;
  final GuidanceTile guidanceTile;

  late final GuidanceDetails guidanceDetails;
  late final Article article;

  GuidanceTileDetails({
    super.key,
    required this.mode,
    required this.age,
    required this.guidanceTile,
  }) {
    guidanceDetails =
        GuidanceDetailsService().getGuidanceByTileId(guidanceTile.id);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: guidanceTile.title,
      mode: mode,
      actionButton: _buildReadMoreButton(context),
      child: DetailPageContainer(
        title: guidanceTile.title,
        imagePath: GuidanceAgeValues.imageUrls[age]!,
        subtitle: GuidanceAgeValues.names[age]!,
        overlayColor: mode.color[700]!,
        sections: [
          DetailTextSection(
            icon: Icons.lightbulb_outline,
            title: "Note",
            content: guidanceDetails.note,
            mode: mode,
          ),
          const SizedBox(height: 24),
          DetailListSection(
            icon: Icons.info_outline,
            title: "Benefits",
            items: guidanceDetails.benefits,
            mode: mode,
          ),
          const SizedBox(height: 24),
          DetailListSection(
            icon: Icons.help_outline_outlined,
            title: "Examples",
            items: guidanceDetails.examples,
            mode: mode,
          ),
          const SizedBox(height: 24),
          DetailListSection(
            icon: Icons.check_circle_outline,
            title: "Tips",
            items: guidanceDetails.tips,
            mode: mode,
          ),
          const SizedBox(height: 24),
          DetailTagsSection(
            icon: Icons.tag,
            title: "Tags",
            tags: guidanceDetails.tags,
            mode: mode,
            isLastSection: true,
          ),
        ],
      ),
    );
  }

  IconButton? _buildReadMoreButton(BuildContext context) {
    if (guidanceDetails.readMoreUrl == null) {
      return null;
    }

    return IconButton(
      icon: const Icon(
        Icons.read_more_rounded,
        size: 40,
      ),
      onPressed: () async {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(mode.color[500]!),
              ),
            );
          },
        );
        try {
          final article = await ArticleService().fetchArticleByUrl(
            guidanceDetails.readMoreUrl!,
          );

          Navigator.pop(context);

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ArticlePage(
                article: article,
              ),
            ),
          );
        } catch (error) {
          Navigator.pop(context);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to load article: $error'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }
}
