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
        mode: mode,
        child: Container(
          color: FamRiseColorPalette.blackGreySwatch[50],
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 210.0),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: mode.color[500]!,
                        width: 2.0,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Start",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: FamRiseColorPalette.blackGreySwatch[900],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: SizedBox(
                      width: 180,
                      height: 300,
                      child: Container(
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
                              width: 4.0,
                            ),
                          ),
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(20),
                              bottomRight: Radius.circular(20)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Before child tile",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: FamRiseColorPalette.blackGreySwatch[900],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: SizedBox(
                      width: 180,
                      height: 300,
                      child: Container(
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
                            left: BorderSide(
                              color: mode.color[500]!,
                              width: 4.0,
                            ),
                          ),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomLeft: Radius.circular(20)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Before child tile",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: FamRiseColorPalette.blackGreySwatch[900],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}
