import '../core/game/duel.dart';
import '../core/game/game_info.dart';
import 'gen/app_localizations.dart';

String gameCategoryLabel(AppLocalizations l10n, GameCategory category) {
  return switch (category) {
    GameCategory.board => l10n.categoryBoard,
    GameCategory.puzzle => l10n.categoryPuzzle,
    GameCategory.arcade => l10n.categoryArcade,
  };
}

String playModeLabel(AppLocalizations l10n, PlayMode mode) {
  return switch (mode) {
    PlayMode.vsAi => l10n.modeVsAi,
    PlayMode.duo => l10n.modeDuo,
  };
}

String aiLevelLabel(AppLocalizations l10n, AiLevel level) {
  return switch (level) {
    AiLevel.easy => l10n.levelEasy,
    AiLevel.normal => l10n.levelNormal,
    AiLevel.hard => l10n.levelHard,
  };
}
