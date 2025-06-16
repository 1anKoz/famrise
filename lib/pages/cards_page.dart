import 'package:card_swiper/card_swiper.dart';
import 'package:famrise/pages/cards_summary_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/card_service.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';
import 'package:famrise/shared/core/entities/conversation_card.dart';

//TODO: Add timer
class CardsPage extends StatefulWidget {
  final String title;
  final String deckId;
  final Mode mode;

  const CardsPage({
    super.key,
    required this.title,
    required this.deckId,
    required this.mode,
  });

  @override
  State<CardsPage> createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> {
  final SwiperController _swiperController = SwiperController();
  late final List<ConversationCard> cards;
  int _currentIndex = 0;

  // Base font sizes for responsive scaling
  final double _baseQuestionFontSize = 22.0;
  final double _baseCounterFontSize = 16.0;
  final double _baseFooterFontSize = 14.0;
  final double _baseButtonLabelFontSize = 18.0;

  @override
  void initState() {
    super.initState();
    cards = CardService().getCards(widget.deckId);
  }

  void _goToSummary(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const CardsSummaryPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalCards = cards.length + 1;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Calculate responsive scale factors
    final scaleFactor = 0.9 + (screenWidth / 2500);

    // Calculate card dimensions based on screen size and orientation
    final cardWidth = isLandscape
        ? screenWidth * 0.45 // Less width in landscape
        : screenWidth * 0.85; // Most of the width in portrait

    final cardHeight = isLandscape
        ? screenHeight * 0.75 // Most of the height in landscape
        : screenHeight * 0.75; // Less height in portrait for buttons

    // Calculate responsive font sizes
    final questionFontSize = _baseQuestionFontSize * scaleFactor;
    final counterFontSize = _baseCounterFontSize * scaleFactor;
    final footerFontSize = _baseFooterFontSize * scaleFactor;
    final buttonLabelFontSize = _baseButtonLabelFontSize * scaleFactor;

    return SecondaryLayout(
      title: widget.title,
      mode: widget.mode,
      showExitConfirmation: true,
      exitConfirmationMessage:
          "Are you sure you want to exit?\nYour progress will be lost.",
      child: Container(
        color: FamRiseColorPalette.blackGreySwatch[50],
        child: isLandscape
            ? _buildLandscapeLayout(
                totalCards,
                cardWidth,
                cardHeight,
                questionFontSize,
                counterFontSize,
                footerFontSize,
                buttonLabelFontSize)
            : _buildPortraitLayout(
                totalCards,
                cardWidth,
                cardHeight,
                questionFontSize,
                counterFontSize,
                footerFontSize,
                buttonLabelFontSize),
      ),
    );
  }

  // Layout for portrait orientation
  Widget _buildPortraitLayout(
      int totalCards,
      double cardWidth,
      double cardHeight,
      double questionFontSize,
      double counterFontSize,
      double footerFontSize,
      double buttonLabelFontSize) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Expanded(
          child: Swiper(
            controller: _swiperController,
            axisDirection:
                AxisDirection.right, // Fix: Set correct swipe direction
            loop: false, // Fix: Disable looping
            itemBuilder: (BuildContext context, int index) {
              if (index < cards.length) {
                return _buildCard(cards[index], questionFontSize,
                    counterFontSize, footerFontSize);
              } else {
                return const SizedBox.shrink();
              }
            },
            itemCount: totalCards,
            itemWidth: cardWidth,
            itemHeight: cardHeight,
            layout: SwiperLayout.STACK,
            index: _currentIndex,
            viewportFraction: 0.9,
            scale: 0.9, // Scale down background cards
            onIndexChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });
              if (index == cards.length) {
                _goToSummary(context);
              }
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: _buildNavigationButton(
                  onPressed: () {
                    if (_currentIndex > 0) {
                      _swiperController.previous();
                    }
                  },
                  label: "Previous",
                  icon: Icons.arrow_back_rounded,
                  isPrimary: false,
                  fontSize: buttonLabelFontSize,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildNavigationButton(
                  onPressed: () {
                    if (_currentIndex < cards.length) {
                      _swiperController.next();
                    } else {
                      _goToSummary(context);
                    }
                  },
                  label: _currentIndex < cards.length - 1 ? "Next" : "Finish",
                  icon: _currentIndex < cards.length
                      ? Icons.arrow_forward_rounded
                      : Icons.check,
                  isPrimary: true,
                  fontSize: buttonLabelFontSize,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLandscapeLayout(
      int totalCards,
      double cardWidth,
      double cardHeight,
      double questionFontSize,
      double counterFontSize,
      double footerFontSize,
      double buttonLabelFontSize) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Swiper(
            controller: _swiperController,
            axisDirection: AxisDirection.right,
            loop: false,
            itemBuilder: (BuildContext context, int index) {
              if (index < cards.length) {
                return _buildCard(cards[index], questionFontSize,
                    counterFontSize, footerFontSize);
              } else {
                return const SizedBox.shrink();
              }
            },
            itemCount: totalCards,
            itemWidth: cardWidth,
            itemHeight: cardHeight,
            layout: SwiperLayout.STACK,
            index: _currentIndex,
            viewportFraction: 0.9,
            scale: 0.9,
            onIndexChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });
              if (index == cards.length) {
                _goToSummary(context);
              }
            },
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildNavigationButton(
                  onPressed: () {
                    if (_currentIndex > 0) {
                      _swiperController.previous();
                    }
                  },
                  label: "Previous",
                  icon: Icons.arrow_back_rounded,
                  isPrimary: false,
                  fontSize: buttonLabelFontSize,
                ),
                const SizedBox(height: 16),
                _buildNavigationButton(
                  onPressed: () {
                    if (_currentIndex < cards.length) {
                      _swiperController.next();
                    } else {
                      _goToSummary(context);
                    }
                  },
                  label: _currentIndex < cards.length - 1 ? "Next" : "Finish",
                  icon: _currentIndex < cards.length
                      ? Icons.arrow_forward_rounded
                      : Icons.check,
                  isPrimary: true,
                  fontSize: buttonLabelFontSize,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationButton({
    required VoidCallback onPressed,
    required String label,
    required IconData icon,
    required bool isPrimary,
    required double fontSize,
  }) {
    final Color buttonColor =
        isPrimary ? (widget.mode.color[500]!) : FamRiseColorPalette.white;

    final Color textIconColor =
        isPrimary ? FamRiseColorPalette.white : (widget.mode.color[500]!);

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: textIconColor,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        side: BorderSide(
          color: widget.mode.color[500] ?? Colors.grey,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isPrimary) Icon(icon, size: fontSize + 2, color: textIconColor),
          if (!isPrimary) const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: textIconColor,
            ),
          ),
          if (isPrimary) const SizedBox(width: 8),
          if (isPrimary) Icon(icon, size: fontSize + 2, color: textIconColor),
        ],
      ),
    );
  }

  Widget _buildCard(ConversationCard card, double questionFontSize,
      double counterFontSize, double footerFontSize) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: widget.mode.color[500]!,
            width: 2.0,
          ),
          boxShadow: [
            BoxShadow(
              color: (widget.mode.color[300]!).withValues(alpha: 0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "${cards.indexOf(card) + 1}/${cards.length}",
                  style: TextStyle(
                    fontSize: counterFontSize,
                    fontWeight: FontWeight.bold,
                    color: widget.mode.color[600]!,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final textSpan = TextSpan(
                      text: card.question,
                      style: TextStyle(
                        fontSize: questionFontSize,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    );

                    final textPainter = TextPainter(
                      text: textSpan,
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.center,
                      maxLines: null,
                    );

                    textPainter.layout(maxWidth: constraints.maxWidth);

                    final textOverflows =
                        textPainter.height > constraints.maxHeight;

                    if (textOverflows) {
                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            card.question,
                            style: TextStyle(
                              fontSize: questionFontSize,
                              height: 1.4,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    } else {
                      return Text(
                        card.question,
                        style: TextStyle(
                          fontSize: questionFontSize,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      );
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "FamRise - Conversations",
                  style: TextStyle(
                    fontSize: footerFontSize,
                    color: widget.mode.color[300] ?? Colors.grey[300],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
