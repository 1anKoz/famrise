import 'package:famrise/pages/parent/talks/hard_talks_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/not_implemented.dart';
import 'package:famrise/shared/core/widgets/secondary_menu_selection_card.dart';
import 'package:flutter/material.dart';

class TalksPage extends StatelessWidget {
  final Mode mode = Mode.parent;

  const TalksPage({super.key});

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
        'title': 'Hard Talks',
        'imagePath':
            'https://img.freepik.com/free-vector/hand-drawn-schizophrenia-illustration_52683-84481.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_items_boosted&w=740',
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HardTalksPage(),
            ),
          );
        },
      },
      {
        'title': 'More Coming Soon',
        'imagePath':
            'https://img.freepik.com/free-vector/flat-coming-soon-background_52683-58443.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NotImplemented(),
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
