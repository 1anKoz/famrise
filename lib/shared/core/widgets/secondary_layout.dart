import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

class SecondaryLayout extends StatelessWidget {
  const SecondaryLayout(
      {super.key,
      required this.child,
      required this.title,
      required this.mode});

  final String title;
  final Widget child;
  final Mode mode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          shape: Border(
            bottom: BorderSide(
              color: mode.color[500]!,
              width: 2.0,
            ),
          ),
          title: Text(title,
              style: TextStyle(
                color: mode.color[500],
                fontSize: 24,
                fontWeight: FontWeight.bold,
              )),
          iconTheme: IconThemeData(
            color: mode.color[500],
          ),
        ),
        body: child);
  }
}
