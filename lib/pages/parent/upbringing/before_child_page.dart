import 'package:famrise/pages/parent/upbringing/before_child_details.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/before_child_step.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:famrise/shared/core/widgets/zig_zag_layout.dart';
import 'package:flutter/material.dart';

class BeforeChildPage extends StatelessWidget {
  final Mode mode = Mode.parent;

  BeforeChildPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final steps = BeforeChildStep.values;

    // Create content tiles for each step
    final itemTiles = steps
        .map((step) => _buildStepTile(context, step, screenWidth))
        .toList();

    // Create the final "done" item
    final finalItem = _buildFinalItem(context);

    return SecondaryLayout(
      title: "Before child",
      mode: mode,
      child: ZigZagLayout(
        items: itemTiles,
        finalItem: finalItem,
        mode: mode,
        // Optional customizations can be added here
        // horizontalPadding: 40.0,
        // itemLinePadding: 38.0,
        // lineWidth: 4.0,
        // cornerRadius: 20.0,
        // sectionHeight: 340.0,
        // finalSectionHeight: 120.0,
        // startWithRightAlign: true,
      ),
    );
  }

  Widget _buildStepTile(
      BuildContext context, BeforeChildStep step, double screenWidth) {
    final tileWidth = screenWidth * 0.70;
    final tileHeight = 280.0;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          await Future.delayed(const Duration(milliseconds: 150));
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    BeforeChildDetails(step: step, mode: mode)),
          );
          // Add navigation or action here
        },
        splashColor: mode.color[500]!.withValues(alpha: 0.2),
        highlightColor: mode.color[500]!.withValues(alpha: 0.1),
        child: Ink(
          width: tileWidth,
          height: tileHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: mode.color[500]!,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image: NetworkImage(BeforeChildStepValues.imageUrls[step]!),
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
                      vertical: 8.0, horizontal: 12.0),
                  decoration: BoxDecoration(
                    color: FamRiseColorPalette.blackGreySwatch[100]!
                        .withValues(alpha: 0.8),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(18),
                      bottomRight: Radius.circular(18),
                    ),
                  ),
                  child: Text(
                    BeforeChildStepValues.names[step]!,
                    style: TextStyle(
                      color: mode.color[700],
                      fontSize: 18.0,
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
    );
  }

  Widget _buildFinalItem(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: 80.0,
        height: 80.0,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: mode.color[100]!,
            width: 4.0,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Icon(
            Icons.child_friendly_rounded,
            size: 64,
            color: mode.color[500]!,
          ),
        ),
      ),
    );
  }
}
