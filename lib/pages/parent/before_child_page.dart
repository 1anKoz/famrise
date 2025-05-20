import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class BeforeChildPage extends StatelessWidget {
  const BeforeChildPage({super.key});
  final Mode mode = Mode.parent;

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
        title: "Before child",
        mode: Mode.parent,
        child: Container(
          color: FamRiseColorPalette.blackGreySwatch[50],
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 300,
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: mode.color[500]!,
                            width: 2.0,
                          ),
                        ),
                      ),
                      child: Text(
                        "Before child",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: FamRiseColorPalette.blackGreySwatch[900],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.settings),
                      onPressed: () {
                        // Handle settings button press
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 300,
                      child: Text(
                        "Before child",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: FamRiseColorPalette.blackGreySwatch[900],
                        ),
                      ),
                    ),
                    Container(
                      width: 48,
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: mode.color[500]!,
                            width: 2.0,
                          ),
                          bottom: BorderSide(
                            color: mode.color[500]!,
                            width: 2.0,
                          ),
                          right: BorderSide(
                            color: mode.color[500]!,
                            width: 2.0,
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(16),
                            bottomRight: Radius.circular(16)),
                      ),
                      child: Text(
                        "B",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: FamRiseColorPalette.blackGreySwatch[900],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.settings),
                      onPressed: () {
                        // Handle settings button press
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
