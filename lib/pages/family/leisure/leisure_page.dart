import 'package:famrise/pages/family/leisure/activity_tiles_page.dart';
import 'package:famrise/pages/parent/talks/hard_talks_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/not_implemented.dart';
import 'package:famrise/shared/core/widgets/secondary_menu_selection_card.dart';
import 'package:flutter/material.dart';

class LeisurePage extends StatelessWidget {
  final Mode mode = Mode.family;

  const LeisurePage({super.key});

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
            title: "Activities",
            imagePath:
                "https://img.freepik.com/free-vector/cartoon-family-sitting-home-with-gadgets_74855-6948.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740",
            mode: mode,
            height: cardHeight,
            margin: const EdgeInsets.only(bottom: 16.0),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActivityTilesPage(),
                ),
              );
            },
          ),
          SecondaryMenuSelectionCard(
            // title: "Quizzes",
            title: "More Coming Soon",
            imagePath:
                'https://img.freepik.com/free-vector/flat-coming-soon-background_52683-58443.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
            // imagePath:
            //     "https://img.freepik.com/premium-vector/telling-child-about-divorce-isolated-cartoon-vector-illustration_107173-39870.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_items_boosted&w=740",
            mode: mode,
            height: cardHeight,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NotImplemented(),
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
