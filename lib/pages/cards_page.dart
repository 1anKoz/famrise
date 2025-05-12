import 'package:card_swiper/card_swiper.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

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
  final List<Map<String, String>> mockCards = [
    {
      'title':
          'lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec a diam lectus. Sed sit amet ipsum mauris. Maecenas congue ligula ac quam viverra nec consectetur ante hendrerit. Donec et mollis dolor. Praesent et diam eget libero egestas mattis sit amet vitae augue.',
      'description': 'Plan a fun game night with the whole family this weekend!'
    },
    {
      'title': 'Outdoor Adventure',
      'description':
          'Go hiking at the nearby national park and enjoy nature together.'
    },
    {
      'title': 'Cook Together',
      'description':
          'Prepare a special family meal where everyone contributes a dish.'
    },
    {
      'title': 'Memory Lane',
      'description':
          'Look through old family photos and share stories about them.'
    },
    {
      'title': 'Learn Something New',
      'description':
          'Take an online class or workshop as a family to learn a new skill.'
    },
  ];

  @override
  Widget build(BuildContext context) {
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
                return _buildCard(mockCards[index]);
              },
              itemCount: mockCards.length,
              itemWidth: 350.0,
              itemHeight: 600.0,
              layout: SwiperLayout.STACK,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _swiperController.previous();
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
                        _swiperController.next();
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
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCard(Map<String, String> cardData) {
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
                    Text(
                        "${mockCards.indexOf(cardData) + 1}/${mockCards.length}",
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
                  cardData['title']!,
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
