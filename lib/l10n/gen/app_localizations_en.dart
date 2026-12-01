// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Funme';

  @override
  String get homeGreetingLateNight => 'It\'s late. Time for bed!';

  @override
  String get homeGreetingMorning => 'Good morning! What shall we play?';

  @override
  String get homeGreetingNoon => 'Lunchtime! Don\'t forget a nap.';

  @override
  String get homeGreetingAfternoon => 'Good afternoon! Ready for a challenge?';

  @override
  String get homeGreetingEvening => 'Good evening! One more round?';

  @override
  String get homeCategoryAll => 'All';

  @override
  String get categoryBoard => 'Board';

  @override
  String get categoryPuzzle => 'Puzzle';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get commonStart => 'Start';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonGotIt => 'Got it';

  @override
  String get commonKeepPlaying => 'Keep playing';

  @override
  String get commonExit => 'Quit';

  @override
  String get commonRestart => 'Restart';

  @override
  String get commonHome => 'Home';

  @override
  String get commonPlayAgain => 'Play again';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonHint => 'Hint';

  @override
  String get commonThinking => 'Thinking…';

  @override
  String get commonComputer => 'Computer';

  @override
  String get commonYou => 'You';

  @override
  String commonPlayer(int n) {
    return 'Player $n';
  }

  @override
  String get commonDraw => 'Draw';

  @override
  String get commonDrawExclaim => 'It\'s a draw!';

  @override
  String get commonYouWin => 'You win!';

  @override
  String get commonSoClose => 'So close!';

  @override
  String get commonTryAgain => 'Try again!';

  @override
  String commonWins(String name) {
    return '$name wins!';
  }

  @override
  String commonWinsReason(String name, String reason) {
    return '$name wins · $reason';
  }

  @override
  String commonWinsSimple(String name) {
    return '$name wins';
  }

  @override
  String commonThinkingRole(String role) {
    return '$role is thinking…';
  }

  @override
  String commonTurnRole(String role) {
    return '$role · Your turn';
  }

  @override
  String commonHowToPlay(String title) {
    return '$title · How to play';
  }

  @override
  String get commonScoreLabel => 'Score';

  @override
  String get commonBestLabel => 'Best';

  @override
  String get commonTimeLabel => 'Time';

  @override
  String get commonLevelLabel => 'Level';

  @override
  String get commonHintsLabel => 'Hints';

  @override
  String get commonMovesLabel => 'Moves';

  @override
  String get commonStarsLabel => 'Stars';

  @override
  String get commonPointsLabel => 'Points';

  @override
  String get commonFruitLabel => 'Fruit';

  @override
  String get commonLengthLabel => 'Length';

  @override
  String get commonMaxLabel => 'Max';

  @override
  String get commonResultWin => 'Win';

  @override
  String get commonResultDraw => 'Draw';

  @override
  String get commonResultLose => 'Loss';

  @override
  String get commonChampion => 'Champion';

  @override
  String get commonRunnerUp => 'Runner-up';

  @override
  String get commonThirdPlace => 'Third place';

  @override
  String get exitGameTitle => 'Leave the game?';

  @override
  String get exitGameMessage =>
      'Don\'t worry, your progress is saved automatically.\nCome back anytime to continue!';

  @override
  String get restartGameTitle => 'Start over?';

  @override
  String get restartGameMessage =>
      'The current round will be reset.\nDo you want to start a new game?';

  @override
  String get parentGateTitle => 'For grown-ups';

  @override
  String get parentGateReasonDefault => 'Enter Parent Center';

  @override
  String get parentGateReasonContinue => 'Continue playing';

  @override
  String get volumeOff => 'Off';

  @override
  String get resultNewRecordChampion => 'New record · Champion!';

  @override
  String get resultChampion => 'Champion podium!';

  @override
  String get resultRunnerUp => 'Runner-up podium!';

  @override
  String get resultThird => 'Third-place podium!';

  @override
  String get resultNewRecord => 'New record!';

  @override
  String get setupModeTitle => 'Match mode';

  @override
  String get setupVsAi => 'Vs computer';

  @override
  String get setupDuo => 'Two players';

  @override
  String get setupLevelTitle => 'Computer level';

  @override
  String get setupFirstTitle => 'Who goes first';

  @override
  String get setupHumanFirst => 'Me first';

  @override
  String get setupAiFirst => 'Computer first';

  @override
  String get levelEasy => 'Easy ★';

  @override
  String get levelNormal => 'Normal ★★';

  @override
  String get levelHard => 'Hard ★★★';

  @override
  String get modeVsAi => 'Vs computer';

  @override
  String get modeDuo => 'Two players';

  @override
  String modeVsAiWithLevel(String level) {
    return 'Vs AI · $level';
  }

  @override
  String get partySeatsTitle => 'How many players?';

  @override
  String get partyHumansTitle => 'Human players';

  @override
  String partyPlayerCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n players',
      one: '1 player',
    );
    return '$_temp0';
  }

  @override
  String partySameScreen(int n) {
    return '$n players · same screen';
  }

  @override
  String get partyOnlyMe => 'Just me';

  @override
  String partyKidsCount(int n) {
    return '$n kids';
  }

  @override
  String partySeatsWithLevel(int n, String level) {
    return '$n players · $level';
  }

  @override
  String partyGotThereFirst(String name) {
    return '$name got there first. Try again!';
  }

  @override
  String get playTimeRestTitle => 'Time for an eye break';

  @override
  String playTimeRestMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return 'You have played for $_temp0.\nLook far away, drink some water and stretch!';
  }

  @override
  String get playTimeParentUnlock => 'Grown-up unlock';

  @override
  String commonTryAgainWithReason(String reason) {
    return '$reason — try again!';
  }

  @override
  String get gameTictactoeName => 'Tic-Tac-Toe';

  @override
  String get gameTictactoeTagline => 'Three in a row wins';

  @override
  String get gameTictactoePlayers => '1–2 players';

  @override
  String get gameTictactoeAge => '4+';

  @override
  String get gameTictactoeRule1 =>
      'Two players take turns marking X or O in a 3×3 grid.';

  @override
  String get gameTictactoeRule2 =>
      'The first to line up three marks (across, down or diagonally) wins!';

  @override
  String get gameTictactoeRule3 =>
      'If the grid fills up with no line, it\'s a draw.';

  @override
  String get gameTictactoeRule4 =>
      'Tip: take the center square first — it\'s easier to win.';

  @override
  String get gameGomokuName => 'Gomoku';

  @override
  String get gameGomokuTagline => 'Five in a row';

  @override
  String get gameGomokuPlayers => '1–2 players';

  @override
  String get gameGomokuAge => '5+';

  @override
  String get gameGomokuRule1 =>
      'Black goes first. Players take turns placing stones on the intersections.';

  @override
  String get gameGomokuRule2 =>
      'The first to line up five stones (across, down or diagonally) wins!';

  @override
  String get gameGomokuRule3 =>
      'Press and hold the board to preview a spot; lift your finger to place a stone.';

  @override
  String get gameGomokuRule4 =>
      'Build your own line while blocking the line your opponent is about to complete.';

  @override
  String get gameGomokuRule5 =>
      'Little ones can start on the smaller 9×9 board.';

  @override
  String get gameWeiqiName => 'Go';

  @override
  String get gameWeiqiTagline => 'Surround territory, capture stones';

  @override
  String get gameWeiqiPlayers => '1–2 players';

  @override
  String get gameWeiqiAge => '6+';

  @override
  String get gameWeiqiRule1 =>
      'Black goes first. Players take turns placing stones on intersections; stones never move.';

  @override
  String get gameWeiqiRule2 =>
      'Empty points connected up, down, left and right of a stone are its \"liberties\". Fill every liberty of an opponent\'s stones to capture them!';

  @override
  String get gameWeiqiRule3 =>
      'You cannot play where a stone would have no liberties (suicide), unless that move captures the opponent\'s stones.';

  @override
  String get gameWeiqiRule4 =>
      'Ko rule: right after your stone is captured, you cannot recapture at the same spot immediately — play elsewhere first.';

  @override
  String get gameWeiqiRule5 =>
      'When there is nowhere good to play, tap \"Pass\". Two passes in a row end the game; the side with more stones and surrounded empty points wins!';

  @override
  String get gameWeiqiRule6 =>
      'Turn on the \"liberties\" switch above the board to see how many liberties each group has left (red means only 1 left — watch out!).';

  @override
  String get gameWeiqiRule7 =>
      'Little ones can start on the smaller 9×9 board.';

  @override
  String get gameXiangqiName => 'Chinese Chess';

  @override
  String get gameXiangqiTagline => 'Battle across the river';

  @override
  String get gameXiangqiPlayers => '1–2 players';

  @override
  String get gameXiangqiAge => '6+';

  @override
  String get gameXiangqiRule1 =>
      'Red moves first. Take turns moving one piece; trap the opponent\'s general with no legal move to win.';

  @override
  String get gameXiangqiRule2 =>
      'The chariot moves in straight lines any distance. The horse moves in an L shape, but a piece blocking its \"leg\" stops it.';

  @override
  String get gameXiangqiRule3 =>
      'The elephant moves two points diagonally. A piece in the middle of its path blocks it, and it can never cross the river.';

  @override
  String get gameXiangqiRule4 =>
      'The advisor moves one point diagonally inside the palace. The general moves one point straight inside the palace, and the two generals may not face each other.';

  @override
  String get gameXiangqiRule5 =>
      'The cannon moves like the chariot, but must jump over exactly one piece to capture.';

  @override
  String get gameXiangqiRule6 =>
      'Soldiers move forward only. After crossing the river they can also move sideways, but never backward.';

  @override
  String get gameXiangqiRule7 =>
      'Tap one of your pieces to see green dots for legal moves and red rings for captures.';

  @override
  String get gameJungleName => 'Jungle Chess';

  @override
  String get gameJungleTagline => 'Who\'s stronger: elephant or mouse?';

  @override
  String get gameJunglePlayers => '1–2 players';

  @override
  String get gameJungleAge => '5+';

  @override
  String get gameJungleRule1 =>
      'Every animal has a rank: elephant 8 > lion 7 > tiger 6 > leopard 5 > wolf 4 > dog 3 > cat 2 > mouse 1.';

  @override
  String get gameJungleRule2 =>
      'Move one square up, down, left or right. A stronger animal can capture an equal or weaker one.';

  @override
  String get gameJungleRule3 =>
      'The tiny mouse can sneak into the elephant\'s trunk and eat it, but the elephant can never eat the mouse!';

  @override
  String get gameJungleRule4 =>
      'Only the mouse can swim. The lion and tiger can jump across the river, unless a mouse is in the way.';

  @override
  String get gameJungleRule5 =>
      'Any animal that falls into the trap by the enemy\'s den can be eaten by anyone.';

  @override
  String get gameJungleRule6 => 'Charge into the enemy\'s den to win!';

  @override
  String get gameJunqiName => 'Army Chess';

  @override
  String get gameJunqiTagline => 'Flip pieces, capture the flag';

  @override
  String get gameJunqiPlayers => '1–2 players';

  @override
  String get gameJunqiAge => '7+';

  @override
  String get gameJunqiRule1 =>
      'All pieces start face down. The color of the first piece you flip becomes your side.';

  @override
  String get gameJunqiRule2 =>
      'On your turn, flip one piece or move one of your own pieces.';

  @override
  String get gameJunqiRule3 =>
      'Higher rank beats lower: marshal > general > major general > brigadier > colonel > major > captain > lieutenant > engineer. Equal ranks both disappear.';

  @override
  String get gameJunqiRule4 =>
      'Bombs destroy anything they touch. Mines and the flag cannot move: mines blow up whoever touches them, and only engineers can clear them.';

  @override
  String get gameJunqiRule5 =>
      'Black-and-white striped roads are railways: pieces can travel far along them, and engineers can even turn corners.';

  @override
  String get gameJunqiRule6 =>
      'Circles are camps — pieces inside cannot be captured. Carry off the enemy flag to win!';

  @override
  String get gameCheckersName => 'Chinese Checkers';

  @override
  String get gameCheckersTagline => 'Hop your marbles home';

  @override
  String get gameCheckersPlayers => '2–6 players';

  @override
  String get gameCheckersAge => '5+';

  @override
  String get gameCheckersRule1 =>
      'Each player has 10 marbles. Move them all into the triangle directly opposite.';

  @override
  String get gameCheckersRule2 =>
      'A marble can step into an empty hole right next to it, one step at a time.';

  @override
  String get gameCheckersRule3 =>
      'If any marble is next to yours and there is an empty hole right behind it, you can jump over!';

  @override
  String get gameCheckersRule4 =>
      'After a jump you can keep jumping — several jumps in one turn.';

  @override
  String get gameCheckersRule5 => 'The first to fill the opposite camp wins!';

  @override
  String get gameCheckersRule6 =>
      'Made a mistake? Tap Undo to go back one step.';

  @override
  String get gameLudoName => 'Ludo';

  @override
  String get gameLudoTagline => 'Roll the dice and take off';

  @override
  String get gameLudoPlayers => '2–4 players';

  @override
  String get gameLudoAge => '4+';

  @override
  String get gameLudoRule1 =>
      'Tap the die to roll. A 1, 3 or 6 moves a plane to the runway; a 5 sends it straight onto the track. After takeoff, wait for your next roll to move. Three 6s in a row is a penalty — the furthest plane goes back to the hangar.';

  @override
  String get gameLudoRule2 =>
      'Rolling a 6 (including on takeoff) gives you another roll, but three 6s in a row doesn\'t count!';

  @override
  String get gameLudoRule3 =>
      'Planes fly forward one square per point. Landing on a square of your own color jumps you 4 more squares.';

  @override
  String get gameLudoRule4 =>
      'Landing on a square with a little plane lets you fly along the dotted line!';

  @override
  String get gameLudoRule5 =>
      'Landing on another player\'s plane sends it back to the airport.';

  @override
  String get gameLudoRule6 =>
      'Fly into the runway of your own color; you need the exact number to reach the center, or you bounce back.';

  @override
  String get gameLudoRule7 => 'Get all your planes home to win!';

  @override
  String get gameSnakeName => 'Snake';

  @override
  String get gameSnakeTagline => 'Eat fruit, grow longer';

  @override
  String get gameSnakePlayers => '1 player';

  @override
  String get gameSnakeAge => '5+';

  @override
  String get gameSnakeRule1 =>
      'The snake waits for you at the start. Slide your finger on the board, or press the arrow keys, to set off.';

  @override
  String get gameSnakeRule2 =>
      'Eating fruit makes the snake longer and gives you 10 points.';

  @override
  String get gameSnakeRule3 =>
      'Every 5 fruits, a golden star appears — grab it for 50 points!';

  @override
  String get gameSnakeRule4 =>
      'Don\'t hit the walls (unless you chose \"wrap around\") or your own body.';

  @override
  String get gameSnakeRule5 =>
      'The longer the snake, the faster it goes. Keep going for a high score!';

  @override
  String get gameReversiName => 'Reversi';

  @override
  String get gameReversiTagline => 'Trap and flip';

  @override
  String get gameReversiPlayers => '1–2 players';

  @override
  String get gameReversiAge => '6+';

  @override
  String get gameReversiRule1 =>
      'Black goes first. Each move must trap one or more opponent stones between two of yours.';

  @override
  String get gameReversiRule2 =>
      'Trapped stones flip over and become your color!';

  @override
  String get gameReversiRule3 =>
      'You can trap across, down or diagonally — one move can flip many stones.';

  @override
  String get gameReversiRule4 =>
      'The little white dots show where you can play. If you have no move, your turn is skipped.';

  @override
  String get gameReversiRule5 =>
      'When the board is full or nobody can move, the player with more stones wins. The four corners are the most valuable!';

  @override
  String get gameConnect4Name => 'Connect Four';

  @override
  String get gameConnect4Tagline => 'Drop in four';

  @override
  String get gameConnect4Players => '1–2 players';

  @override
  String get gameConnect4Age => '4+';

  @override
  String get gameConnect4Rule1 =>
      'Players take turns dropping a piece into a column; it falls to the lowest empty slot.';

  @override
  String get gameConnect4Rule2 =>
      'The first to line up four of their pieces (across, down or diagonally) wins!';

  @override
  String get gameConnect4Rule3 =>
      'Press and hold to preview where your piece will land; release to drop it.';

  @override
  String get gameConnect4Rule4 =>
      'Don\'t forget to block your opponent\'s line!';

  @override
  String get gameMerge2048Name => '2048';

  @override
  String get gameMerge2048Tagline => 'Slide, merge, reach 2048';

  @override
  String get gameMerge2048Players => '1 player';

  @override
  String get gameMerge2048Age => '6+';

  @override
  String get gameMerge2048Rule1 =>
      'Slide up, down, left or right and all the number tiles slide that way.';

  @override
  String get gameMerge2048Rule2 =>
      'Two tiles with the same number merge into a bigger one (2+2=4, 4+4=8…).';

  @override
  String get gameMerge2048Rule3 =>
      'After every slide, a new 2 or 4 appears in an empty spot.';

  @override
  String get gameMerge2048Rule4 =>
      'Merge a 2048 tile to win! Keep going for an even higher score.';

  @override
  String get gameMerge2048Rule5 =>
      'The game ends when the board is full and no tiles can merge.';

  @override
  String get gameMerge2048Rule6 =>
      'Slid the wrong way? Tap the undo button in the top-right corner to go back one step.';

  @override
  String get gameSudokuName => 'Sudoku';

  @override
  String get gameSudokuTagline => '1 to 9, no repeats';

  @override
  String get gameSudokuPlayers => '1 player';

  @override
  String get gameSudokuAge => '7+';

  @override
  String get gameSudokuRule1 =>
      'Fill the empty cells with 1 to 9 so that every row, every column and every 3×3 box has no repeats.';

  @override
  String get gameSudokuRule2 =>
      'Tap an empty cell, then tap a number below to fill it; tap the same number again to erase.';

  @override
  String get gameSudokuRule3 =>
      'Repeating a number turns it red to remind you to check.';

  @override
  String get gameSudokuRule4 =>
      'Tap the pencil button to switch to notes and write small candidate numbers in a cell.';

  @override
  String get gameSudokuRule5 =>
      'Stuck? Tap the light bulb for a hint, but you\'ll lose a star.';

  @override
  String get gameSudokuRule6 =>
      'Mistakes are fine — tap undo to go back a step at any time.';

  @override
  String get gamePusherName => 'Coin Pusher';

  @override
  String get gamePusherTagline => 'Push coins, win big';

  @override
  String get gamePusherPlayers => '1 player';

  @override
  String get gamePusherAge => '4+';

  @override
  String get gamePusherRule1 =>
      'Drag your finger on the board to aim, then release (or tap \"Drop\") to drop a coin.';

  @override
  String get gamePusherRule2 =>
      'Watch the pusher move back and forth, and drop coins behind the pile. Coins on top fall to the lower level when they lose support.';

  @override
  String get gamePusherRule3 =>
      'Coins pushed over the edge into the tray are yours! You can drop your winnings again.';

  @override
  String get gamePusherRule4 =>
      'Gold coins are worth 3 coins, pink gems are worth 5 — push them down!';

  @override
  String get gamePusherRule5 =>
      'Coins that fall into the side slots are lost; only the front tray counts.';

  @override
  String get gamePusherRule6 =>
      'Arcade mode has no time limit — cash out whenever you like. Challenge mode gives you 90 seconds.';

  @override
  String get gamePusherRule7 =>
      'When you run out of coins or stop dropping, the pusher returns and waits for coins to settle before counting your winnings.';

  @override
  String get gameDanzhuName => 'Pinball';

  @override
  String get gameDanzhuTagline => 'Pull, launch, win prizes';

  @override
  String get gameDanzhuPlayers => '1 player';

  @override
  String get gameDanzhuAge => '5+';

  @override
  String get gameDanzhuRule1 =>
      'Tap +1, +5 or +10 to load at least 5 marbles. Tap \"Return\" before starting to take them back.';

  @override
  String get gameDanzhuRule2 =>
      'Tap \"Start\" to draw this round\'s lucky multiplier — all matching prize holes light up.';

  @override
  String get gameDanzhuRule3 =>
      'Drag down (or tap) the plunger on the right to build power, then release to fire the steel ball into the pins!';

  @override
  String get gameDanzhuRule4 =>
      'If the ball lands in a lit prize hole, you win marbles equal to \"marbles in × multiplier\", and a lucky point card may drop out.';

  @override
  String get gameDanzhuRule5 =>
      'Tap \"Cash out\" below at any time to see your winnings and star rating; progress is saved automatically if you leave.';

  @override
  String get gameTictactoeTeamCross => 'Team Cross';

  @override
  String get gameTictactoeTeamCircle => 'Team Circle';

  @override
  String get gameTictactoeLineReason => 'Three in a row';

  @override
  String get gameTictactoeBoardFullReason => 'The board is full';

  @override
  String get gameGomokuBlack => 'Black';

  @override
  String get gameGomokuWhite => 'White';

  @override
  String get gameGomokuFiveInRowReason => 'Five in a row';

  @override
  String get gameGomokuBoardFullReason => 'The board is full';

  @override
  String get gameGomokuBoardSize => 'Board size';

  @override
  String get gameGomokuSizeSmall => 'Small 9×9';

  @override
  String get gameGomokuSizeMedium => 'Medium 13×13';

  @override
  String get gameGomokuSizeLarge => 'Large 15×15';

  @override
  String get gameWeiqiBlack => 'Black';

  @override
  String get gameWeiqiWhite => 'White';

  @override
  String gameWeiqiScore(String black, String white) {
    return 'Black $black points · White $white points';
  }

  @override
  String get gameWeiqiBoardSize => 'Board size';

  @override
  String get gameWeiqiSizeSmall => 'Small 9×9';

  @override
  String get gameWeiqiSizeMedium => 'Medium 13×13';

  @override
  String get gameWeiqiSizeStandard => 'Standard 19×19';

  @override
  String get gameWeiqiLibertiesTitle => 'Show liberties';

  @override
  String get gameWeiqiLibertiesOff => 'Off';

  @override
  String get gameWeiqiLibertiesOn => 'On';

  @override
  String get gameWeiqiLibertiesShort => 'Liberties';

  @override
  String get gameWeiqiSwitchOn => 'On';

  @override
  String get gameWeiqiSwitchOff => 'Off';

  @override
  String get gameWeiqiPass => 'Pass';

  @override
  String get gameWeiqiHintPass => 'Hint: pass this turn';

  @override
  String get gameWeiqiBothPass => 'Both sides passed. Counting time!';

  @override
  String get gameWeiqiPassBlack => 'Black passes';

  @override
  String get gameWeiqiPassWhite => 'White passes';

  @override
  String gameWeiqiCaptureFlash(int n) {
    return 'Captured $n stones!';
  }

  @override
  String gameWeiqiCapturesLabel(int n) {
    return 'Captured $n';
  }

  @override
  String gameWeiqiKomi(String komi) {
    return 'White bonus $komi';
  }

  @override
  String get gameWeiqiKoWarning => 'Ko! You cannot recapture right away.';

  @override
  String get gameWeiqiSuicideWarning => 'No liberties there. Try another spot!';

  @override
  String get gameXiangqiRed => 'Red';

  @override
  String get gameXiangqiBlack => 'Black';

  @override
  String get gameXiangqiCheckmateReason => 'checkmate';

  @override
  String get gameXiangqiStalemateReason => 'no legal moves left';

  @override
  String get gameXiangqiRepetitionReason =>
      'the same position appeared three times';

  @override
  String get gameXiangqiQuietReason => 'no capture in 60 moves';

  @override
  String get gameXiangqiCheck => 'Check!';

  @override
  String gameReversiBlackScore(int n) {
    return 'Black $n';
  }

  @override
  String gameReversiWhiteScore(int n) {
    return 'White $n';
  }

  @override
  String gameReversiScore(String black, String white) {
    return '$black to $white';
  }

  @override
  String get gameReversiSkipWhite => 'White has no move. Skipped!';

  @override
  String get gameReversiSkipBlack => 'Black has no move. Skipped!';

  @override
  String get gameConnect4Red => 'Red';

  @override
  String get gameConnect4Yellow => 'Yellow';

  @override
  String get gameConnect4LineReason => 'Four in a row';

  @override
  String get gameConnect4BoardFullReason => 'The board is full';

  @override
  String get gameJungleSideRed => 'Red team';

  @override
  String get gameJungleSideBlue => 'Blue team';

  @override
  String get gameJungleWinDen => 'Charged into the enemy den';

  @override
  String get gameJungleWinNoMoves => 'The opponent has no moves left';

  @override
  String get gameJungleDrawQuiet => 'Fifty rounds with no captures';

  @override
  String get gameJungleMouseEatsElephant => 'Mouse eats elephant!';

  @override
  String get gameJungleLionJumpsRiver => 'Lion jumps the river!';

  @override
  String get gameJungleTigerJumpsRiver => 'Tiger jumps the river!';

  @override
  String get gameJunqiSideRed => 'Red side';

  @override
  String get gameJunqiSideBlue => 'Blue side';

  @override
  String get gameJunqiFirstMover => 'First to move';

  @override
  String get gameJunqiSecondMover => 'Second to move';

  @override
  String get gameJunqiWinFlag => 'Carried off the enemy flag';

  @override
  String get gameJunqiWinNoMoves => 'The opponent has no moves left';

  @override
  String get gameJunqiDrawQuiet => 'Forty rounds with no captures';

  @override
  String get gameJunqiFlashTrade => 'Both pieces are gone!';

  @override
  String get gameJunqiFlashBomb => 'Boom!';

  @override
  String get gameJunqiFlashMine => 'Stepped on a mine!';

  @override
  String get gameJunqiFlashDig => 'Engineer clears the mine!';

  @override
  String get gameJunqiFlashFlag => 'Flag captured!';

  @override
  String get gameCheckersCampRed => 'Red';

  @override
  String get gameCheckersCampYellow => 'Yellow';

  @override
  String get gameCheckersCampGreen => 'Green';

  @override
  String get gameCheckersCampBlue => 'Blue';

  @override
  String get gameCheckersCampPurple => 'Purple';

  @override
  String get gameCheckersCampOrange => 'Orange';

  @override
  String get gameCheckersWinAllHome =>
      'Every marble hopped into the opposite camp';

  @override
  String get gameCheckersWinFarthest => 'Travelled the furthest';

  @override
  String get gameLudoColorRed => 'Red';

  @override
  String get gameLudoColorYellow => 'Yellow';

  @override
  String get gameLudoColorBlue => 'Blue';

  @override
  String get gameLudoColorGreen => 'Green';

  @override
  String get gameLudoProgressRestored => 'Picked up your last game';

  @override
  String get gameLudoWinAllHome => 'All planes made it home safely';

  @override
  String get gameLudoTripleSix => 'Three 6s in a row! Back to the hangar';

  @override
  String get gameLudoNoMoves => 'No plane can move';

  @override
  String get gameLudoTakeoff => 'Takeoff!';

  @override
  String get gameLudoJump => 'Jump!';

  @override
  String get gameLudoFly => 'Flying over!';

  @override
  String get gameLudoHome => 'Home!';

  @override
  String get gameLudoBomb => 'Air strike! Send them home!';

  @override
  String get gameLudoCrash => 'Crash!';

  @override
  String get gameLudoPlanesTitle => 'Planes per player';

  @override
  String get gameLudoPlanesTwo => '2 planes (quick)';

  @override
  String get gameLudoPlanesFour => '4 planes (standard)';

  @override
  String gameLudoComputerRolling(String color) {
    return '$color computer is rolling…';
  }

  @override
  String gameLudoComputerThinking(String color) {
    return '$color computer is thinking…';
  }

  @override
  String get gameLudoTapDice => 'Tap the dice!';

  @override
  String get gameLudoNeedTakeoffRoll => 'Roll a 1, 3, 5 or 6 to take off';

  @override
  String get gameLudoTapPlane => 'Tap a glowing plane';

  @override
  String get gameSnakeSpeedTitle => 'Speed';

  @override
  String get gameSnakeSpeedSlow => 'Slow crawl';

  @override
  String get gameSnakeSpeedNormal => 'Normal';

  @override
  String get gameSnakeSpeedFast => 'Super fast ⚡';

  @override
  String get gameSnakeWallTitle => 'Walls';

  @override
  String get gameSnakeWallSolid => 'Hitting a wall ends the round';

  @override
  String get gameSnakeWallWrap => 'Walls wrap around';

  @override
  String get gameSnakeControlsTitle => 'Controls';

  @override
  String get gameSnakeControlsBoth => 'Arrow pad and swipe';

  @override
  String get gameSnakeControlsSwipe => 'Swipe only';

  @override
  String get gameSnakeSpeedLabelSlow => 'Slow';

  @override
  String get gameSnakeSpeedLabelFast => 'Fast';

  @override
  String get gameSnakeSpeedLabelStandard => 'Standard';

  @override
  String gameSnakeModeClassic(String speed) {
    return 'Classic · $speed';
  }

  @override
  String gameSnakeModeWrap(String speed) {
    return 'Wrap · $speed';
  }

  @override
  String gameSnakeSummary(int fruit, int length) {
    return 'Fruit $fruit · Length $length';
  }

  @override
  String get gameSnakeWinTitle => 'So awesome!';

  @override
  String get gameSnakeCrashTitle => 'Crash!';

  @override
  String get gameSnakeWinMessage => 'The snake is nice and full';

  @override
  String get gameSnakeLoseMessage => 'Try again and eat more fruit';

  @override
  String get gameSnakePaused => 'Paused · Tap to continue';

  @override
  String get gameSnakeGo => 'Go!';

  @override
  String get gameSnakeReadyHint => 'Swipe or press an arrow to start';

  @override
  String get gameMerge2048BoardTitle => 'Board';

  @override
  String get gameMerge2048SizeClassic => 'Classic 4×4';

  @override
  String get gameMerge2048SizeRelaxed => 'Relaxed 5×5';

  @override
  String gameMerge2048Summary(int tile) {
    return 'Biggest tile $tile';
  }

  @override
  String get gameMerge2048WinTitle => 'You made 2048!';

  @override
  String get gameMerge2048GreatTitle => 'So awesome!';

  @override
  String get gameMerge2048NoSpaceTitle => 'No space left';

  @override
  String get gameMerge2048WinMessage => 'You merged 2048. Amazing!';

  @override
  String get gameMerge2048LoseMessage =>
      'Play again and merge even bigger numbers';

  @override
  String get gameMerge2048KeepGoing => 'Keep going';

  @override
  String get gameMerge2048Footer =>
      'Swipe the board and matching numbers merge together';

  @override
  String get gameSudokuLevelEasy => 'Easy';

  @override
  String get gameSudokuLevelNormal => 'Normal';

  @override
  String get gameSudokuLevelHard => 'Challenge';

  @override
  String get gameSudokuSummaryNoHints => 'Cleared with no hints';

  @override
  String gameSudokuSummaryHints(int hints) {
    return 'Used $hints hints';
  }

  @override
  String get gameSudokuWinTitle => 'Solved!';

  @override
  String get gameSudokuWinMessageNoHints =>
      'You did not use any hints. Amazing!';

  @override
  String gameSudokuWinMessageHints(int hints) {
    return 'You used $hints hints. Try without hints next time';
  }

  @override
  String get gamePusherSetupModeTitle => 'Play mode';

  @override
  String get gamePusherModeEndlessChoice => 'Arcade · no time limit';

  @override
  String get gamePusherModeTimedChoice => '90-second challenge';

  @override
  String get gamePusherSetupCoinsTitle => 'Starting coins';

  @override
  String get gamePusherCoins20 => '20 coins';

  @override
  String get gamePusherCoins30 => '30 coins';

  @override
  String get gamePusherCoins40 => '40 coins';

  @override
  String get gamePusherSetupSpeedTitle => 'Pusher speed';

  @override
  String get gamePusherSpeedSlow => 'Slow push 🐢';

  @override
  String get gamePusherSpeedNormal => 'Normal';

  @override
  String get gamePusherSpeedFast => 'Super fast ⚡';

  @override
  String get gamePusherModeTimed => '90-second challenge';

  @override
  String get gamePusherModeArcade => 'Arcade mode';

  @override
  String gamePusherSummary(int gems, int lost) {
    return 'Gems $gems · Recycled $lost';
  }

  @override
  String get gamePusherResultTimeUp => 'Challenge complete';

  @override
  String get gamePusherResultOutOfCoins => 'Out of coins!';

  @override
  String get gamePusherResultGain => 'This round';

  @override
  String gamePusherResultMessage(int score) {
    return 'You collected $score coins. Find a good spot and play again!';
  }

  @override
  String get gamePusherLabelWon => 'Won';

  @override
  String get gamePusherLabelGems => 'Gems';

  @override
  String get gamePusherLabelRecycled => 'Recycled';

  @override
  String gamePusherChipHeld(int n) {
    return 'In hand $n';
  }

  @override
  String gamePusherChipWon(int n) {
    return 'Won $n';
  }

  @override
  String get gamePusherChipPaused => 'Paused';

  @override
  String get gamePusherChipSettling => 'Waiting for coins…';

  @override
  String gamePusherChipTime(int n) {
    return 'Time $n';
  }

  @override
  String gamePusherChipBest(int n) {
    return 'Best $n';
  }

  @override
  String get gamePusherHintPaused => 'Tap play to keep going';

  @override
  String get gamePusherHintSettling =>
      'The pusher is resetting. Settling in a moment.';

  @override
  String get gamePusherHintAim =>
      'Drag to aim · Release to drop · Side slots do not pay back';

  @override
  String get gamePusherButtonDrop => 'Drop!';

  @override
  String get gamePusherButtonWaiting => 'Waiting';

  @override
  String get gamePusherButtonCollect => 'Collect';

  @override
  String get gamePusherTrayLabel => 'Front tray pays out';

  @override
  String gameDanzhuModeRounds(int n) {
    return '$n rounds';
  }

  @override
  String gameDanzhuSummary(int cards, int remaining) {
    return 'Cards $cards · Beads left $remaining';
  }

  @override
  String get gameDanzhuResultOutOfBeads => 'Out of beads!';

  @override
  String get gameDanzhuResultGain => 'This round';

  @override
  String gameDanzhuResultMessage(int score, int cards) {
    return 'You won $score beads and collected $cards score cards!';
  }

  @override
  String get gameDanzhuLabelWon => 'Won';

  @override
  String get gameDanzhuLabelCards => 'Score cards';

  @override
  String get gameDanzhuLabelRemaining => 'Beads left';

  @override
  String get gameDanzhuBadgeEmpty => 'No beads left';

  @override
  String get gameDanzhuBadgeInsert => 'Insert beads';

  @override
  String get gameDanzhuBadgeWeakPull => 'Pull harder';

  @override
  String get gameDanzhuBadgeLocked => 'Multiplier locked';

  @override
  String get gameDanzhuBadgeRunning => 'Rolling';

  @override
  String get gameDanzhuBadgeReturning => 'Returning';

  @override
  String get gameDanzhuLabelSettling => 'Settling';

  @override
  String get gameDanzhuBadgeDone => 'Round done';

  @override
  String gameDanzhuStatusEmpty(int n) {
    return 'You need at least $n beads. Tap Cash out or start over!';
  }

  @override
  String gameDanzhuStatusInsert(int n) {
    return 'Insert at least $n beads, then tap Start to draw your lucky multiplier!';
  }

  @override
  String get gameDanzhuStatusWeakPull =>
      'That was a little weak. Pull down a bit more!';

  @override
  String get gameDanzhuStatusLocked =>
      'Lucky multiplier locked. Pull the lever down to launch!';

  @override
  String get gameDanzhuStatusLaunching => 'Here it goes!';

  @override
  String get gameDanzhuStatusReturning =>
      'The ball is rolling back to the launcher…';

  @override
  String gameDanzhuStatusWin(int n) {
    return 'Great job! You won $n beads!';
  }

  @override
  String get gameDanzhuStatusLose => 'So close! You will get it next time!';

  @override
  String get gameDanzhuStatusComplete =>
      'Round complete. Tap Play again to keep going!';

  @override
  String get gameDanzhuStatusCompleteEmpty =>
      'No beads left. Tap Cash out to see your score!';

  @override
  String gameDanzhuChipWon(int n) {
    return 'Won $n';
  }

  @override
  String gameDanzhuChipBest(int n) {
    return 'Best $n';
  }

  @override
  String get gameDanzhuButtonCashOut => 'Cash out';

  @override
  String get gameDanzhuPanelField => 'Playfield';

  @override
  String get gameDanzhuPanelInsert => 'BEAD IN';

  @override
  String get gameDanzhuPanelLever => 'LEVER';

  @override
  String get gameDanzhuButtonStart => 'Start';

  @override
  String get gameDanzhuWinFlash => 'WIN!';

  @override
  String gameDanzhuCardsPill(int n) {
    return 'Cards $n';
  }

  @override
  String get gameDanzhuMultiplierUndecided => 'Multiplier not set';

  @override
  String gameDanzhuMultiplierValue(int n) {
    return '${n}x';
  }

  @override
  String gameDanzhuGateLabel(int n) {
    return '${n}x gate';
  }

  @override
  String gameDanzhuGateLit(int n) {
    return '${n}x gate, lit';
  }

  @override
  String gameDanzhuGateSelected(int n) {
    return '${n}x gate, current multiplier';
  }

  @override
  String get gameDanzhuBeadUnit => 'beads';

  @override
  String get gameDanzhuButtonRefund => 'Take back';

  @override
  String get gameDanzhuPlungerSemantics =>
      'Pull the spring lever down to launch';

  @override
  String get gameDanzhuPlungerDisabled => 'Lever is locked';

  @override
  String get gameDanzhuPlungerHint =>
      'Tap to launch quickly, or drag down to build power';

  @override
  String get gameDanzhuLeverLocked => 'Locked';

  @override
  String get gameDanzhuLeverPullMe => 'Pull';

  @override
  String gameDanzhuTraySemantics(int beads, int cards) {
    return 'Prize tray, $beads prize beads, $cards score cards';
  }

  @override
  String get gameDanzhuTrayBeadsLabel => 'BEAD OUT';

  @override
  String gameDanzhuTrayBeadsCount(int n) {
    return 'Prize beads $n';
  }

  @override
  String get gameDanzhuTrayCardsLabel => 'CARD OUT';

  @override
  String get gameDanzhuCardFace => 'LUCKY CARD';

  @override
  String get gameDanzhuCardCollectSemantics =>
      'A score card came out. Tap to collect';

  @override
  String get gameDanzhuPayoutMouth => 'Prize bead outlet';

  @override
  String get gameDanzhuPhaseInserting => 'Insert beads';

  @override
  String get gameDanzhuPhaseArmed => 'Pull the lever';

  @override
  String get gameDanzhuPhaseLaunching => 'Ball in flight';

  @override
  String get gameDanzhuPhaseReturning => 'Heading back';

  @override
  String get gameDanzhuPhasePayout => 'Giving out prizes';

  @override
  String get gameDanzhuPhaseComplete => 'Round complete';

  @override
  String get gameDanzhuActionReleaseLever => 'Let go';

  @override
  String get gameDanzhuActionWait => 'Waiting for result';

  @override
  String get gameDanzhuActionPayout => 'Paying out';

  @override
  String get parentsTitle => 'Parent Center';

  @override
  String get parentsSoundSection => 'Sound and haptics';

  @override
  String get parentsSoundEffects => 'Game sounds';

  @override
  String get parentsBackgroundMusic => 'Background music';

  @override
  String get parentsHaptics => 'Haptics';

  @override
  String get parentsVolumeLabel => 'App volume';

  @override
  String get parentsEyeBreakTitle => 'Eye-break reminder';

  @override
  String get parentsEyeBreakDescription =>
      'When play time reaches the limit, the app reminds your child to rest. A grown-up must unlock to continue.';

  @override
  String get parentsEyeBreakOff => 'Off';

  @override
  String parentsEyeBreakMinutes(int n) {
    return '$n min';
  }

  @override
  String get parentsGameTimeTitle => 'Game time';

  @override
  String get parentsPrivacyTitle => 'Privacy and safety';

  @override
  String get parentsPrivacyOffline =>
      'Runs fully offline. No internet and no account needed.';

  @override
  String get parentsPrivacyNoData =>
      'No personal information or usage data is collected or uploaded.';

  @override
  String get parentsPrivacyNoAds =>
      'No ads, no in-app purchases and no external links.';

  @override
  String get parentsPrivacyLocalRecords =>
      'Game records stay on this device and can be cleared anytime.';

  @override
  String get parentsRecordsTitle => 'Game records';

  @override
  String parentsRecordsSummary(int stars, int rounds) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: '$stars stars',
      one: '1 star',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rounds',
      one: '1 round',
    );
    return 'So far $_temp0 collected and $_temp1 recorded.';
  }

  @override
  String get parentsExportJson => 'Export JSON';

  @override
  String get parentsImportJson => 'Import JSON';

  @override
  String get parentsClearAllRecords => 'Clear all records';

  @override
  String get parentsClearAllTitle => 'Clear all records?';

  @override
  String get parentsClearAllMessage =>
      'Stars, best scores and play time will all be erased and cannot be restored.';

  @override
  String get parentsClearConfirm => 'Clear';

  @override
  String get parentsPlayTimeZero => '0 min';

  @override
  String get parentsPlayTimeUnderMinute => 'Under 1 min';

  @override
  String parentsPlayTimeMinutes(int n) {
    return '$n min';
  }

  @override
  String parentsPlayTimeHours(int n) {
    return '$n h';
  }

  @override
  String parentsPlayTimeHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get parentsToday => 'Today';

  @override
  String get parentsLast7Days => 'Last 7 days';

  @override
  String get parentsAllTime => 'All time';

  @override
  String parentsPlayTimeTodayTotal(String today, String total) {
    return 'Today $today · All time $total';
  }

  @override
  String get parentsPlayTimeFootnote =>
      'Only counts foreground time inside game screens, stored on this device.';

  @override
  String get parentsAppVersion => 'Funme v1.0.0';

  @override
  String recordsTitle(String name) {
    return '$name Records';
  }

  @override
  String recordsImportDone(int games, int rounds) {
    String _temp0 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games games',
      one: '1 game',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds new rounds',
      one: '1 new round',
    );
    return 'Import complete: $_temp0, $_temp1.';
  }

  @override
  String recordsClearGameTitle(String name) {
    return 'Clear $name records?';
  }

  @override
  String get recordsClearGameMessage =>
      'This game leaderboard, round history and stars will be erased. Export a JSON backup first.';

  @override
  String get recordsClearConfirm => 'Clear';

  @override
  String get recordsSummaryPlays => 'Rounds';

  @override
  String get recordsSummaryReached => 'Reached';

  @override
  String get recordsSummaryWins => 'Wins';

  @override
  String get recordsSummaryBestStars => 'Best stars';

  @override
  String get recordsSummaryBest => 'Best';

  @override
  String recordsTabBest(int count) {
    return 'Best Top 10 ($count)';
  }

  @override
  String recordsTabHistory(int count) {
    return 'Round history ($count)';
  }

  @override
  String get recordsEmptyBestTitle => 'No best records yet';

  @override
  String recordsEmptyBestSubtitleScore(String name) {
    return 'Play a round of $name and climb the podium!';
  }

  @override
  String recordsEmptyBestSubtitleWin(String name) {
    return 'Win a round of $name to reach the podium!';
  }

  @override
  String get recordsPodiumTitle => 'Podium';

  @override
  String get recordsTop3Title => 'Top 3 details';

  @override
  String recordsRanksFromFourth(int end) {
    return 'Ranks 4 – $end';
  }

  @override
  String get recordsPodiumVacant => 'Open spot';

  @override
  String get recordsEmptyHistoryTitle => 'No rounds yet';

  @override
  String get recordsEmptyHistorySubtitle =>
      'Every finished round is saved on this device so you can look back anytime.';

  @override
  String get recordsHistoryTitle => 'Round results';

  @override
  String recordsHistoryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rounds',
      one: '1 round',
    );
    return '$_temp0';
  }

  @override
  String recordsTopRank(int rank) {
    return 'Top $rank';
  }

  @override
  String recordsMetaTime(String time) {
    return 'Time $time';
  }

  @override
  String get recordsExportTitle => 'Export JSON records';

  @override
  String recordsExportScopeSingle(String name) {
    return 'Only $name';
  }

  @override
  String get recordsExportScopeAll => 'All games';

  @override
  String recordsChipGames(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n games',
      one: '1 game',
    );
    return '$_temp0';
  }

  @override
  String recordsChipBest(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n best records',
      one: '1 best record',
    );
    return '$_temp0';
  }

  @override
  String recordsChipHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rounds',
      one: '1 round',
    );
    return '$_temp0';
  }

  @override
  String recordsExportSavedFile(String fileName) {
    return 'Saved $fileName';
  }

  @override
  String get recordsExportCancelled => 'Save cancelled';

  @override
  String get recordsExportFailed =>
      'Could not save the file. You can tap Copy JSON instead.';

  @override
  String get recordsExportCopied => 'JSON copied to clipboard';

  @override
  String get recordsExportSaving => 'Saving…';

  @override
  String get recordsExportSaveFile => 'Save file';

  @override
  String get recordsExportCopyJson => 'Copy JSON';

  @override
  String get recordsImportTitle => 'Import JSON records';

  @override
  String get recordsImportReading => 'Reading…';

  @override
  String get recordsImportPickFile => 'Choose file';

  @override
  String get recordsImportPaste => 'Paste clipboard';

  @override
  String recordsImportFileLoaded(String name) {
    return 'Loaded file: $name';
  }

  @override
  String get recordsImportFileLoadedNoName => 'JSON file loaded';

  @override
  String get recordsImportPickFailed =>
      'Could not open the file. You can paste from the clipboard instead.';

  @override
  String get recordsImportClipboardEmpty =>
      'There is no text on the clipboard.';

  @override
  String get recordsImportPasted => 'Pasted from clipboard';

  @override
  String get recordsImportHint =>
      'Choose a .json file, or paste the exported JSON here…';

  @override
  String recordsImportScopeSingle(String name) {
    return 'Only $name';
  }

  @override
  String recordsImportScopeAll(int n) {
    return 'Import all $n';
  }

  @override
  String get recordsImportModeTitle => 'Import mode';

  @override
  String get recordsImportModeMerge => 'Merge (recommended)';

  @override
  String get recordsImportModeReplace => 'Replace local records';

  @override
  String get recordsImportConfirm => 'Import';

  @override
  String recordsImportValidated(int games, int rounds, int bests) {
    String _temp0 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games games',
      one: '1 game',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rounds',
      one: '1 round',
    );
    String _temp2 = intl.Intl.pluralLogic(
      bests,
      locale: localeName,
      other: '$bests best records',
      one: '1 best record',
    );
    return 'Check passed · $_temp0, $_temp1, $_temp2';
  }

  @override
  String recordsImportIncluded(String names) {
    return 'Includes: $names';
  }

  @override
  String recordsImportMoreGames(String list, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total games',
      one: '1 game',
    );
    return '$list and $_temp0 in total';
  }

  @override
  String get recordsNameSeparator => ', ';

  @override
  String get recordsMetricScore => 'Score';

  @override
  String get recordsMetricHarvest => 'Haul';

  @override
  String get recordsMetricMarbles => 'Marbles won';

  @override
  String get recordsMetricTime => 'Time';

  @override
  String get recordsMetricMoves => 'Moves';

  @override
  String get recordsUnitPoints => 'pts';

  @override
  String get recordsUnitCoins => 'coins';

  @override
  String get recordsUnitMarbles => 'marbles';

  @override
  String get recordsUnitSeconds => 's';

  @override
  String get recordsUnitMoves => 'moves';

  @override
  String recordsPointsValue(int n) {
    return '$n pts';
  }

  @override
  String recordsCoinsValue(int n) {
    return '$n coins';
  }

  @override
  String recordsMarblesValue(int n) {
    return '$n marbles';
  }

  @override
  String recordsSecondsValue(int n) {
    return '$n s';
  }

  @override
  String recordsMovesValue(int n) {
    return '$n moves';
  }

  @override
  String get recordsOutcomeReached => 'Goal reached';

  @override
  String get recordsOutcomeSettled => 'Settled';

  @override
  String get recordsJsonEmpty => 'The JSON content is empty.';

  @override
  String get recordsJsonInvalid =>
      'This is not valid JSON. Check that you copied all of it.';

  @override
  String get recordsJsonNotObject =>
      'The top level of the JSON must be an object.';

  @override
  String get recordsJsonForeign => 'This is not a Funme record file.';

  @override
  String recordsJsonVersion(int version) {
    return 'Unsupported record file version (v$version).';
  }

  @override
  String get recordsJsonNoGames => 'The games record data is missing.';

  @override
  String get recordsJsonNoRecords =>
      'No valid game records were found in this file.';

  @override
  String get recordsJsonNoCurrentGame =>
      'This file does not contain records for the current game.';

  @override
  String get recordsFileSaved => 'JSON file saved';

  @override
  String get recordsFileExportUnsupported =>
      'System file export is not available on this platform. Use Copy JSON instead.';

  @override
  String get recordsFileExportFailed => 'Could not export the file.';

  @override
  String get recordsFileReadFailed => 'Could not read the JSON file.';

  @override
  String get recordsFileImportUnsupported =>
      'System file picking is not available on this platform. Use Paste JSON instead.';

  @override
  String get recordsFileImportFailed => 'Could not import the file.';

  @override
  String get recordsFileDownloadStarted => 'JSON file download started';

  @override
  String recordsFileBrowserExportFailed(String error) {
    return 'Browser export failed: $error';
  }

  @override
  String get recordsFileBrowserReadFailed =>
      'Could not read the file contents.';

  @override
  String get recordsFileBrowserReadError =>
      'Something went wrong while reading the file.';

  @override
  String recordsFileBrowserPickFailed(String error) {
    return 'Browser file picker failed: $error';
  }

  @override
  String get artGalleryTitle => 'Art gallery';

  @override
  String get artMascots => 'Mascots';

  @override
  String get artAnimals => 'Animals';

  @override
  String get artGameIcons => 'Game icons';

  @override
  String get animalElephant => 'Elephant';

  @override
  String get animalLion => 'Lion';

  @override
  String get animalTiger => 'Tiger';

  @override
  String get animalLeopard => 'Leopard';

  @override
  String get animalWolf => 'Wolf';

  @override
  String get animalDog => 'Dog';

  @override
  String get animalCat => 'Cat';

  @override
  String get animalMouse => 'Mouse';

  @override
  String get animalRabbit => 'Rabbit';

  @override
  String get animalPanda => 'Panda';

  @override
  String get animalFrog => 'Frog';

  @override
  String get animalPig => 'Pig';

  @override
  String get animalBear => 'Bear';

  @override
  String get animalChick => 'Chick';

  @override
  String get animalFox => 'Fox';

  @override
  String get animalCow => 'Cow';

  @override
  String get animalMonkey => 'Monkey';

  @override
  String get animalKoala => 'Koala';

  @override
  String get animalPenguin => 'Penguin';

  @override
  String get animalOwl => 'Owl';

  @override
  String get animalMole => 'Mole';
}
