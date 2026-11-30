import 'package:flutter/foundation.dart';

import '../core/game/game_info.dart';
import 'gen/app_localizations.dart';

/// Localized display copy for one catalog game.
@immutable
class GameCopy {
  const GameCopy({
    required this.name,
    required this.tagline,
    required this.players,
    required this.age,
    required this.rules,
  });

  final String name;
  final String tagline;
  final String players;
  final String age;

  /// Rule bullets shown in the rules sheet, simplest first.
  final List<String> rules;
}

extension GameInfoCopy on GameInfo {
  GameCopy copy(AppLocalizations l10n) => gameCopyOf(l10n, id);
}

GameCopy gameCopyOf(AppLocalizations l10n, String id) {
  switch (id) {
    case 'tictactoe':
      return GameCopy(
        name: l10n.gameTictactoeName,
        tagline: l10n.gameTictactoeTagline,
        players: l10n.gameTictactoePlayers,
        age: l10n.gameTictactoeAge,
        rules: [
          l10n.gameTictactoeRule1,
          l10n.gameTictactoeRule2,
          l10n.gameTictactoeRule3,
          l10n.gameTictactoeRule4,
        ],
      );
    case 'gomoku':
      return GameCopy(
        name: l10n.gameGomokuName,
        tagline: l10n.gameGomokuTagline,
        players: l10n.gameGomokuPlayers,
        age: l10n.gameGomokuAge,
        rules: [
          l10n.gameGomokuRule1,
          l10n.gameGomokuRule2,
          l10n.gameGomokuRule3,
          l10n.gameGomokuRule4,
          l10n.gameGomokuRule5,
        ],
      );
    case 'weiqi':
      return GameCopy(
        name: l10n.gameWeiqiName,
        tagline: l10n.gameWeiqiTagline,
        players: l10n.gameWeiqiPlayers,
        age: l10n.gameWeiqiAge,
        rules: [
          l10n.gameWeiqiRule1,
          l10n.gameWeiqiRule2,
          l10n.gameWeiqiRule3,
          l10n.gameWeiqiRule4,
          l10n.gameWeiqiRule5,
          l10n.gameWeiqiRule6,
          l10n.gameWeiqiRule7,
        ],
      );
    case 'xiangqi':
      return GameCopy(
        name: l10n.gameXiangqiName,
        tagline: l10n.gameXiangqiTagline,
        players: l10n.gameXiangqiPlayers,
        age: l10n.gameXiangqiAge,
        rules: [
          l10n.gameXiangqiRule1,
          l10n.gameXiangqiRule2,
          l10n.gameXiangqiRule3,
          l10n.gameXiangqiRule4,
          l10n.gameXiangqiRule5,
          l10n.gameXiangqiRule6,
          l10n.gameXiangqiRule7,
        ],
      );
    case 'jungle':
      return GameCopy(
        name: l10n.gameJungleName,
        tagline: l10n.gameJungleTagline,
        players: l10n.gameJunglePlayers,
        age: l10n.gameJungleAge,
        rules: [
          l10n.gameJungleRule1,
          l10n.gameJungleRule2,
          l10n.gameJungleRule3,
          l10n.gameJungleRule4,
          l10n.gameJungleRule5,
          l10n.gameJungleRule6,
        ],
      );
    case 'junqi':
      return GameCopy(
        name: l10n.gameJunqiName,
        tagline: l10n.gameJunqiTagline,
        players: l10n.gameJunqiPlayers,
        age: l10n.gameJunqiAge,
        rules: [
          l10n.gameJunqiRule1,
          l10n.gameJunqiRule2,
          l10n.gameJunqiRule3,
          l10n.gameJunqiRule4,
          l10n.gameJunqiRule5,
          l10n.gameJunqiRule6,
        ],
      );
    case 'checkers':
      return GameCopy(
        name: l10n.gameCheckersName,
        tagline: l10n.gameCheckersTagline,
        players: l10n.gameCheckersPlayers,
        age: l10n.gameCheckersAge,
        rules: [
          l10n.gameCheckersRule1,
          l10n.gameCheckersRule2,
          l10n.gameCheckersRule3,
          l10n.gameCheckersRule4,
          l10n.gameCheckersRule5,
          l10n.gameCheckersRule6,
        ],
      );
    case 'ludo':
      return GameCopy(
        name: l10n.gameLudoName,
        tagline: l10n.gameLudoTagline,
        players: l10n.gameLudoPlayers,
        age: l10n.gameLudoAge,
        rules: [
          l10n.gameLudoRule1,
          l10n.gameLudoRule2,
          l10n.gameLudoRule3,
          l10n.gameLudoRule4,
          l10n.gameLudoRule5,
          l10n.gameLudoRule6,
          l10n.gameLudoRule7,
        ],
      );
    case 'snake':
      return GameCopy(
        name: l10n.gameSnakeName,
        tagline: l10n.gameSnakeTagline,
        players: l10n.gameSnakePlayers,
        age: l10n.gameSnakeAge,
        rules: [
          l10n.gameSnakeRule1,
          l10n.gameSnakeRule2,
          l10n.gameSnakeRule3,
          l10n.gameSnakeRule4,
          l10n.gameSnakeRule5,
        ],
      );
    case 'reversi':
      return GameCopy(
        name: l10n.gameReversiName,
        tagline: l10n.gameReversiTagline,
        players: l10n.gameReversiPlayers,
        age: l10n.gameReversiAge,
        rules: [
          l10n.gameReversiRule1,
          l10n.gameReversiRule2,
          l10n.gameReversiRule3,
          l10n.gameReversiRule4,
          l10n.gameReversiRule5,
        ],
      );
    case 'connect4':
      return GameCopy(
        name: l10n.gameConnect4Name,
        tagline: l10n.gameConnect4Tagline,
        players: l10n.gameConnect4Players,
        age: l10n.gameConnect4Age,
        rules: [
          l10n.gameConnect4Rule1,
          l10n.gameConnect4Rule2,
          l10n.gameConnect4Rule3,
          l10n.gameConnect4Rule4,
        ],
      );
    case 'merge2048':
      return GameCopy(
        name: l10n.gameMerge2048Name,
        tagline: l10n.gameMerge2048Tagline,
        players: l10n.gameMerge2048Players,
        age: l10n.gameMerge2048Age,
        rules: [
          l10n.gameMerge2048Rule1,
          l10n.gameMerge2048Rule2,
          l10n.gameMerge2048Rule3,
          l10n.gameMerge2048Rule4,
          l10n.gameMerge2048Rule5,
          l10n.gameMerge2048Rule6,
        ],
      );
    case 'sudoku':
      return GameCopy(
        name: l10n.gameSudokuName,
        tagline: l10n.gameSudokuTagline,
        players: l10n.gameSudokuPlayers,
        age: l10n.gameSudokuAge,
        rules: [
          l10n.gameSudokuRule1,
          l10n.gameSudokuRule2,
          l10n.gameSudokuRule3,
          l10n.gameSudokuRule4,
          l10n.gameSudokuRule5,
          l10n.gameSudokuRule6,
        ],
      );
    case 'pusher':
      return GameCopy(
        name: l10n.gamePusherName,
        tagline: l10n.gamePusherTagline,
        players: l10n.gamePusherPlayers,
        age: l10n.gamePusherAge,
        rules: [
          l10n.gamePusherRule1,
          l10n.gamePusherRule2,
          l10n.gamePusherRule3,
          l10n.gamePusherRule4,
          l10n.gamePusherRule5,
          l10n.gamePusherRule6,
          l10n.gamePusherRule7,
        ],
      );
    case 'danzhu':
      return GameCopy(
        name: l10n.gameDanzhuName,
        tagline: l10n.gameDanzhuTagline,
        players: l10n.gameDanzhuPlayers,
        age: l10n.gameDanzhuAge,
        rules: [
          l10n.gameDanzhuRule1,
          l10n.gameDanzhuRule2,
          l10n.gameDanzhuRule3,
          l10n.gameDanzhuRule4,
          l10n.gameDanzhuRule5,
        ],
      );
    default:
      return GameCopy(
        name: id,
        tagline: '',
        players: '',
        age: '',
        rules: const [],
      );
  }
}
