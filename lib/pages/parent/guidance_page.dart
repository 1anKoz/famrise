import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class GuidancePage extends StatelessWidget {
  const GuidancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
        title: "Guidance",
        mode: Mode.parent,
        child: Container(
          color: FamRiseColorPalette.blackGreySwatch[50],
        ));
  }
}
