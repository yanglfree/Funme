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
    return '$n players';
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
    return 'You\'ve played for $minutes minutes.\nLook far away, drink some water and stretch!';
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
      'Slide your finger on the board, or press the arrow keys, to tell the snake where to go.';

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
}
