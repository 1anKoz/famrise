import 'package:famrise/pages/parent/upbringing/before_child_page.dart';
import 'package:famrise/pages/parent/upbringing/guidance_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

class UpbringingPage extends StatelessWidget {
  const UpbringingPage({super.key});
  final Mode mode = Mode.parent;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height - 300;
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () async {
                await Future.delayed(const Duration(milliseconds: 150));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BeforeChildPage(),
                  ),
                );
              },
              splashColor: mode.color[500]!.withValues(alpha: 0.2),
              highlightColor: mode.color[500]!.withValues(alpha: 0.1),
              child: Ink(
                height: screenHeight / 3,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: mode.color[500]!,
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://img.freepik.com/free-vector/cute-lovers-couple-pregnancy-characters-landscape_25030-39502.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 8.0),
                        decoration: BoxDecoration(
                          color: FamRiseColorPalette.blackGreySwatch[100]!
                              .withValues(alpha: 0.8),
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(14),
                            bottomRight: Radius.circular(14),
                          ),
                        ),
                        child: Text(
                          "Before Child",
                          style: TextStyle(
                            color: mode.color[700],
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () async {
                await Future.delayed(const Duration(milliseconds: 150));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GuidancePage(),
                  ),
                );
              },
              splashColor: mode.color[500]!.withValues(alpha: 0.2),
              highlightColor: mode.color[500]!.withValues(alpha: 0.1),
              child: Ink(
                height: screenHeight / 3,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: mode.color[500]!,
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://img.freepik.com/free-vector/parents-preparing-cute-daughter-school-love-study-backpack-flat-illustration-cartoon-illustration_74855-14475.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 8.0),
                        decoration: BoxDecoration(
                          color: FamRiseColorPalette.blackGreySwatch[100]!
                              .withValues(alpha: 0.8),
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(14),
                            bottomRight: Radius.circular(14),
                          ),
                        ),
                        child: Text(
                          "Guidance",
                          style: TextStyle(
                            color: mode.color[700],
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
