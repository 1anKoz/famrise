import 'package:famrise/pages/articles/article_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/hard_talk_details.dart';
import 'package:famrise/shared/core/entities/hard_talk_tile.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/article_service.dart';
import 'package:famrise/shared/core/services/hard_talk_details_service.dart';
import 'package:famrise/shared/core/widgets/details_page_layout.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:famrise/shared/core/widgets/talk_stepper.dart';
import 'package:flutter/material.dart';

//TODO: Add a summary page or redirect back to the list on clicking final next button
class HardTalkDetailsPage extends StatefulWidget {
  final Mode mode;
  final HardTalkTile hardTalk;

  const HardTalkDetailsPage({
    super.key,
    required this.mode,
    required this.hardTalk,
  });

  @override
  State<HardTalkDetailsPage> createState() => _HardTalkDetailsPageState();
}

class _HardTalkDetailsPageState extends State<HardTalkDetailsPage> {
  late final HardTalkDetails hardTalkDetails;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    hardTalkDetails =
        HardTalkDetailsService().getHardTalkDetailsByTalkId(widget.hardTalk.id);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: "Hard Talk",
      mode: widget.mode,
      actionButton: _buildReadMoreButton(context),
      child: Column(
        children: [
          Expanded(
            child: DetailPageContainer(
              imagePath: widget.hardTalk.imageUrl,
              title: widget.hardTalk.title,
              overlayColor: widget.mode.color[700]!,
              sections: [
                TalkStepper(
                  currentStep: _currentStep,
                  onStepChanged: (step) {
                    setState(() {
                      _currentStep = step;
                    });
                  },
                  mode: widget.mode,
                  steps: [
                    TalkStep(
                      title: 'Before',
                      content: _buildBeforeContent(),
                    ),
                    TalkStep(
                      title: 'During',
                      content: _buildDuringContent(),
                    ),
                    TalkStep(
                      title: 'After',
                      content: _buildAfterContent(),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildNavigationButtons(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildBeforeContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DetailTextSection(
          icon: Icons.check_circle_outline,
          title: "Preparation",
          content: hardTalkDetails.before,
          mode: widget.mode,
        ),
        const SizedBox(height: 24),
        DetailListSection(
          icon: Icons.bookmark_outline,
          title: "Important Topics",
          items: hardTalkDetails.importantTopics,
          mode: widget.mode,
          isLastSection: true,
        ),
      ],
    );
  }

  Widget _buildDuringContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DetailTextSection(
          icon: Icons.chat_bubble_outline,
          title: "Conversation",
          content: hardTalkDetails.during,
          mode: widget.mode,
        ),
        const SizedBox(height: 24),
        DetailListSection(
          icon: Icons.question_answer_outlined,
          title: "Potential Questions",
          items: hardTalkDetails.potentialQuestions,
          mode: widget.mode,
          isLastSection: true,
        ),
      ],
    );
  }

  Widget _buildAfterContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DetailTextSection(
          icon: Icons.next_plan_outlined,
          title: "Follow-up",
          content: hardTalkDetails.after,
          mode: widget.mode,
        ),
        const SizedBox(height: 24),
        DetailListSection(
          icon: Icons.people_outline,
          title: "Advice for Parents",
          items: hardTalkDetails.adviceForParents,
          mode: widget.mode,
        ),
        const SizedBox(height: 24),
        DetailListSection(
          icon: Icons.child_care,
          title: "Advice for Children",
          items: hardTalkDetails.adviceForChildren,
          mode: widget.mode,
          isLastSection: true,
        ),
      ],
    );
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: _currentStep > 0
                  ? () {
                      setState(() {
                        _currentStep--;
                      });
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: FamRiseColorPalette.white,
                foregroundColor: widget.mode.color[500],
                disabledBackgroundColor: FamRiseColorPalette.white,
                disabledForegroundColor:
                    FamRiseColorPalette.blackGreySwatch[300],
                side: BorderSide(
                  color: _currentStep > 0
                      ? widget.mode.color[500]!
                      : FamRiseColorPalette.blackGreySwatch[300]!,
                  width: 2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.arrow_back_rounded,
                    color: _currentStep > 0
                        ? widget.mode.color[500]
                        : FamRiseColorPalette.blackGreySwatch[300],
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Previous",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 32),
          Expanded(
            child: ElevatedButton(
              onPressed: _currentStep < 2
                  ? () {
                      setState(() {
                        _currentStep++;
                      });
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _currentStep < 2
                    ? widget.mode.color[500]
                    : FamRiseColorPalette.blackGreySwatch[300],
                foregroundColor: FamRiseColorPalette.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Next",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: FamRiseColorPalette.white,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconButton? _buildReadMoreButton(BuildContext context) {
    if (hardTalkDetails.readMoreUrl == null) {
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
                valueColor:
                    AlwaysStoppedAnimation<Color>(widget.mode.color[500]!),
              ),
            );
          },
        );
        try {
          final article = await ArticleService().fetchArticleByUrl(
            hardTalkDetails.readMoreUrl!,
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
