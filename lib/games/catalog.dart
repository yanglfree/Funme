import '../core/art/game_icons.dart';
import '../core/game/game_info.dart';
import '../core/theme/palette.dart';
import 'checkers/checkers_page.dart';
import 'connect4/connect4_page.dart';
import 'danzhu/danzhu_page.dart';
import 'gomoku/gomoku_page.dart';
import 'jungle/jungle_page.dart';
import 'junqi/junqi_page.dart';
import 'ludo/ludo_page.dart';
import 'merge2048/merge2048_page.dart';
import 'pusher/pusher_page.dart';
import 'reversi/reversi_page.dart';
import 'snake/snake_page.dart';
import 'sudoku/sudoku_page.dart';
import 'tictactoe/tictactoe_page.dart';
import 'weiqi/weiqi_page.dart';
import 'xiangqi/xiangqi_page.dart';

/// Every game in the app, in home-screen order.
///
/// Only language-independent data lives here; localized names, taglines and
/// rules come from the ARB catalogs via `GameInfo.copy(l10n)`.
abstract final class GameCatalog {
  static const tictactoe = GameInfo(
    id: 'tictactoe',
    category: GameCategory.board,
    candy: Candy.berry,
    icon: GameIcons.tictactoe,
    builder: TicTacToePage.create,
  );

  static const gomoku = GameInfo(
    id: 'gomoku',
    category: GameCategory.board,
    candy: Candy.wood,
    icon: GameIcons.gomoku,
    builder: GomokuPage.create,
  );

  static const weiqi = GameInfo(
    id: 'weiqi',
    category: GameCategory.board,
    candy: Candy.mint,
    icon: GameIcons.weiqi,
    builder: WeiqiPage.create,
  );

  static const xiangqi = GameInfo(
    id: 'xiangqi',
    category: GameCategory.board,
    candy: Candy.cherry,
    icon: GameIcons.xiangqi,
    builder: XiangqiPage.create,
  );

  static const jungle = GameInfo(
    id: 'jungle',
    category: GameCategory.board,
    candy: Candy.lime,
    icon: GameIcons.jungle,
    builder: JunglePage.create,
  );

  static const junqi = GameInfo(
    id: 'junqi',
    category: GameCategory.board,
    candy: Candy.mint,
    icon: GameIcons.junqi,
    builder: JunqiPage.create,
  );

  static const checkers = GameInfo(
    id: 'checkers',
    category: GameCategory.board,
    candy: Candy.grape,
    icon: GameIcons.checkers,
    builder: CheckersPage.create,
  );

  static const ludo = GameInfo(
    id: 'ludo',
    category: GameCategory.board,
    candy: Candy.ocean,
    icon: GameIcons.ludo,
    builder: LudoPage.create,
  );

  static const snake = GameInfo(
    id: 'snake',
    category: GameCategory.arcade,
    candy: Candy.mint,
    icon: GameIcons.snake,
    builder: SnakePage.create,
  );

  static const reversi = GameInfo(
    id: 'reversi',
    category: GameCategory.board,
    candy: Candy.slate,
    icon: GameIcons.reversi,
    builder: ReversiPage.create,
  );

  static const connect4 = GameInfo(
    id: 'connect4',
    category: GameCategory.board,
    candy: Candy.sun,
    icon: GameIcons.connect4,
    builder: Connect4Page.create,
  );

  static const merge2048 = GameInfo(
    id: 'merge2048',
    category: GameCategory.puzzle,
    candy: Candy.orange,
    icon: GameIcons.merge2048,
    builder: Merge2048Page.create,
  );

  static const sudoku = GameInfo(
    id: 'sudoku',
    category: GameCategory.puzzle,
    candy: Candy.grape,
    icon: GameIcons.sudoku,
    builder: SudokuPage.create,
  );

  static const pusher = GameInfo(
    id: 'pusher',
    category: GameCategory.arcade,
    candy: Candy.berry,
    icon: GameIcons.pusher,
    builder: PusherPage.create,
  );

  static const danzhu = GameInfo(
    id: 'danzhu',
    category: GameCategory.arcade,
    candy: Candy.orange,
    icon: GameIcons.danzhu,
    builder: DanzhuPage.create,
  );

  static const all = <GameInfo>[
    ludo,
    checkers,
    xiangqi,
    junqi,
    jungle,
    gomoku,
    weiqi,
    reversi,
    connect4,
    tictactoe,
    merge2048,
    sudoku,
    snake,
    pusher,
    danzhu,
  ];
}

List<GameInfo> get gameCatalog => GameCatalog.all;
