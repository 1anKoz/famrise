import 'package:card_swiper/card_swiper.dart';
import 'package:famrise/pages/cards_summary_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/card_service.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';
import 'package:famrise/shared/core/entities/conversation_card.dart';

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

    return SecondaryLayout(
      title: widget.title,
      mode: widget.mode,
      child: Container(
        color: FamRiseColorPalette.blackGreySwatch[50],
        child: Column(
          children: [
            const SizedBox(height: 32),
            Swiper(
              controller: _swiperController,
              axisDirection: AxisDirection.right,
              loop: false,
              itemBuilder: (BuildContext context, int index) {
                if (index < cards.length) {
                  return _buildCard(cards[index]);
                } else {
                  // This is the summary "card"
                  // Optionally, you can show a loading indicator or nothing
                  // Navigation will happen automatically below
                  return const SizedBox.shrink();
                }
              },
              itemCount: totalCards,
              itemWidth: 350.0,
              itemHeight: 600.0,
              layout: SwiperLayout.STACK,
              index: _currentIndex,
              onIndexChanged: (int index) {
                setState(() {
                  _currentIndex = index;
                });
                if (index == cards.length) {
                  _goToSummary(context);
                }
              },
              onTap: (int index) {},
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentIndex > 0) {
                          _swiperController.previous();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: FamRiseColorPalette.white,
                        foregroundColor: widget.mode.color[500],
                        side: BorderSide(
                          color: widget.mode.color[500]!,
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
                            color: widget.mode.color[500],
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
                      onPressed: () {
                        if (_currentIndex < cards.length) {
                          _swiperController.next();
                        } else {
                          _goToSummary(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.mode.color[500],
                        foregroundColor: FamRiseColorPalette.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _currentIndex < cards.length - 1
                                ? "Next"
                                : "Finish",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            _currentIndex < cards.length
                                ? Icons.arrow_forward_rounded
                                : Icons.check,
                            color: FamRiseColorPalette.white,
                            size: 24,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCard(ConversationCard card) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: widget.mode.color[500]!,
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.mode.color.withValues(alpha: 0.5),
                spreadRadius: 3,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("${cards.indexOf(card) + 1}/${cards.length}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: widget.mode.color[500],
                        )),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                    child: Text(
                  textAlign: TextAlign.justify,
                  card.question,
                  style: TextStyle(
                    fontSize: 24,
                  ),
                )),
              ),
              Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    "FamRise - Conversations",
                    style: TextStyle(
                      fontSize: 16,
                      color: widget.mode.color[300],
                    ),
                  )),
            ],
          )),
    );
  }
}
