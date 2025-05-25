import 'package:famrise/pages/articles/article_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/article.dart';
import 'package:famrise/shared/core/entities/before_child.dart';
import 'package:famrise/shared/core/enums/before_child_step.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/article_service.dart';
import 'package:famrise/shared/core/services/before_child_service.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class BeforeChildDetails extends StatelessWidget {
  final BeforeChildStep step;
  final Mode mode;

  late final BeforeChild beforeChild;
  late final Article article;

  BeforeChildDetails({super.key, required this.step, required this.mode}) {
    beforeChild = BeforeChildService().getBeforeChild(step);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
        title: BeforeChildStepValues.names[step]!,
        mode: mode,
        actionButton: beforeChild.readMoreUrl != null
            ? IconButton(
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
                          valueColor:
                              AlwaysStoppedAnimation<Color>(mode.color[500]!),
                        ),
                      );
                    },
                  );
                  try {
                    final article = await ArticleService().fetchArticleByUrl(
                      beforeChild.readMoreUrl!,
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
              )
            : null,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: FamRiseColorPalette.black.withValues(alpha: 0.2),
                        spreadRadius: 1,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    image: DecorationImage(
                      image:
                          NetworkImage(BeforeChildStepValues.imageUrls[step]!),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        mode.color[700]!.withValues(alpha: 0.3),
                        BlendMode.darken,
                      ),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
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
                        bottom: 16,
                        child: Text(
                          BeforeChildStepValues.names[step]!,
                          style: TextStyle(
                            color: FamRiseColorPalette.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                offset: Offset(1, 1),
                                blurRadius: 3,
                                color:
                                    FamRiseColorPalette.blackGreySwatch[900]!,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildSection(
                  context,
                  icon: Icons.lightbulb_outline,
                  title: "Description",
                  content: beforeChild.description,
                  mode: mode,
                ),
                const SizedBox(height: 24),
                _buildListSection(
                  context,
                  icon: Icons.check_circle_outline,
                  title: "Benefits",
                  items: beforeChild.benefits,
                  mode: mode,
                ),
                const SizedBox(height: 24),
                _buildSection(
                  context,
                  icon: Icons.assignment_outlined,
                  title: "Homework",
                  content: beforeChild.homework,
                  mode: mode,
                  isLastSection: true,
                ),
              ],
            ),
          ),
        ));
  }

  Widget _buildSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
    required Mode mode,
    bool isLastSection = false,
  }) {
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
          Text(
            content,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: FamRiseColorPalette.black,
            ),
          ),
          // Extra padding inside the container for the last section
          if (isLastSection) const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildListSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required List<String> items,
    required Mode mode,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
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
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        color: mode.color[100],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check,
                        color: mode.color[600],
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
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
              )),
        ],
      ),
    );
  }
}
