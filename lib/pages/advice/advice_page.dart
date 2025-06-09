import 'package:famrise/pages/advice/empowering_dictionary_page.dart';
import 'package:famrise/pages/advice/tips_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_menu_selection_card.dart';
import 'package:flutter/material.dart';

class AdvicePage extends StatelessWidget {
  const AdvicePage({super.key});

  final Mode mode = Mode.general;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final scaleFactor = 0.9 + (screenWidth / 2500);

    final padding = 16.0 * scaleFactor;

    final cardHeight =
        isLandscape ? screenHeight * 0.6 : (screenHeight - 300) / 3;

    final fontSize = 24.0 * scaleFactor * (isLandscape ? 0.8 : 1.0);
    final titleStyle = TextStyle(
      color: mode.color[700],
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );

    final cards = [
      {
        'title': 'Tips',
        'imagePath':
            'https://img.freepik.com/free-vector/creative-thinking-concept-illustration_114360-3165.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TipsPage(mode: mode),
            ),
          );
        },
      },
      {
        'title': 'Empowering Dictionary',
        'imagePath':
            'https://img.freepik.com/premium-vector/parents-teaching-their-child-how-cook-family-making-food_277904-22115.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EmpoweringDictionaryPage(mode: mode),
            ),
          );
        },
      },
    ];

    return Container(
      padding: EdgeInsets.all(padding),
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: isLandscape
          ? _buildLandscapeLayout(cards, cardHeight, titleStyle, scaleFactor)
          : _buildPortraitLayout(cards, cardHeight, titleStyle, scaleFactor),
    );
  }

  Widget _buildPortraitLayout(
    List<Map<String, dynamic>> cards,
    double cardHeight,
    TextStyle titleStyle,
    double scaleFactor,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: cards.map((card) {
        return Padding(
          padding: EdgeInsets.only(bottom: 16.0 * scaleFactor),
          child: SecondaryMenuSelectionCard(
            title: card['title'],
            imagePath: card['imagePath'],
            mode: mode,
            height: cardHeight,
            titleStyle: titleStyle,
            onTap: card['onTap'],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLandscapeLayout(
    List<Map<String, dynamic>> cards,
    double cardHeight,
    TextStyle titleStyle,
    double scaleFactor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: cards.map((card) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0 * scaleFactor),
            child: SecondaryMenuSelectionCard(
              title: card['title'],
              imagePath: card['imagePath'],
              mode: mode,
              height: cardHeight,
              titleStyle: titleStyle,
              onTap: card['onTap'],
            ),
          ),
        );
      }).toList(),
    );
  }
}
