import 'package:flutter/material.dart';
import '../constants/famrise_color_palette.dart';

enum Mode { couple, family, parent }

extension ModeColorExtension on Mode {
  MaterialColor get color {
    switch (this) {
      case Mode.couple:
        return FamRiseColorPalette.primaryRedSwatch;
      case Mode.family:
        return FamRiseColorPalette.darkBrownSwatch;
      case Mode.parent:
        return FamRiseColorPalette.mintGreenSwatch;
    }
  }
}
