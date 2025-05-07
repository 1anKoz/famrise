import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette_old.dart';
import 'package:famrise/shared/core/models/menu_item.dart';

class HorizontalMenu extends StatelessWidget {
  final String header;
  final List<MenuItem> actions;
  final MaterialColor primaryColor;

  final double cardHeight = 150;
  final double cardWidth = 150;

  const HorizontalMenu(
      {super.key,
      required this.header,
      required this.actions,
      required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double totalWidth =
            actions.length * cardWidth + (actions.length - 1) * 20 + 40;

        bool isScrollable = totalWidth > constraints.maxWidth;

        return Column(
          children: [
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: primaryColor[400],
                      thickness: 2.0,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      header,
                      style: TextStyle(
                        color: primaryColor[400],
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: primaryColor[400],
                      thickness: 2.0,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: cardHeight,
              width: double.infinity,
              child: isScrollable
                  ? ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      separatorBuilder: (context, index) {
                        return const SizedBox(width: 20);
                      },
                      itemCount: actions.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: actions[index].onTap ??
                              () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        actions[index].targetPage,
                                  ),
                                );
                              },
                          child: Container(
                            width: cardWidth,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: primaryColor[400]!,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.network(
                                    actions[index].coverUrl,
                                    width: cardWidth,
                                    height: cardHeight,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4.0, horizontal: 8.0),
                                    decoration: BoxDecoration(
                                      color: FamRiseColorPalette
                                          .blackGreySwatch[100]!
                                          .withValues(alpha: 0.8),
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(14),
                                        bottomRight: Radius.circular(14),
                                      ),
                                    ),
                                    child: Text(
                                      actions[index].name,
                                      style: TextStyle(
                                        color: primaryColor[800],
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )
                  : Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: actions.map((action) {
                          return GestureDetector(
                            onTap: action.onTap ??
                                () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => action.targetPage,
                                    ),
                                  );
                                },
                            child: Container(
                              width: cardWidth,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      FamRiseColorPaletteOld.orangeSwatch[400]!,
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Image.network(
                                      action.coverUrl,
                                      width: cardWidth,
                                      height: cardHeight,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4.0, horizontal: 8.0),
                                      decoration: BoxDecoration(
                                        color: FamRiseColorPaletteOld
                                            .orangeSwatch[500]!
                                            .withValues(alpha: 0.8),
                                        borderRadius: const BorderRadius.only(
                                          bottomLeft: Radius.circular(14),
                                          bottomRight: Radius.circular(14),
                                        ),
                                      ),
                                      child: Text(
                                        action.name,
                                        style: TextStyle(
                                          color: FamRiseColorPaletteOld
                                              .tealSwatch[500],
                                          fontSize: 14.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
