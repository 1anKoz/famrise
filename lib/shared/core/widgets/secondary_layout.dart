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
    this.showExitConfirmation = false,
    this.exitConfirmationMessage = "Are you sure you want to exit?",
  });

  final String title;
  final Widget child;
  final Mode mode;
  final IconButton? actionButton;
  final double baseTitleFontSize;
  final bool showExitConfirmation;
  final String exitConfirmationMessage;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final titleFontSize = baseTitleFontSize * (0.9 + (screenWidth / 2500));

    return PopScope(
      canPop: !showExitConfirmation,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) {
          return;
        }

        if (showExitConfirmation) {
          final shouldPop = await _showExitConfirmationDialog(context);
          if (shouldPop == true) {
            Navigator.of(context).pop();
          }
        }
      },
      child: Scaffold(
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
      ),
    );
  }

  Future<bool?> _showExitConfirmationDialog(BuildContext context) {
    // Calculate responsive values
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = 0.9 + (screenWidth / 2500);

    // Responsive font sizes
    final titleFontSize = 18.0 * scaleFactor;
    final contentFontSize = 16.0 * scaleFactor;
    final buttonFontSize = 15.0 * scaleFactor;

    // Responsive padding
    final dialogPadding = 16.0 * scaleFactor;
    final buttonPadding = 12.0 * scaleFactor;

    // Responsive border radius
    final borderRadius = 16.0 * scaleFactor;

    return showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(
              color: mode.color[300]!,
              width: 2,
            ),
          ),
          title: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: mode.color[500],
                size: titleFontSize * 1.5,
              ),
              SizedBox(width: dialogPadding * 0.75),
              Text(
                "Exit Confirmation",
                style: TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.bold,
                  color: mode.color[500],
                ),
              ),
            ],
          ),
          content: Padding(
            padding: EdgeInsets.symmetric(
              vertical: dialogPadding * 0.5,
              horizontal: dialogPadding * 0.25,
            ),
            child: Text(
              exitConfirmationMessage,
              style: TextStyle(
                fontSize: contentFontSize,
                color: FamRiseColorPalette.blackGreySwatch[700],
              ),
            ),
          ),
          actions: [
            Container(
              margin: EdgeInsets.only(
                bottom: dialogPadding * 0.75,
                right: dialogPadding * 0.5,
              ),
              child: TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(false);
                },
                style: TextButton.styleFrom(
                  backgroundColor: FamRiseColorPalette.white,
                  foregroundColor: mode.color[500],
                  padding: EdgeInsets.symmetric(
                    horizontal: buttonPadding * 1.5,
                    vertical: buttonPadding * 0.75,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(borderRadius * 0.75),
                  ),
                ),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    fontSize: buttonFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                bottom: dialogPadding * 0.75,
                right: dialogPadding,
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: mode.color[500],
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: buttonPadding * 1.5,
                    vertical: buttonPadding * 0.75,
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(borderRadius * 0.75),
                  ),
                ),
                child: Text(
                  "Exit",
                  style: TextStyle(
                    fontSize: buttonFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
          actionsPadding: EdgeInsets.only(top: dialogPadding * 0.5),
          actionsAlignment: MainAxisAlignment.end,
        );
      },
    );
  }
}
