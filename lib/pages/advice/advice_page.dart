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
    final screenHeight = MediaQuery.of(context).size.height - 300;
    final cardHeight = screenHeight / 3;

    return Container(
      padding: const EdgeInsets.all(16.0),
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SecondaryMenuSelectionCard(
            title: "Tips",
            imagePath:
                "https://img.freepik.com/free-vector/creative-thinking-concept-illustration_114360-3165.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740",
            mode: mode,
            height: cardHeight,
            margin: const EdgeInsets.only(bottom: 16.0),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TipsPage(),
                ),
              );
            },
          ),
          SecondaryMenuSelectionCard(
            // title: "Quizzes",
            title: "Empowering Dictionary",
            imagePath:
                'https://img.freepik.com/premium-vector/parents-teaching-their-child-how-cook-family-making-food_277904-22115.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
            // imagePath:
            //     "https://img.freepik.com/premium-vector/telling-child-about-divorce-isolated-cartoon-vector-illustration_107173-39870.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_items_boosted&w=740",
            mode: mode,
            height: cardHeight,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EmpoweringDictionaryPage(),
                  // builder: (context) => RegularTalksPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
