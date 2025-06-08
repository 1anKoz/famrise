import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

class SecondaryLayout extends StatelessWidget {
  const SecondaryLayout({
    super.key,
    required this.child,
    required this.title,
    required this.mode,
    this.actionButton,
    this.baseTitleFontSize = 24.0,
  });

  final String title;
  final Widget child;
  final Mode mode;
  final IconButton? actionButton;
  final double baseTitleFontSize;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final titleFontSize = baseTitleFontSize * (0.9 + (screenWidth / 2500));

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
          shape: Border(
            bottom: BorderSide(
              color: mode.color[500]!,
              width: 2.0,
            ),
          ),
          title: Text(title,
              style: TextStyle(
                color: mode.color[500],
                fontSize: titleFontSize,
                fontWeight: FontWeight.bold,
              )),
          iconTheme: IconThemeData(
            color: mode.color[500],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0, bottom: 8.0),
              child: actionButton ?? const SizedBox(),
            )
          ]),
      backgroundColor: FamRiseColorPalette.blackGreySwatch[50],
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: FamRiseColorPalette.blackGreySwatch[50],
          child: child,
        ),
      ),
    );
  }
}
