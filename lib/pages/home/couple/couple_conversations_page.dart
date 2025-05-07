import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';

class CoupleConversationsPage extends StatelessWidget {
  const CoupleConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: Center(
        child: Text(
          'Couple Conversations',
          style: TextStyle(
            fontSize: 24,
            color: FamRiseColorPalette.primaryRedSwatch[700],
          ),
        ),
      ),
    );
  }
}
