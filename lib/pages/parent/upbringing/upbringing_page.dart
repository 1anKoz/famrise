import 'package:famrise/pages/parent/upbringing/before_child_page.dart';
import 'package:famrise/pages/parent/upbringing/guidance_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_menu_selection_card.dart';
import 'package:flutter/material.dart';

class UpbringingPage extends StatelessWidget {
  const UpbringingPage({super.key});
  final Mode mode = Mode.parent;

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
            title: "Before Child",
            imagePath:
                "https://img.freepik.com/free-vector/cute-lovers-couple-pregnancy-characters-landscape_25030-39502.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740",
            mode: mode,
            height: cardHeight,
            margin: const EdgeInsets.only(bottom: 16.0),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BeforeChildPage(),
                ),
              );
            },
          ),
          SecondaryMenuSelectionCard(
            title: "Guidance",
            imagePath:
                "https://img.freepik.com/free-vector/parents-preparing-cute-daughter-school-love-study-backpack-flat-illustration-cartoon-illustration_74855-14475.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740",
            mode: mode,
            height: cardHeight,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GuidancePage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
