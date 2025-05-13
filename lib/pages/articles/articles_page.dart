import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';

class ArticlesPage extends StatelessWidget {
  const ArticlesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: Center(
        child: Text(
          'Articles',
          style: TextStyle(
            color: FamRiseColorPalette.blackGreySwatch[900],
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
