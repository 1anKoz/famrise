import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

/// A wrapper for detail pages with a standard layout including header image
class DetailPageContainer extends StatelessWidget {
  final String imagePath;
  final String subtitle;
  final Color overlayColor;
  final List<Widget> sections;
  final Widget? actionButton;

  const DetailPageContainer({
    super.key,
    required this.imagePath,
    required this.sections,
    required this.subtitle,
    required this.overlayColor,
    this.actionButton,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderImage(),
            const SizedBox(height: 24),
            ...sections,
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderImage() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: FamRiseColorPalette.black.withValues(alpha: 0.3),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        image: DecorationImage(
          image: NetworkImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            overlayColor.withValues(alpha: 0.3),
            BlendMode.darken,
          ),
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  FamRiseColorPalette.black.withValues(alpha: 0.7),
                ],
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16, // Add right constraint to enable text wrapping
            bottom: 16,
            child: Container(
              width: double.infinity,
              child: Text(
                subtitle,
                style: const TextStyle(
                  color: FamRiseColorPalette.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 3,
                      color: FamRiseColorPalette.blackGreySwatch,
                    ),
                  ],
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          if (actionButton != null)
            Positioned(
              right: 16,
              bottom: 16,
              child: actionButton!,
            ),
        ],
      ),
    );
  }
}

/// A section with title, icon and text content
class DetailTextSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final Mode mode;
  final bool isLastSection;

  const DetailTextSection({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
    required this.mode,
    this.isLastSection = false,
  });

  @override
  Widget build(BuildContext context) {
    return DetailSectionContainer(
      icon: icon,
      title: title,
      mode: mode,
      isLastSection: isLastSection,
      child: Text(
        content,
        textAlign: TextAlign.justify,
        style: const TextStyle(
          fontSize: 16,
          height: 1.5,
          color: FamRiseColorPalette.black,
        ),
      ),
    );
  }
}

/// A section with title, icon and a list of items
class DetailListSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> items;
  final Mode mode;
  final bool isLastSection;

  const DetailListSection({
    super.key,
    required this.icon,
    required this.title,
    required this.items,
    required this.mode,
    this.isLastSection = false,
  });

  @override
  Widget build(BuildContext context) {
    return DetailSectionContainer(
      icon: icon,
      title: title,
      mode: mode,
      isLastSection: isLastSection,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 4.0, right: 8.0),
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: mode.color[500],
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            color: FamRiseColorPalette.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}

/// A section with title, icon and tags
class DetailTagsSection extends StatelessWidget {
  final List<String> tags;
  final Mode mode;
  final bool isLastSection;

  const DetailTagsSection({
    super.key,
    required this.tags,
    required this.mode,
    this.isLastSection = false,
  });

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) {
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
            children: tags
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
}

/// Base container for all detail sections
class DetailSectionContainer extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;
  final Mode mode;
  final bool isLastSection;

  const DetailSectionContainer({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    required this.mode,
    this.isLastSection = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(
        16.0,
        0.0,
        16.0,
        isLastSection ? 32.0 : 0.0,
      ),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: FamRiseColorPalette.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: FamRiseColorPalette.blackGreySwatch[300]!
                .withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: mode.color[200]!,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: mode.color[500],
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: mode.color[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
          if (isLastSection) const SizedBox(height: 16),
        ],
      ),
    );
  }
}
