import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/widgets/base_layout.dart';
import 'package:flutter/material.dart';

class CoupleConversationsPage extends StatelessWidget {
  const CoupleConversationsPage({super.key});

  final primaryColor = FamRiseColorPalette.primaryRedSwatch;

  @override
  Widget build(BuildContext context) {
    // return BaseLayout();
    return Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(
            color: primaryColor[500],
          ),
          shape: Border(
              bottom: BorderSide(
            color: FamRiseColorPalette.blackGreySwatch[100]!,
            width: 1.0,
          )),
          title: Text('Conversations',
              style: TextStyle(
                color: primaryColor[500]!,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              )),
        ),
        body: Container(
          color: FamRiseColorPalette.blackGreySwatch[50],
          child: Center(
            child: Text(
              'Couple Conversations Page',
              style: TextStyle(
                color: primaryColor[500]!,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ));
  }
}
