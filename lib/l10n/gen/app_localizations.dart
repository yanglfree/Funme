import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// Application name.
  ///
  /// In en, this message translates to:
  /// **'Funme'**
  String get appTitle;

  /// Greeting shown on the home screen at night.
  ///
  /// In en, this message translates to:
  /// **'It\'s late. Time for bed!'**
  String get homeGreetingLateNight;

  /// Morning greeting on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Good morning! What shall we play?'**
  String get homeGreetingMorning;

  /// Midday greeting on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Lunchtime! Don\'t forget a nap.'**
  String get homeGreetingNoon;

  /// Afternoon greeting on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon! Ready for a challenge?'**
  String get homeGreetingAfternoon;

  /// Evening greeting on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Good evening! One more round?'**
  String get homeGreetingEvening;

  /// Category filter chip that shows every game.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get homeCategoryAll;

  /// Game category label.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get categoryBoard;

  /// Game category label.
  ///
  /// In en, this message translates to:
  /// **'Puzzle'**
  String get categoryPuzzle;

  /// Game category label.
  ///
  /// In en, this message translates to:
  /// **'Arcade'**
  String get categoryArcade;

  /// Primary button that starts a game.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get commonStart;

  /// Generic cancel button.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Dismiss button on the rules sheet.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get commonGotIt;

  /// Button that dismisses the exit confirmation.
  ///
  /// In en, this message translates to:
  /// **'Keep playing'**
  String get commonKeepPlaying;

  /// Button that confirms leaving a game.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get commonExit;

  /// Button that confirms restarting a game.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get commonRestart;

  /// Result screen button that returns home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get commonHome;

  /// Result screen button that starts another round.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get commonPlayAgain;

  /// Undo button in board games.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// Hint button in board games.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get commonHint;

  /// Placeholder while the computer thinks.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get commonThinking;

  /// Name of the computer opponent.
  ///
  /// In en, this message translates to:
  /// **'Computer'**
  String get commonComputer;

  /// Name of the human player.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get commonYou;

  /// Default name for a human player seat.
  ///
  /// In en, this message translates to:
  /// **'Player {n}'**
  String commonPlayer(int n);

  /// Outcome label for a tie.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get commonDraw;

  /// Result title for a tie.
  ///
  /// In en, this message translates to:
  /// **'It\'s a draw!'**
  String get commonDrawExclaim;

  /// Result title when the human wins.
  ///
  /// In en, this message translates to:
  /// **'You win!'**
  String get commonYouWin;

  /// Result title when the human loses.
  ///
  /// In en, this message translates to:
  /// **'So close!'**
  String get commonSoClose;

  /// Encouragement message after a loss.
  ///
  /// In en, this message translates to:
  /// **'Try again!'**
  String get commonTryAgain;

  /// Result title when a named side wins.
  ///
  /// In en, this message translates to:
  /// **'{name} wins!'**
  String commonWins(String name);

  /// Result title with the winning reason.
  ///
  /// In en, this message translates to:
  /// **'{name} wins · {reason}'**
  String commonWinsReason(String name, String reason);

  /// Compact status label for the winning side.
  ///
  /// In en, this message translates to:
  /// **'{name} wins'**
  String commonWinsSimple(String name);

  /// Seat badge while the computer thinks.
  ///
  /// In en, this message translates to:
  /// **'{role} is thinking…'**
  String commonThinkingRole(String role);

  /// Seat badge prompting the human to move.
  ///
  /// In en, this message translates to:
  /// **'{role} · Your turn'**
  String commonTurnRole(String role);

  /// Title of the rules sheet.
  ///
  /// In en, this message translates to:
  /// **'{title} · How to play'**
  String commonHowToPlay(String title);

  /// Stat chip label.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get commonScoreLabel;

  /// Stat chip label for the best score.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get commonBestLabel;

  /// Stat chip label for elapsed time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get commonTimeLabel;

  /// Stat chip label for difficulty.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get commonLevelLabel;

  /// Stat chip label for hint count.
  ///
  /// In en, this message translates to:
  /// **'Hints'**
  String get commonHintsLabel;

  /// Stat chip label for move count.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get commonMovesLabel;

  /// Stat chip label for star rating.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get commonStarsLabel;

  /// Stat chip label for points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get commonPointsLabel;

  /// Stat chip label for fruit eaten.
  ///
  /// In en, this message translates to:
  /// **'Fruit'**
  String get commonFruitLabel;

  /// Stat chip label for snake length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get commonLengthLabel;

  /// Stat chip label for the biggest tile.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get commonMaxLabel;

  /// Record outcome label.
  ///
  /// In en, this message translates to:
  /// **'Win'**
  String get commonResultWin;

  /// Record outcome label.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get commonResultDraw;

  /// Record outcome label.
  ///
  /// In en, this message translates to:
  /// **'Loss'**
  String get commonResultLose;

  /// Leaderboard podium label.
  ///
  /// In en, this message translates to:
  /// **'Champion'**
  String get commonChampion;

  /// Leaderboard podium label.
  ///
  /// In en, this message translates to:
  /// **'Runner-up'**
  String get commonRunnerUp;

  /// Leaderboard podium label.
  ///
  /// In en, this message translates to:
  /// **'Third place'**
  String get commonThirdPlace;

  /// Title of the quit confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Leave the game?'**
  String get exitGameTitle;

  /// Body of the quit confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry, your progress is saved automatically.\nCome back anytime to continue!'**
  String get exitGameMessage;

  /// Title of the restart confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Start over?'**
  String get restartGameTitle;

  /// Body of the restart confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'The current round will be reset.\nDo you want to start a new game?'**
  String get restartGameMessage;

  /// Title of the parent gate.
  ///
  /// In en, this message translates to:
  /// **'For grown-ups'**
  String get parentGateTitle;

  /// Default reason shown in the parent gate.
  ///
  /// In en, this message translates to:
  /// **'Enter Parent Center'**
  String get parentGateReasonDefault;

  /// Reason shown when unlocking extra play time.
  ///
  /// In en, this message translates to:
  /// **'Continue playing'**
  String get parentGateReasonContinue;

  /// Volume overlay label when sound is muted.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get volumeOff;

  /// Result badge for a new best score at rank 1.
  ///
  /// In en, this message translates to:
  /// **'New record · Champion!'**
  String get resultNewRecordChampion;

  /// Result badge for reaching rank 1.
  ///
  /// In en, this message translates to:
  /// **'Champion podium!'**
  String get resultChampion;

  /// Result badge for reaching rank 2.
  ///
  /// In en, this message translates to:
  /// **'Runner-up podium!'**
  String get resultRunnerUp;

  /// Result badge for reaching rank 3.
  ///
  /// In en, this message translates to:
  /// **'Third-place podium!'**
  String get resultThird;

  /// Result badge for any other new record.
  ///
  /// In en, this message translates to:
  /// **'New record!'**
  String get resultNewRecord;

  /// Setup sheet group title.
  ///
  /// In en, this message translates to:
  /// **'Match mode'**
  String get setupModeTitle;

  /// Setup choice.
  ///
  /// In en, this message translates to:
  /// **'Vs computer'**
  String get setupVsAi;

  /// Setup choice.
  ///
  /// In en, this message translates to:
  /// **'Two players'**
  String get setupDuo;

  /// Setup sheet group title.
  ///
  /// In en, this message translates to:
  /// **'Computer level'**
  String get setupLevelTitle;

  /// Setup sheet group title.
  ///
  /// In en, this message translates to:
  /// **'Who goes first'**
  String get setupFirstTitle;

  /// Setup choice.
  ///
  /// In en, this message translates to:
  /// **'Me first'**
  String get setupHumanFirst;

  /// Setup choice.
  ///
  /// In en, this message translates to:
  /// **'Computer first'**
  String get setupAiFirst;

  /// Computer difficulty.
  ///
  /// In en, this message translates to:
  /// **'Easy ★'**
  String get levelEasy;

  /// Computer difficulty.
  ///
  /// In en, this message translates to:
  /// **'Normal ★★'**
  String get levelNormal;

  /// Computer difficulty.
  ///
  /// In en, this message translates to:
  /// **'Hard ★★★'**
  String get levelHard;

  /// Match mode name.
  ///
  /// In en, this message translates to:
  /// **'Vs computer'**
  String get modeVsAi;

  /// Match mode name.
  ///
  /// In en, this message translates to:
  /// **'Two players'**
  String get modeDuo;

  /// Compact match mode label with AI difficulty.
  ///
  /// In en, this message translates to:
  /// **'Vs AI · {level}'**
  String modeVsAiWithLevel(String level);

  /// Setup sheet group title.
  ///
  /// In en, this message translates to:
  /// **'How many players?'**
  String get partySeatsTitle;

  /// Setup sheet group title.
  ///
  /// In en, this message translates to:
  /// **'Human players'**
  String get partyHumansTitle;

  /// Setup choice for the number of seats.
  ///
  /// In en, this message translates to:
  /// **'{n} players'**
  String partyPlayerCount(int n);

  /// Seat summary for a local multiplayer game.
  ///
  /// In en, this message translates to:
  /// **'{n} players · same screen'**
  String partySameScreen(int n);

  /// Setup choice for a single human.
  ///
  /// In en, this message translates to:
  /// **'Just me'**
  String get partyOnlyMe;

  /// Setup choice for several human players.
  ///
  /// In en, this message translates to:
  /// **'{n} kids'**
  String partyKidsCount(int n);

  /// Seat summary with AI difficulty.
  ///
  /// In en, this message translates to:
  /// **'{n} players · {level}'**
  String partySeatsWithLevel(int n, String level);

  /// Encouragement after losing a multiplayer game.
  ///
  /// In en, this message translates to:
  /// **'{name} got there first. Try again!'**
  String partyGotThereFirst(String name);

  /// Title of the play-time break screen.
  ///
  /// In en, this message translates to:
  /// **'Time for an eye break'**
  String get playTimeRestTitle;

  /// Body of the play-time break screen.
  ///
  /// In en, this message translates to:
  /// **'You\'ve played for {minutes} minutes.\nLook far away, drink some water and stretch!'**
  String playTimeRestMessage(int minutes);

  /// Button that opens the parent gate for more play time.
  ///
  /// In en, this message translates to:
  /// **'Grown-up unlock'**
  String get playTimeParentUnlock;

  /// Encouragement shown after a loss with the reason.
  ///
  /// In en, this message translates to:
  /// **'{reason} — try again!'**
  String commonTryAgainWithReason(String reason);

  /// Name of the Tictactoe game.
  ///
  /// In en, this message translates to:
  /// **'Tic-Tac-Toe'**
  String get gameTictactoeName;

  /// Short tagline for Tictactoe.
  ///
  /// In en, this message translates to:
  /// **'Three in a row wins'**
  String get gameTictactoeTagline;

  /// No description provided for @gameTictactoePlayers.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameTictactoePlayers;

  /// No description provided for @gameTictactoeAge.
  ///
  /// In en, this message translates to:
  /// **'4+'**
  String get gameTictactoeAge;

  /// No description provided for @gameTictactoeRule1.
  ///
  /// In en, this message translates to:
  /// **'Two players take turns marking X or O in a 3×3 grid.'**
  String get gameTictactoeRule1;

  /// No description provided for @gameTictactoeRule2.
  ///
  /// In en, this message translates to:
  /// **'The first to line up three marks (across, down or diagonally) wins!'**
  String get gameTictactoeRule2;

  /// No description provided for @gameTictactoeRule3.
  ///
  /// In en, this message translates to:
  /// **'If the grid fills up with no line, it\'s a draw.'**
  String get gameTictactoeRule3;

  /// No description provided for @gameTictactoeRule4.
  ///
  /// In en, this message translates to:
  /// **'Tip: take the center square first — it\'s easier to win.'**
  String get gameTictactoeRule4;

  /// Name of the Gomoku game.
  ///
  /// In en, this message translates to:
  /// **'Gomoku'**
  String get gameGomokuName;

  /// Short tagline for Gomoku.
  ///
  /// In en, this message translates to:
  /// **'Five in a row'**
  String get gameGomokuTagline;

  /// No description provided for @gameGomokuPlayers.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameGomokuPlayers;

  /// No description provided for @gameGomokuAge.
  ///
  /// In en, this message translates to:
  /// **'5+'**
  String get gameGomokuAge;

  /// No description provided for @gameGomokuRule1.
  ///
  /// In en, this message translates to:
  /// **'Black goes first. Players take turns placing stones on the intersections.'**
  String get gameGomokuRule1;

  /// No description provided for @gameGomokuRule2.
  ///
  /// In en, this message translates to:
  /// **'The first to line up five stones (across, down or diagonally) wins!'**
  String get gameGomokuRule2;

  /// No description provided for @gameGomokuRule3.
  ///
  /// In en, this message translates to:
  /// **'Press and hold the board to preview a spot; lift your finger to place a stone.'**
  String get gameGomokuRule3;

  /// No description provided for @gameGomokuRule4.
  ///
  /// In en, this message translates to:
  /// **'Build your own line while blocking the line your opponent is about to complete.'**
  String get gameGomokuRule4;

  /// No description provided for @gameGomokuRule5.
  ///
  /// In en, this message translates to:
  /// **'Little ones can start on the smaller 9×9 board.'**
  String get gameGomokuRule5;

  /// Name of the Weiqi game.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get gameWeiqiName;

  /// Short tagline for Weiqi.
  ///
  /// In en, this message translates to:
  /// **'Surround territory, capture stones'**
  String get gameWeiqiTagline;

  /// No description provided for @gameWeiqiPlayers.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameWeiqiPlayers;

  /// No description provided for @gameWeiqiAge.
  ///
  /// In en, this message translates to:
  /// **'6+'**
  String get gameWeiqiAge;

  /// No description provided for @gameWeiqiRule1.
  ///
  /// In en, this message translates to:
  /// **'Black goes first. Players take turns placing stones on intersections; stones never move.'**
  String get gameWeiqiRule1;

  /// No description provided for @gameWeiqiRule2.
  ///
  /// In en, this message translates to:
  /// **'Empty points connected up, down, left and right of a stone are its \"liberties\". Fill every liberty of an opponent\'s stones to capture them!'**
  String get gameWeiqiRule2;

  /// No description provided for @gameWeiqiRule3.
  ///
  /// In en, this message translates to:
  /// **'You cannot play where a stone would have no liberties (suicide), unless that move captures the opponent\'s stones.'**
  String get gameWeiqiRule3;

  /// No description provided for @gameWeiqiRule4.
  ///
  /// In en, this message translates to:
  /// **'Ko rule: right after your stone is captured, you cannot recapture at the same spot immediately — play elsewhere first.'**
  String get gameWeiqiRule4;

  /// No description provided for @gameWeiqiRule5.
  ///
  /// In en, this message translates to:
  /// **'When there is nowhere good to play, tap \"Pass\". Two passes in a row end the game; the side with more stones and surrounded empty points wins!'**
  String get gameWeiqiRule5;

  /// No description provided for @gameWeiqiRule6.
  ///
  /// In en, this message translates to:
  /// **'Turn on the \"liberties\" switch above the board to see how many liberties each group has left (red means only 1 left — watch out!).'**
  String get gameWeiqiRule6;

  /// No description provided for @gameWeiqiRule7.
  ///
  /// In en, this message translates to:
  /// **'Little ones can start on the smaller 9×9 board.'**
  String get gameWeiqiRule7;

  /// Name of the Xiangqi game.
  ///
  /// In en, this message translates to:
  /// **'Chinese Chess'**
  String get gameXiangqiName;

  /// Short tagline for Xiangqi.
  ///
  /// In en, this message translates to:
  /// **'Battle across the river'**
  String get gameXiangqiTagline;

  /// No description provided for @gameXiangqiPlayers.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameXiangqiPlayers;

  /// No description provided for @gameXiangqiAge.
  ///
  /// In en, this message translates to:
  /// **'6+'**
  String get gameXiangqiAge;

  /// No description provided for @gameXiangqiRule1.
  ///
  /// In en, this message translates to:
  /// **'Red moves first. Take turns moving one piece; trap the opponent\'s general with no legal move to win.'**
  String get gameXiangqiRule1;

  /// No description provided for @gameXiangqiRule2.
  ///
  /// In en, this message translates to:
  /// **'The chariot moves in straight lines any distance. The horse moves in an L shape, but a piece blocking its \"leg\" stops it.'**
  String get gameXiangqiRule2;

  /// No description provided for @gameXiangqiRule3.
  ///
  /// In en, this message translates to:
  /// **'The elephant moves two points diagonally. A piece in the middle of its path blocks it, and it can never cross the river.'**
  String get gameXiangqiRule3;

  /// No description provided for @gameXiangqiRule4.
  ///
  /// In en, this message translates to:
  /// **'The advisor moves one point diagonally inside the palace. The general moves one point straight inside the palace, and the two generals may not face each other.'**
  String get gameXiangqiRule4;

  /// No description provided for @gameXiangqiRule5.
  ///
  /// In en, this message translates to:
  /// **'The cannon moves like the chariot, but must jump over exactly one piece to capture.'**
  String get gameXiangqiRule5;

  /// No description provided for @gameXiangqiRule6.
  ///
  /// In en, this message translates to:
  /// **'Soldiers move forward only. After crossing the river they can also move sideways, but never backward.'**
  String get gameXiangqiRule6;

  /// No description provided for @gameXiangqiRule7.
  ///
  /// In en, this message translates to:
  /// **'Tap one of your pieces to see green dots for legal moves and red rings for captures.'**
  String get gameXiangqiRule7;

  /// Name of the Jungle game.
  ///
  /// In en, this message translates to:
  /// **'Jungle Chess'**
  String get gameJungleName;

  /// Short tagline for Jungle.
  ///
  /// In en, this message translates to:
  /// **'Who\'s stronger: elephant or mouse?'**
  String get gameJungleTagline;

  /// No description provided for @gameJunglePlayers.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameJunglePlayers;

  /// No description provided for @gameJungleAge.
  ///
  /// In en, this message translates to:
  /// **'5+'**
  String get gameJungleAge;

  /// No description provided for @gameJungleRule1.
  ///
  /// In en, this message translates to:
  /// **'Every animal has a rank: elephant 8 > lion 7 > tiger 6 > leopard 5 > wolf 4 > dog 3 > cat 2 > mouse 1.'**
  String get gameJungleRule1;

  /// No description provided for @gameJungleRule2.
  ///
  /// In en, this message translates to:
  /// **'Move one square up, down, left or right. A stronger animal can capture an equal or weaker one.'**
  String get gameJungleRule2;

  /// No description provided for @gameJungleRule3.
  ///
  /// In en, this message translates to:
  /// **'The tiny mouse can sneak into the elephant\'s trunk and eat it, but the elephant can never eat the mouse!'**
  String get gameJungleRule3;

  /// No description provided for @gameJungleRule4.
  ///
  /// In en, this message translates to:
  /// **'Only the mouse can swim. The lion and tiger can jump across the river, unless a mouse is in the way.'**
  String get gameJungleRule4;

  /// No description provided for @gameJungleRule5.
  ///
  /// In en, this message translates to:
  /// **'Any animal that falls into the trap by the enemy\'s den can be eaten by anyone.'**
  String get gameJungleRule5;

  /// No description provided for @gameJungleRule6.
  ///
  /// In en, this message translates to:
  /// **'Charge into the enemy\'s den to win!'**
  String get gameJungleRule6;

  /// Name of the Junqi game.
  ///
  /// In en, this message translates to:
  /// **'Army Chess'**
  String get gameJunqiName;

  /// Short tagline for Junqi.
  ///
  /// In en, this message translates to:
  /// **'Flip pieces, capture the flag'**
  String get gameJunqiTagline;

  /// No description provided for @gameJunqiPlayers.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameJunqiPlayers;

  /// No description provided for @gameJunqiAge.
  ///
  /// In en, this message translates to:
  /// **'7+'**
  String get gameJunqiAge;

  /// No description provided for @gameJunqiRule1.
  ///
  /// In en, this message translates to:
  /// **'All pieces start face down. The color of the first piece you flip becomes your side.'**
  String get gameJunqiRule1;

  /// No description provided for @gameJunqiRule2.
  ///
  /// In en, this message translates to:
  /// **'On your turn, flip one piece or move one of your own pieces.'**
  String get gameJunqiRule2;

  /// No description provided for @gameJunqiRule3.
  ///
  /// In en, this message translates to:
  /// **'Higher rank beats lower: marshal > general > major general > brigadier > colonel > major > captain > lieutenant > engineer. Equal ranks both disappear.'**
  String get gameJunqiRule3;

  /// No description provided for @gameJunqiRule4.
  ///
  /// In en, this message translates to:
  /// **'Bombs destroy anything they touch. Mines and the flag cannot move: mines blow up whoever touches them, and only engineers can clear them.'**
  String get gameJunqiRule4;

  /// No description provided for @gameJunqiRule5.
  ///
  /// In en, this message translates to:
  /// **'Black-and-white striped roads are railways: pieces can travel far along them, and engineers can even turn corners.'**
  String get gameJunqiRule5;

  /// No description provided for @gameJunqiRule6.
  ///
  /// In en, this message translates to:
  /// **'Circles are camps — pieces inside cannot be captured. Carry off the enemy flag to win!'**
  String get gameJunqiRule6;

  /// Name of the Checkers game.
  ///
  /// In en, this message translates to:
  /// **'Chinese Checkers'**
  String get gameCheckersName;

  /// Short tagline for Checkers.
  ///
  /// In en, this message translates to:
  /// **'Hop your marbles home'**
  String get gameCheckersTagline;

  /// No description provided for @gameCheckersPlayers.
  ///
  /// In en, this message translates to:
  /// **'2–6 players'**
  String get gameCheckersPlayers;

  /// No description provided for @gameCheckersAge.
  ///
  /// In en, this message translates to:
  /// **'5+'**
  String get gameCheckersAge;

  /// No description provided for @gameCheckersRule1.
  ///
  /// In en, this message translates to:
  /// **'Each player has 10 marbles. Move them all into the triangle directly opposite.'**
  String get gameCheckersRule1;

  /// No description provided for @gameCheckersRule2.
  ///
  /// In en, this message translates to:
  /// **'A marble can step into an empty hole right next to it, one step at a time.'**
  String get gameCheckersRule2;

  /// No description provided for @gameCheckersRule3.
  ///
  /// In en, this message translates to:
  /// **'If any marble is next to yours and there is an empty hole right behind it, you can jump over!'**
  String get gameCheckersRule3;

  /// No description provided for @gameCheckersRule4.
  ///
  /// In en, this message translates to:
  /// **'After a jump you can keep jumping — several jumps in one turn.'**
  String get gameCheckersRule4;

  /// No description provided for @gameCheckersRule5.
  ///
  /// In en, this message translates to:
  /// **'The first to fill the opposite camp wins!'**
  String get gameCheckersRule5;

  /// No description provided for @gameCheckersRule6.
  ///
  /// In en, this message translates to:
  /// **'Made a mistake? Tap Undo to go back one step.'**
  String get gameCheckersRule6;

  /// Name of the Ludo game.
  ///
  /// In en, this message translates to:
  /// **'Ludo'**
  String get gameLudoName;

  /// Short tagline for Ludo.
  ///
  /// In en, this message translates to:
  /// **'Roll the dice and take off'**
  String get gameLudoTagline;

  /// No description provided for @gameLudoPlayers.
  ///
  /// In en, this message translates to:
  /// **'2–4 players'**
  String get gameLudoPlayers;

  /// No description provided for @gameLudoAge.
  ///
  /// In en, this message translates to:
  /// **'4+'**
  String get gameLudoAge;

  /// No description provided for @gameLudoRule1.
  ///
  /// In en, this message translates to:
  /// **'Tap the die to roll. A 1, 3 or 6 moves a plane to the runway; a 5 sends it straight onto the track. After takeoff, wait for your next roll to move. Three 6s in a row is a penalty — the furthest plane goes back to the hangar.'**
  String get gameLudoRule1;

  /// No description provided for @gameLudoRule2.
  ///
  /// In en, this message translates to:
  /// **'Rolling a 6 (including on takeoff) gives you another roll, but three 6s in a row doesn\'t count!'**
  String get gameLudoRule2;

  /// No description provided for @gameLudoRule3.
  ///
  /// In en, this message translates to:
  /// **'Planes fly forward one square per point. Landing on a square of your own color jumps you 4 more squares.'**
  String get gameLudoRule3;

  /// No description provided for @gameLudoRule4.
  ///
  /// In en, this message translates to:
  /// **'Landing on a square with a little plane lets you fly along the dotted line!'**
  String get gameLudoRule4;

  /// No description provided for @gameLudoRule5.
  ///
  /// In en, this message translates to:
  /// **'Landing on another player\'s plane sends it back to the airport.'**
  String get gameLudoRule5;

  /// No description provided for @gameLudoRule6.
  ///
  /// In en, this message translates to:
  /// **'Fly into the runway of your own color; you need the exact number to reach the center, or you bounce back.'**
  String get gameLudoRule6;

  /// No description provided for @gameLudoRule7.
  ///
  /// In en, this message translates to:
  /// **'Get all your planes home to win!'**
  String get gameLudoRule7;

  /// Name of the Snake game.
  ///
  /// In en, this message translates to:
  /// **'Snake'**
  String get gameSnakeName;

  /// Short tagline for Snake.
  ///
  /// In en, this message translates to:
  /// **'Eat fruit, grow longer'**
  String get gameSnakeTagline;

  /// No description provided for @gameSnakePlayers.
  ///
  /// In en, this message translates to:
  /// **'1 player'**
  String get gameSnakePlayers;

  /// No description provided for @gameSnakeAge.
  ///
  /// In en, this message translates to:
  /// **'5+'**
  String get gameSnakeAge;

  /// No description provided for @gameSnakeRule1.
  ///
  /// In en, this message translates to:
  /// **'Slide your finger on the board, or press the arrow keys, to tell the snake where to go.'**
  String get gameSnakeRule1;

  /// No description provided for @gameSnakeRule2.
  ///
  /// In en, this message translates to:
  /// **'Eating fruit makes the snake longer and gives you 10 points.'**
  String get gameSnakeRule2;

  /// No description provided for @gameSnakeRule3.
  ///
  /// In en, this message translates to:
  /// **'Every 5 fruits, a golden star appears — grab it for 50 points!'**
  String get gameSnakeRule3;

  /// No description provided for @gameSnakeRule4.
  ///
  /// In en, this message translates to:
  /// **'Don\'t hit the walls (unless you chose \"wrap around\") or your own body.'**
  String get gameSnakeRule4;

  /// No description provided for @gameSnakeRule5.
  ///
  /// In en, this message translates to:
  /// **'The longer the snake, the faster it goes. Keep going for a high score!'**
  String get gameSnakeRule5;

  /// Name of the Reversi game.
  ///
  /// In en, this message translates to:
  /// **'Reversi'**
  String get gameReversiName;

  /// Short tagline for Reversi.
  ///
  /// In en, this message translates to:
  /// **'Trap and flip'**
  String get gameReversiTagline;

  /// No description provided for @gameReversiPlayers.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameReversiPlayers;

  /// No description provided for @gameReversiAge.
  ///
  /// In en, this message translates to:
  /// **'6+'**
  String get gameReversiAge;

  /// No description provided for @gameReversiRule1.
  ///
  /// In en, this message translates to:
  /// **'Black goes first. Each move must trap one or more opponent stones between two of yours.'**
  String get gameReversiRule1;

  /// No description provided for @gameReversiRule2.
  ///
  /// In en, this message translates to:
  /// **'Trapped stones flip over and become your color!'**
  String get gameReversiRule2;

  /// No description provided for @gameReversiRule3.
  ///
  /// In en, this message translates to:
  /// **'You can trap across, down or diagonally — one move can flip many stones.'**
  String get gameReversiRule3;

  /// No description provided for @gameReversiRule4.
  ///
  /// In en, this message translates to:
  /// **'The little white dots show where you can play. If you have no move, your turn is skipped.'**
  String get gameReversiRule4;

  /// No description provided for @gameReversiRule5.
  ///
  /// In en, this message translates to:
  /// **'When the board is full or nobody can move, the player with more stones wins. The four corners are the most valuable!'**
  String get gameReversiRule5;

  /// Name of the Connect4 game.
  ///
  /// In en, this message translates to:
  /// **'Connect Four'**
  String get gameConnect4Name;

  /// Short tagline for Connect4.
  ///
  /// In en, this message translates to:
  /// **'Drop in four'**
  String get gameConnect4Tagline;

  /// No description provided for @gameConnect4Players.
  ///
  /// In en, this message translates to:
  /// **'1–2 players'**
  String get gameConnect4Players;

  /// No description provided for @gameConnect4Age.
  ///
  /// In en, this message translates to:
  /// **'4+'**
  String get gameConnect4Age;

  /// No description provided for @gameConnect4Rule1.
  ///
  /// In en, this message translates to:
  /// **'Players take turns dropping a piece into a column; it falls to the lowest empty slot.'**
  String get gameConnect4Rule1;

  /// No description provided for @gameConnect4Rule2.
  ///
  /// In en, this message translates to:
  /// **'The first to line up four of their pieces (across, down or diagonally) wins!'**
  String get gameConnect4Rule2;

  /// No description provided for @gameConnect4Rule3.
  ///
  /// In en, this message translates to:
  /// **'Press and hold to preview where your piece will land; release to drop it.'**
  String get gameConnect4Rule3;

  /// No description provided for @gameConnect4Rule4.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget to block your opponent\'s line!'**
  String get gameConnect4Rule4;

  /// Name of the Merge2048 game.
  ///
  /// In en, this message translates to:
  /// **'2048'**
  String get gameMerge2048Name;

  /// Short tagline for Merge2048.
  ///
  /// In en, this message translates to:
  /// **'Slide, merge, reach 2048'**
  String get gameMerge2048Tagline;

  /// No description provided for @gameMerge2048Players.
  ///
  /// In en, this message translates to:
  /// **'1 player'**
  String get gameMerge2048Players;

  /// No description provided for @gameMerge2048Age.
  ///
  /// In en, this message translates to:
  /// **'6+'**
  String get gameMerge2048Age;

  /// No description provided for @gameMerge2048Rule1.
  ///
  /// In en, this message translates to:
  /// **'Slide up, down, left or right and all the number tiles slide that way.'**
  String get gameMerge2048Rule1;

  /// No description provided for @gameMerge2048Rule2.
  ///
  /// In en, this message translates to:
  /// **'Two tiles with the same number merge into a bigger one (2+2=4, 4+4=8…).'**
  String get gameMerge2048Rule2;

  /// No description provided for @gameMerge2048Rule3.
  ///
  /// In en, this message translates to:
  /// **'After every slide, a new 2 or 4 appears in an empty spot.'**
  String get gameMerge2048Rule3;

  /// No description provided for @gameMerge2048Rule4.
  ///
  /// In en, this message translates to:
  /// **'Merge a 2048 tile to win! Keep going for an even higher score.'**
  String get gameMerge2048Rule4;

  /// No description provided for @gameMerge2048Rule5.
  ///
  /// In en, this message translates to:
  /// **'The game ends when the board is full and no tiles can merge.'**
  String get gameMerge2048Rule5;

  /// No description provided for @gameMerge2048Rule6.
  ///
  /// In en, this message translates to:
  /// **'Slid the wrong way? Tap the undo button in the top-right corner to go back one step.'**
  String get gameMerge2048Rule6;

  /// Name of the Sudoku game.
  ///
  /// In en, this message translates to:
  /// **'Sudoku'**
  String get gameSudokuName;

  /// Short tagline for Sudoku.
  ///
  /// In en, this message translates to:
  /// **'1 to 9, no repeats'**
  String get gameSudokuTagline;

  /// No description provided for @gameSudokuPlayers.
  ///
  /// In en, this message translates to:
  /// **'1 player'**
  String get gameSudokuPlayers;

  /// No description provided for @gameSudokuAge.
  ///
  /// In en, this message translates to:
  /// **'7+'**
  String get gameSudokuAge;

  /// No description provided for @gameSudokuRule1.
  ///
  /// In en, this message translates to:
  /// **'Fill the empty cells with 1 to 9 so that every row, every column and every 3×3 box has no repeats.'**
  String get gameSudokuRule1;

  /// No description provided for @gameSudokuRule2.
  ///
  /// In en, this message translates to:
  /// **'Tap an empty cell, then tap a number below to fill it; tap the same number again to erase.'**
  String get gameSudokuRule2;

  /// No description provided for @gameSudokuRule3.
  ///
  /// In en, this message translates to:
  /// **'Repeating a number turns it red to remind you to check.'**
  String get gameSudokuRule3;

  /// No description provided for @gameSudokuRule4.
  ///
  /// In en, this message translates to:
  /// **'Tap the pencil button to switch to notes and write small candidate numbers in a cell.'**
  String get gameSudokuRule4;

  /// No description provided for @gameSudokuRule5.
  ///
  /// In en, this message translates to:
  /// **'Stuck? Tap the light bulb for a hint, but you\'ll lose a star.'**
  String get gameSudokuRule5;

  /// No description provided for @gameSudokuRule6.
  ///
  /// In en, this message translates to:
  /// **'Mistakes are fine — tap undo to go back a step at any time.'**
  String get gameSudokuRule6;

  /// Name of the Pusher game.
  ///
  /// In en, this message translates to:
  /// **'Coin Pusher'**
  String get gamePusherName;

  /// Short tagline for Pusher.
  ///
  /// In en, this message translates to:
  /// **'Push coins, win big'**
  String get gamePusherTagline;

  /// No description provided for @gamePusherPlayers.
  ///
  /// In en, this message translates to:
  /// **'1 player'**
  String get gamePusherPlayers;

  /// No description provided for @gamePusherAge.
  ///
  /// In en, this message translates to:
  /// **'4+'**
  String get gamePusherAge;

  /// No description provided for @gamePusherRule1.
  ///
  /// In en, this message translates to:
  /// **'Drag your finger on the board to aim, then release (or tap \"Drop\") to drop a coin.'**
  String get gamePusherRule1;

  /// No description provided for @gamePusherRule2.
  ///
  /// In en, this message translates to:
  /// **'Watch the pusher move back and forth, and drop coins behind the pile. Coins on top fall to the lower level when they lose support.'**
  String get gamePusherRule2;

  /// No description provided for @gamePusherRule3.
  ///
  /// In en, this message translates to:
  /// **'Coins pushed over the edge into the tray are yours! You can drop your winnings again.'**
  String get gamePusherRule3;

  /// No description provided for @gamePusherRule4.
  ///
  /// In en, this message translates to:
  /// **'Gold coins are worth 3 coins, pink gems are worth 5 — push them down!'**
  String get gamePusherRule4;

  /// No description provided for @gamePusherRule5.
  ///
  /// In en, this message translates to:
  /// **'Coins that fall into the side slots are lost; only the front tray counts.'**
  String get gamePusherRule5;

  /// No description provided for @gamePusherRule6.
  ///
  /// In en, this message translates to:
  /// **'Arcade mode has no time limit — cash out whenever you like. Challenge mode gives you 90 seconds.'**
  String get gamePusherRule6;

  /// No description provided for @gamePusherRule7.
  ///
  /// In en, this message translates to:
  /// **'When you run out of coins or stop dropping, the pusher returns and waits for coins to settle before counting your winnings.'**
  String get gamePusherRule7;

  /// Name of the Danzhu game.
  ///
  /// In en, this message translates to:
  /// **'Pinball'**
  String get gameDanzhuName;

  /// Short tagline for Danzhu.
  ///
  /// In en, this message translates to:
  /// **'Pull, launch, win prizes'**
  String get gameDanzhuTagline;

  /// No description provided for @gameDanzhuPlayers.
  ///
  /// In en, this message translates to:
  /// **'1 player'**
  String get gameDanzhuPlayers;

  /// No description provided for @gameDanzhuAge.
  ///
  /// In en, this message translates to:
  /// **'5+'**
  String get gameDanzhuAge;

  /// No description provided for @gameDanzhuRule1.
  ///
  /// In en, this message translates to:
  /// **'Tap +1, +5 or +10 to load at least 5 marbles. Tap \"Return\" before starting to take them back.'**
  String get gameDanzhuRule1;

  /// No description provided for @gameDanzhuRule2.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Start\" to draw this round\'s lucky multiplier — all matching prize holes light up.'**
  String get gameDanzhuRule2;

  /// No description provided for @gameDanzhuRule3.
  ///
  /// In en, this message translates to:
  /// **'Drag down (or tap) the plunger on the right to build power, then release to fire the steel ball into the pins!'**
  String get gameDanzhuRule3;

  /// No description provided for @gameDanzhuRule4.
  ///
  /// In en, this message translates to:
  /// **'If the ball lands in a lit prize hole, you win marbles equal to \"marbles in × multiplier\", and a lucky point card may drop out.'**
  String get gameDanzhuRule4;

  /// No description provided for @gameDanzhuRule5.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Cash out\" below at any time to see your winnings and star rating; progress is saved automatically if you leave.'**
  String get gameDanzhuRule5;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
