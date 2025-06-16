import 'package:famrise/pages/articles/article_page.dart';
import 'package:famrise/shared/core/entities/article.dart';
import 'package:famrise/shared/core/entities/before_child.dart';
import 'package:famrise/shared/core/enums/before_child_step.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/article_service.dart';
import 'package:famrise/shared/core/services/before_child_service.dart';
import 'package:famrise/shared/core/widgets/details_page_layout.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class BeforeChildDetailsPage extends StatelessWidget {
  final BeforeChildStep step;
  final Mode mode;

  late final BeforeChild beforeChild;
  late final Article article;

  BeforeChildDetailsPage({super.key, required this.step, required this.mode}) {
    beforeChild = BeforeChildService().getBeforeChild(step);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: "Before Child",
      mode: mode,
      actionButton: _buildReadMoreButton(context),
      child: DetailPageContainer(
        imagePath: BeforeChildStepValues.imageUrls[step]!,
        title: BeforeChildStepValues.names[step]!,
        overlayColor: mode.color[700]!,
        sections: [
          DetailTextSection(
            icon: Icons.lightbulb_outline,
            title: "Note",
            content: beforeChild.note,
            mode: mode,
          ),
          const SizedBox(height: 24),
          DetailListSection(
            icon: Icons.info_outline,
            title: "Benefits",
            items: beforeChild.benefits,
            mode: mode,
          ),
          const SizedBox(height: 24),
          DetailTextSection(
            icon: Icons.assignment_outlined,
            title: "Homework",
            content: beforeChild.homework,
            mode: mode,
            isLastSection: true,
          ),
        ],
      ),
    );
  }

  IconButton? _buildReadMoreButton(BuildContext context) {
    if (beforeChild.readMoreUrl == null) {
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
            beforeChild.readMoreUrl!,
          );
          if (context.mounted) {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ArticlePage(
                  article: article,
                ),
              ),
            );
          }
        } catch (error) {
          if (context.mounted) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to load article: $error'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      },
    );
  }
}
