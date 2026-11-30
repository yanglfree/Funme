import 'package:flutter/widgets.dart';

import '../theme/palette.dart';

enum GameCategory {
  board(Candy.ocean),
  puzzle(Candy.grape),
  arcade(Candy.orange);

  const GameCategory(this.candy);

  final Candy candy;
}

/// Paints a game's card icon. [t] runs 0→1 repeatedly for idle animation.
typedef GameIconPainter = void Function(Canvas canvas, Size size, double t);

/// Static, language-independent description of one game in the catalog.
///
/// User-visible copy (name, tagline, players, age, rules) lives in the ARB
/// catalogs and is resolved through `GameInfo.copy(l10n)`.
@immutable
class GameInfo {
  const GameInfo({
    required this.id,
    required this.category,
    required this.candy,
    required this.icon,
    required this.builder,
  });

  final String id;
  final GameCategory category;
  final Candy candy;
  final GameIconPainter icon;
  final WidgetBuilder builder;
}
