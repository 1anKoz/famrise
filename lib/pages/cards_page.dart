import 'package:card_swiper/card_swiper.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class CardsPage extends StatelessWidget {
  final String title;

  CardsPage({super.key, required this.title});

  // List of mock cards with text content
  final List<Map<String, String>> mockCards = [
    {
      'title': 'Family Game Night',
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
      title: title,
      mode: Mode.couple,
      child: Container(
        color: Colors.white,
        child: Center(
          child: Swiper(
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
        ),
      ),
    );
  }

  Widget _buildCard(Map<String, String> cardData) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 3,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: Icon(
                Icons.family_restroom,
                size: 120.0,
                color: Colors.blue.shade300,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cardData['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12.0),
                Text(
                  cardData['description'] ?? '',
                  style: const TextStyle(
                    fontSize: 18.0,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
