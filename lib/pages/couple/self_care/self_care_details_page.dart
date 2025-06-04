import 'package:famrise/pages/articles/article_page.dart';
import 'package:famrise/shared/core/entities/self_care_details.dart';
import 'package:famrise/shared/core/entities/self_care_tile.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/article_service.dart';
import 'package:famrise/shared/core/services/self_care_details_service.dart';
import 'package:famrise/shared/core/widgets/details_page_layout.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class SelfCareDetailsPage extends StatelessWidget {
  final SelfCareTile selfCareTile;
  final Mode mode;

  late final SelfCareDetails selfCareDetails;

  SelfCareDetailsPage({
    super.key,
    required this.selfCareTile,
    required this.mode,
  }) {
    selfCareDetails =
        SelfCareDetailsService().getSelfCareDetailsByTileId(selfCareTile.id);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: selfCareTile.title,
      mode: mode,
      actionButton: _buildReadMoreButton(context),
      child: SingleChildScrollView(
        child: DetailPageContainer(
          title: selfCareTile.title,
          imagePath: selfCareTile.imageUrl,
          subtitle: "Self-Care",
          overlayColor: mode.color[700]!,
          sections: [
            DetailTextSection(
              icon: Icons.lightbulb_outline,
              title: "Overview",
              content: selfCareDetails.note,
              mode: mode,
            ),
            const SizedBox(height: 24),
            DetailListSection(
              icon: Icons.check_circle_outline,
              title: "Benefits",
              items: selfCareDetails.benefits,
              mode: mode,
            ),
            const SizedBox(height: 24),
            DetailTextSection(
              icon: Icons.shield_outlined,
              title: "Setting Boundaries",
              content: selfCareDetails.boundaryGuidance,
              mode: mode,
            ),
            const SizedBox(height: 24),
            DetailTextSection(
              icon: Icons.people_outline,
              title: "Partner Considerations",
              content: selfCareDetails.partnerConsiderations,
              mode: mode,
            ),
            const SizedBox(height: 24),
            DetailListSection(
              icon: Icons.block,
              title: "Behaviors to Avoid",
              items: selfCareDetails.avoidBehaviors,
              mode: mode,
            ),
            const SizedBox(height: 24),
            DetailTextSection(
              icon: Icons.favorite_outline,
              title: "Self-Validation",
              content: selfCareDetails.selfValidation,
              mode: mode,
            ),
            const SizedBox(height: 24),
            _buildTagsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildTagsSection() {
    if (selfCareTile.tags.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Icon(
                Icons.tag,
                color: mode.color[700],
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                "Tags",
                style: TextStyle(
                  color: mode.color[800],
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 24.0),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: selfCareTile.tags
                .map((tag) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: mode.color[100],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: mode.color[300]!,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          fontSize: 14,
                          color: mode.color[700],
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  IconButton? _buildReadMoreButton(BuildContext context) {
    if (selfCareDetails.readMoreUrl == null) {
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
            selfCareDetails.readMoreUrl!,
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
