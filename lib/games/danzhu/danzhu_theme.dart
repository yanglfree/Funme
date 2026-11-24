import 'package:flutter/material.dart';

import '../../core/theme/palette.dart';

/// Shared candy-style visual constants for the pinball cabinet, aligned with
/// Funme's [Candy] and [Palette] design tokens.
abstract final class DanzhuCandyTokens {
  static const cabinetTop = Color(0xFFFF86AE);
  static const cabinetMid = Color(0xFFFF6B9D);
  static const cabinetBottom = Color(0xFFE84F84);
  static const cabinetLip = Color(0xFFDB4A7C);

  static const glassTop = Color(0xFF3E4B8C);
  static const glassMid = Color(0xFF2D376E);
  static const glassBottom = Color(0xFF232B58);

  static const laneFill = Color(0xFF2B3466);
  static const lanePad = Color(0xFF42508C);
  static const cavityTop = Color(0xFF222A56);
  static const cavityBottom = Color(0xFF1A2044);

  static const tickerBg = Palette.ink;
  static const trayWellTop = Color(0xFF2B2750);
  static const trayWellBottom = Color(0xFF1F1C3E);

  static const cabinetRadius = 26.0;
  static const panelRadius = 18.0;
  static const controlRadius = 12.0;
  static const machineMaxWidth = 520.0;
  static const playfieldLogicalWidth = 460.0;
  static const playfieldLogicalHeight = 380.0;
  static const playfieldAspectRatio =
      playfieldLogicalWidth / playfieldLogicalHeight;

  static Color multiplierColor(int multiplier) => switch (multiplier) {
        2 => Candy.ocean.face,
        4 => Candy.mint.face,
        6 => Candy.sun.face,
        8 => Candy.orange.face,
        10 => Candy.cherry.face,
        _ => Candy.ocean.face,
      };

  static Candy multiplierCandy(int multiplier) => switch (multiplier) {
        2 => Candy.ocean,
        4 => Candy.mint,
        6 => Candy.sun,
        8 => Candy.orange,
        10 => Candy.cherry,
        _ => Candy.ocean,
      };
}
