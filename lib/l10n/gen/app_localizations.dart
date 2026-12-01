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
  /// **'{n, plural, =1{1 player} other{{n} players}}'**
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
  /// **'You have played for {minutes, plural, =1{1 minute} other{{minutes} minutes}}.\nLook far away, drink some water and stretch!'**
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
  /// **'The snake waits for you at the start. Slide your finger on the board, or press the arrow keys, to set off.'**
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

  /// Side name for the X player in Tic-Tac-Toe.
  ///
  /// In en, this message translates to:
  /// **'Team Cross'**
  String get gameTictactoeTeamCross;

  /// Side name for the O player in Tic-Tac-Toe.
  ///
  /// In en, this message translates to:
  /// **'Team Circle'**
  String get gameTictactoeTeamCircle;

  /// Winning reason in Tic-Tac-Toe.
  ///
  /// In en, this message translates to:
  /// **'Three in a row'**
  String get gameTictactoeLineReason;

  /// Draw reason in Tic-Tac-Toe.
  ///
  /// In en, this message translates to:
  /// **'The board is full'**
  String get gameTictactoeBoardFullReason;

  /// Name of the black side in Gomoku.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get gameGomokuBlack;

  /// Name of the white side in Gomoku.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get gameGomokuWhite;

  /// Winning reason in Gomoku.
  ///
  /// In en, this message translates to:
  /// **'Five in a row'**
  String get gameGomokuFiveInRowReason;

  /// Draw reason in Gomoku.
  ///
  /// In en, this message translates to:
  /// **'The board is full'**
  String get gameGomokuBoardFullReason;

  /// Setup group title for the board size in Gomoku.
  ///
  /// In en, this message translates to:
  /// **'Board size'**
  String get gameGomokuBoardSize;

  /// Smallest Gomoku board size choice.
  ///
  /// In en, this message translates to:
  /// **'Small 9×9'**
  String get gameGomokuSizeSmall;

  /// Medium Gomoku board size choice.
  ///
  /// In en, this message translates to:
  /// **'Medium 13×13'**
  String get gameGomokuSizeMedium;

  /// Largest Gomoku board size choice.
  ///
  /// In en, this message translates to:
  /// **'Large 15×15'**
  String get gameGomokuSizeLarge;

  /// Name of the black side in Go.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get gameWeiqiBlack;

  /// Name of the white side in Go.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get gameWeiqiWhite;

  /// Final score line of a Go game; the totals are already formatted numbers.
  ///
  /// In en, this message translates to:
  /// **'Black {black} points · White {white} points'**
  String gameWeiqiScore(String black, String white);

  /// Setup group title for the board size in Go.
  ///
  /// In en, this message translates to:
  /// **'Board size'**
  String get gameWeiqiBoardSize;

  /// Smallest Go board size choice.
  ///
  /// In en, this message translates to:
  /// **'Small 9×9'**
  String get gameWeiqiSizeSmall;

  /// Medium Go board size choice.
  ///
  /// In en, this message translates to:
  /// **'Medium 13×13'**
  String get gameWeiqiSizeMedium;

  /// Full size Go board choice.
  ///
  /// In en, this message translates to:
  /// **'Standard 19×19'**
  String get gameWeiqiSizeStandard;

  /// Setup group title and toggle label for the liberty counters in Go.
  ///
  /// In en, this message translates to:
  /// **'Show liberties'**
  String get gameWeiqiLibertiesTitle;

  /// Setup choice that hides the liberty counters in Go.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get gameWeiqiLibertiesOff;

  /// Setup choice that shows the liberty counters in Go.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get gameWeiqiLibertiesOn;

  /// Short label of the liberty counter toggle above the Go board.
  ///
  /// In en, this message translates to:
  /// **'Liberties'**
  String get gameWeiqiLibertiesShort;

  /// Tiny switch caption when the liberty display is on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get gameWeiqiSwitchOn;

  /// Tiny switch caption when the liberty display is off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get gameWeiqiSwitchOff;

  /// Button that passes the turn in Go.
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get gameWeiqiPass;

  /// Banner shown when the best hint in Go is to pass.
  ///
  /// In en, this message translates to:
  /// **'Hint: pass this turn'**
  String get gameWeiqiHintPass;

  /// Banner shown when two passes in a row end the Go game.
  ///
  /// In en, this message translates to:
  /// **'Both sides passed. Counting time!'**
  String get gameWeiqiBothPass;

  /// Banner shown when the black side passes in Go.
  ///
  /// In en, this message translates to:
  /// **'Black passes'**
  String get gameWeiqiPassBlack;

  /// Banner shown when the white side passes in Go.
  ///
  /// In en, this message translates to:
  /// **'White passes'**
  String get gameWeiqiPassWhite;

  /// Banner shown after capturing several stones in Go.
  ///
  /// In en, this message translates to:
  /// **'Captured {n} stones!'**
  String gameWeiqiCaptureFlash(int n);

  /// Capture counter next to each side in the Go status bar.
  ///
  /// In en, this message translates to:
  /// **'Captured {n}'**
  String gameWeiqiCapturesLabel(int n);

  /// Komi value shown in the Go status bar.
  ///
  /// In en, this message translates to:
  /// **'White bonus {komi}'**
  String gameWeiqiKomi(String komi);

  /// Banner shown when the player tries an illegal ko recapture in Go.
  ///
  /// In en, this message translates to:
  /// **'Ko! You cannot recapture right away.'**
  String get gameWeiqiKoWarning;

  /// Banner shown when the player tries a suicide move in Go.
  ///
  /// In en, this message translates to:
  /// **'No liberties there. Try another spot!'**
  String get gameWeiqiSuicideWarning;

  /// Name of the red side in Chinese Chess.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get gameXiangqiRed;

  /// Name of the black side in Chinese Chess.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get gameXiangqiBlack;

  /// Winning reason in Chinese Chess.
  ///
  /// In en, this message translates to:
  /// **'checkmate'**
  String get gameXiangqiCheckmateReason;

  /// Winning reason in Chinese Chess when the loser is stuck.
  ///
  /// In en, this message translates to:
  /// **'no legal moves left'**
  String get gameXiangqiStalemateReason;

  /// Draw reason in Chinese Chess.
  ///
  /// In en, this message translates to:
  /// **'the same position appeared three times'**
  String get gameXiangqiRepetitionReason;

  /// Draw reason in Chinese Chess when no piece was captured for a long time.
  ///
  /// In en, this message translates to:
  /// **'no capture in 60 moves'**
  String get gameXiangqiQuietReason;

  /// Banner shown when a move puts the rival general in check.
  ///
  /// In en, this message translates to:
  /// **'Check!'**
  String get gameXiangqiCheck;

  /// Black side name with its stone count in Reversi.
  ///
  /// In en, this message translates to:
  /// **'Black {n}'**
  String gameReversiBlackScore(int n);

  /// White side name with its stone count in Reversi.
  ///
  /// In en, this message translates to:
  /// **'White {n}'**
  String gameReversiWhiteScore(int n);

  /// Final score line of a Reversi game, winner count first.
  ///
  /// In en, this message translates to:
  /// **'{black} to {white}'**
  String gameReversiScore(String black, String white);

  /// Banner shown when the white side has to skip a turn in Reversi.
  ///
  /// In en, this message translates to:
  /// **'White has no move. Skipped!'**
  String get gameReversiSkipWhite;

  /// Banner shown when the black side has to skip a turn in Reversi.
  ///
  /// In en, this message translates to:
  /// **'Black has no move. Skipped!'**
  String get gameReversiSkipBlack;

  /// Name of the red side in Connect Four.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get gameConnect4Red;

  /// Name of the yellow side in Connect Four.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get gameConnect4Yellow;

  /// Winning reason in Connect Four.
  ///
  /// In en, this message translates to:
  /// **'Four in a row'**
  String get gameConnect4LineReason;

  /// Draw reason in Connect Four.
  ///
  /// In en, this message translates to:
  /// **'The board is full'**
  String get gameConnect4BoardFullReason;

  /// Side name of the red team in Jungle Chess.
  ///
  /// In en, this message translates to:
  /// **'Red team'**
  String get gameJungleSideRed;

  /// Side name of the blue team in Jungle Chess.
  ///
  /// In en, this message translates to:
  /// **'Blue team'**
  String get gameJungleSideBlue;

  /// Result reason in Jungle Chess when a den is captured.
  ///
  /// In en, this message translates to:
  /// **'Charged into the enemy den'**
  String get gameJungleWinDen;

  /// Result reason in Jungle Chess when the opponent is stuck.
  ///
  /// In en, this message translates to:
  /// **'The opponent has no moves left'**
  String get gameJungleWinNoMoves;

  /// Result reason in Jungle Chess when the round ends in a draw.
  ///
  /// In en, this message translates to:
  /// **'Fifty rounds with no captures'**
  String get gameJungleDrawQuiet;

  /// Flash banner in Jungle Chess when the mouse captures the elephant.
  ///
  /// In en, this message translates to:
  /// **'Mouse eats elephant!'**
  String get gameJungleMouseEatsElephant;

  /// Flash banner in Jungle Chess when the lion jumps across the river.
  ///
  /// In en, this message translates to:
  /// **'Lion jumps the river!'**
  String get gameJungleLionJumpsRiver;

  /// Flash banner in Jungle Chess when the tiger jumps across the river.
  ///
  /// In en, this message translates to:
  /// **'Tiger jumps the river!'**
  String get gameJungleTigerJumpsRiver;

  /// Side name of the red side in Army Chess.
  ///
  /// In en, this message translates to:
  /// **'Red side'**
  String get gameJunqiSideRed;

  /// Side name of the blue side in Army Chess.
  ///
  /// In en, this message translates to:
  /// **'Blue side'**
  String get gameJunqiSideBlue;

  /// Side name before the first piece is flipped in Army Chess.
  ///
  /// In en, this message translates to:
  /// **'First to move'**
  String get gameJunqiFirstMover;

  /// Side name of the second player before colors are known in Army Chess.
  ///
  /// In en, this message translates to:
  /// **'Second to move'**
  String get gameJunqiSecondMover;

  /// Result reason in Army Chess when a flag is captured.
  ///
  /// In en, this message translates to:
  /// **'Carried off the enemy flag'**
  String get gameJunqiWinFlag;

  /// Result reason in Army Chess when the opponent is stuck.
  ///
  /// In en, this message translates to:
  /// **'The opponent has no moves left'**
  String get gameJunqiWinNoMoves;

  /// Result reason in Army Chess when the round ends in a draw.
  ///
  /// In en, this message translates to:
  /// **'Forty rounds with no captures'**
  String get gameJunqiDrawQuiet;

  /// Flash banner in Army Chess when equal ranks both disappear.
  ///
  /// In en, this message translates to:
  /// **'Both pieces are gone!'**
  String get gameJunqiFlashTrade;

  /// Flash banner in Army Chess when a bomb explodes.
  ///
  /// In en, this message translates to:
  /// **'Boom!'**
  String get gameJunqiFlashBomb;

  /// Flash banner in Army Chess when a piece steps on a mine.
  ///
  /// In en, this message translates to:
  /// **'Stepped on a mine!'**
  String get gameJunqiFlashMine;

  /// Flash banner in Army Chess when an engineer clears a mine.
  ///
  /// In en, this message translates to:
  /// **'Engineer clears the mine!'**
  String get gameJunqiFlashDig;

  /// Flash banner in Army Chess when a flag is captured.
  ///
  /// In en, this message translates to:
  /// **'Flag captured!'**
  String get gameJunqiFlashFlag;

  /// Seat name of the red camp in Chinese Checkers.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get gameCheckersCampRed;

  /// Seat name of the yellow camp in Chinese Checkers.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get gameCheckersCampYellow;

  /// Seat name of the green camp in Chinese Checkers.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get gameCheckersCampGreen;

  /// Seat name of the blue camp in Chinese Checkers.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get gameCheckersCampBlue;

  /// Seat name of the purple camp in Chinese Checkers.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get gameCheckersCampPurple;

  /// Seat name of the orange camp in Chinese Checkers.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get gameCheckersCampOrange;

  /// Result reason in Chinese Checkers when a seat fills its camp.
  ///
  /// In en, this message translates to:
  /// **'Every marble hopped into the opposite camp'**
  String get gameCheckersWinAllHome;

  /// Result reason in Chinese Checkers when time runs out.
  ///
  /// In en, this message translates to:
  /// **'Travelled the furthest'**
  String get gameCheckersWinFarthest;

  /// Seat name of the red airport in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get gameLudoColorRed;

  /// Seat name of the yellow airport in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get gameLudoColorYellow;

  /// Seat name of the blue airport in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get gameLudoColorBlue;

  /// Seat name of the green airport in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get gameLudoColorGreen;

  /// Flash banner when a saved Ludo round is restored.
  ///
  /// In en, this message translates to:
  /// **'Picked up your last game'**
  String get gameLudoProgressRestored;

  /// Result reason in Ludo when every plane is home.
  ///
  /// In en, this message translates to:
  /// **'All planes made it home safely'**
  String get gameLudoWinAllHome;

  /// Flash banner in Ludo for the three-6s penalty.
  ///
  /// In en, this message translates to:
  /// **'Three 6s in a row! Back to the hangar'**
  String get gameLudoTripleSix;

  /// Flash banner in Ludo when the roll cannot move any plane.
  ///
  /// In en, this message translates to:
  /// **'No plane can move'**
  String get gameLudoNoMoves;

  /// Flash banner in Ludo when a plane leaves the hangar.
  ///
  /// In en, this message translates to:
  /// **'Takeoff!'**
  String get gameLudoTakeoff;

  /// Flash banner in Ludo when a plane jumps forward on its own color.
  ///
  /// In en, this message translates to:
  /// **'Jump!'**
  String get gameLudoJump;

  /// Flash banner in Ludo when a plane flies along the dotted line.
  ///
  /// In en, this message translates to:
  /// **'Flying over!'**
  String get gameLudoFly;

  /// Flash banner in Ludo when a plane reaches the center.
  ///
  /// In en, this message translates to:
  /// **'Home!'**
  String get gameLudoHome;

  /// Flash banner in Ludo when a flight path knocks planes back.
  ///
  /// In en, this message translates to:
  /// **'Air strike! Send them home!'**
  String get gameLudoBomb;

  /// Flash banner in Ludo when a plane is knocked back to its airport.
  ///
  /// In en, this message translates to:
  /// **'Crash!'**
  String get gameLudoCrash;

  /// Setup group title in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Planes per player'**
  String get gameLudoPlanesTitle;

  /// Setup choice for a short Ludo round.
  ///
  /// In en, this message translates to:
  /// **'2 planes (quick)'**
  String get gameLudoPlanesTwo;

  /// Setup choice for a standard Ludo round.
  ///
  /// In en, this message translates to:
  /// **'4 planes (standard)'**
  String get gameLudoPlanesFour;

  /// Dice prompt while the computer rolls in Ludo.
  ///
  /// In en, this message translates to:
  /// **'{color} computer is rolling…'**
  String gameLudoComputerRolling(String color);

  /// Dice prompt while the computer picks a plane in Ludo.
  ///
  /// In en, this message translates to:
  /// **'{color} computer is thinking…'**
  String gameLudoComputerThinking(String color);

  /// Dice prompt when it is the player's turn to roll in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Tap the dice!'**
  String get gameLudoTapDice;

  /// Dice prompt when no plane can move in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Roll a 1, 3, 5 or 6 to take off'**
  String get gameLudoNeedTakeoffRoll;

  /// Dice prompt when the player must pick a plane in Ludo.
  ///
  /// In en, this message translates to:
  /// **'Tap a glowing plane'**
  String get gameLudoTapPlane;

  /// Setup sheet group title for the snake speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get gameSnakeSpeedTitle;

  /// Setup choice for the slowest snake speed.
  ///
  /// In en, this message translates to:
  /// **'Slow crawl'**
  String get gameSnakeSpeedSlow;

  /// Setup choice for the normal snake speed.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get gameSnakeSpeedNormal;

  /// Setup choice for the fastest snake speed.
  ///
  /// In en, this message translates to:
  /// **'Super fast ⚡'**
  String get gameSnakeSpeedFast;

  /// Setup sheet group title for wall behavior.
  ///
  /// In en, this message translates to:
  /// **'Walls'**
  String get gameSnakeWallTitle;

  /// Setup choice: solid walls.
  ///
  /// In en, this message translates to:
  /// **'Hitting a wall ends the round'**
  String get gameSnakeWallSolid;

  /// Setup choice: wrap-around walls.
  ///
  /// In en, this message translates to:
  /// **'Walls wrap around'**
  String get gameSnakeWallWrap;

  /// Setup sheet group title for the control scheme.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get gameSnakeControlsTitle;

  /// Setup choice: arrow pad plus swipe.
  ///
  /// In en, this message translates to:
  /// **'Arrow pad and swipe'**
  String get gameSnakeControlsBoth;

  /// Setup choice: swipe only.
  ///
  /// In en, this message translates to:
  /// **'Swipe only'**
  String get gameSnakeControlsSwipe;

  /// Speed label in the snake round record.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get gameSnakeSpeedLabelSlow;

  /// Speed label in the snake round record.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get gameSnakeSpeedLabelFast;

  /// Speed label in the snake round record.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get gameSnakeSpeedLabelStandard;

  /// Snake round mode with solid walls and a speed.
  ///
  /// In en, this message translates to:
  /// **'Classic · {speed}'**
  String gameSnakeModeClassic(String speed);

  /// Snake round mode with wrap-around walls and a speed.
  ///
  /// In en, this message translates to:
  /// **'Wrap · {speed}'**
  String gameSnakeModeWrap(String speed);

  /// Snake round summary shown in the records.
  ///
  /// In en, this message translates to:
  /// **'Fruit {fruit} · Length {length}'**
  String gameSnakeSummary(int fruit, int length);

  /// Result title when the snake round earns stars.
  ///
  /// In en, this message translates to:
  /// **'So awesome!'**
  String get gameSnakeWinTitle;

  /// Result title when the snake crashes.
  ///
  /// In en, this message translates to:
  /// **'Crash!'**
  String get gameSnakeCrashTitle;

  /// Result message after a good snake round.
  ///
  /// In en, this message translates to:
  /// **'The snake is nice and full'**
  String get gameSnakeWinMessage;

  /// Result message after the snake crashes.
  ///
  /// In en, this message translates to:
  /// **'Try again and eat more fruit'**
  String get gameSnakeLoseMessage;

  /// Paused overlay in Snake.
  ///
  /// In en, this message translates to:
  /// **'Paused · Tap to continue'**
  String get gameSnakePaused;

  /// Countdown text when a snake round starts.
  ///
  /// In en, this message translates to:
  /// **'Go!'**
  String get gameSnakeGo;

  /// Overlay shown while a snake round waits for the first direction input.
  ///
  /// In en, this message translates to:
  /// **'Swipe or press an arrow to start'**
  String get gameSnakeReadyHint;

  /// Setup sheet group title for the board size.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get gameMerge2048BoardTitle;

  /// Setup choice for the classic 4×4 board.
  ///
  /// In en, this message translates to:
  /// **'Classic 4×4'**
  String get gameMerge2048SizeClassic;

  /// Setup choice for the easier 5×5 board.
  ///
  /// In en, this message translates to:
  /// **'Relaxed 5×5'**
  String get gameMerge2048SizeRelaxed;

  /// Merge2048 round summary shown in the records.
  ///
  /// In en, this message translates to:
  /// **'Biggest tile {tile}'**
  String gameMerge2048Summary(int tile);

  /// Result title when the player reaches 2048.
  ///
  /// In en, this message translates to:
  /// **'You made 2048!'**
  String get gameMerge2048WinTitle;

  /// Result title when the board fills up but stars were earned.
  ///
  /// In en, this message translates to:
  /// **'So awesome!'**
  String get gameMerge2048GreatTitle;

  /// Result title when no moves remain.
  ///
  /// In en, this message translates to:
  /// **'No space left'**
  String get gameMerge2048NoSpaceTitle;

  /// Result message after reaching 2048.
  ///
  /// In en, this message translates to:
  /// **'You merged 2048. Amazing!'**
  String get gameMerge2048WinMessage;

  /// Result message after the board fills up.
  ///
  /// In en, this message translates to:
  /// **'Play again and merge even bigger numbers'**
  String get gameMerge2048LoseMessage;

  /// Result button that continues the same 2048 round.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get gameMerge2048KeepGoing;

  /// Footer hint under the 2048 board.
  ///
  /// In en, this message translates to:
  /// **'Swipe the board and matching numbers merge together'**
  String get gameMerge2048Footer;

  /// Sudoku setup choice and level label.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get gameSudokuLevelEasy;

  /// Sudoku setup choice and level label.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get gameSudokuLevelNormal;

  /// Sudoku setup choice and level label.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get gameSudokuLevelHard;

  /// Sudoku round summary when no hints were used.
  ///
  /// In en, this message translates to:
  /// **'Cleared with no hints'**
  String get gameSudokuSummaryNoHints;

  /// Sudoku round summary with the hint count.
  ///
  /// In en, this message translates to:
  /// **'Used {hints} hints'**
  String gameSudokuSummaryHints(int hints);

  /// Result title after finishing a sudoku.
  ///
  /// In en, this message translates to:
  /// **'Solved!'**
  String get gameSudokuWinTitle;

  /// Result message when the sudoku was solved without hints.
  ///
  /// In en, this message translates to:
  /// **'You did not use any hints. Amazing!'**
  String get gameSudokuWinMessageNoHints;

  /// Result message when the sudoku was solved with hints.
  ///
  /// In en, this message translates to:
  /// **'You used {hints} hints. Try without hints next time'**
  String gameSudokuWinMessageHints(int hints);

  /// Setup sheet group title for the Coin Pusher mode.
  ///
  /// In en, this message translates to:
  /// **'Play mode'**
  String get gamePusherSetupModeTitle;

  /// Setup choice for the untimed Coin Pusher mode.
  ///
  /// In en, this message translates to:
  /// **'Arcade · no time limit'**
  String get gamePusherModeEndlessChoice;

  /// Setup choice for the timed Coin Pusher mode.
  ///
  /// In en, this message translates to:
  /// **'90-second challenge'**
  String get gamePusherModeTimedChoice;

  /// Setup sheet group title for the starting coin count.
  ///
  /// In en, this message translates to:
  /// **'Starting coins'**
  String get gamePusherSetupCoinsTitle;

  /// Setup choice for 20 starting coins.
  ///
  /// In en, this message translates to:
  /// **'20 coins'**
  String get gamePusherCoins20;

  /// Setup choice for 30 starting coins.
  ///
  /// In en, this message translates to:
  /// **'30 coins'**
  String get gamePusherCoins30;

  /// Setup choice for 40 starting coins.
  ///
  /// In en, this message translates to:
  /// **'40 coins'**
  String get gamePusherCoins40;

  /// Setup sheet group title for the pusher plate speed.
  ///
  /// In en, this message translates to:
  /// **'Pusher speed'**
  String get gamePusherSetupSpeedTitle;

  /// Setup choice for a slow pusher.
  ///
  /// In en, this message translates to:
  /// **'Slow push 🐢'**
  String get gamePusherSpeedSlow;

  /// Setup choice for a normal pusher speed.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get gamePusherSpeedNormal;

  /// Setup choice for a fast pusher.
  ///
  /// In en, this message translates to:
  /// **'Super fast ⚡'**
  String get gamePusherSpeedFast;

  /// Mode name recorded for a timed Coin Pusher round.
  ///
  /// In en, this message translates to:
  /// **'90-second challenge'**
  String get gamePusherModeTimed;

  /// Mode name recorded for an untimed Coin Pusher round.
  ///
  /// In en, this message translates to:
  /// **'Arcade mode'**
  String get gamePusherModeArcade;

  /// Round summary shown in the game records.
  ///
  /// In en, this message translates to:
  /// **'Gems {gems} · Recycled {lost}'**
  String gamePusherSummary(int gems, int lost);

  /// Result title when the timed challenge ends.
  ///
  /// In en, this message translates to:
  /// **'Challenge complete'**
  String get gamePusherResultTimeUp;

  /// Result title when the player runs out of coins.
  ///
  /// In en, this message translates to:
  /// **'Out of coins!'**
  String get gamePusherResultOutOfCoins;

  /// Result title for the coins collected this round.
  ///
  /// In en, this message translates to:
  /// **'This round'**
  String get gamePusherResultGain;

  /// Result message summarizing the coins won.
  ///
  /// In en, this message translates to:
  /// **'You collected {score} coins. Find a good spot and play again!'**
  String gamePusherResultMessage(int score);

  /// Result stat label for the coins won.
  ///
  /// In en, this message translates to:
  /// **'Won'**
  String get gamePusherLabelWon;

  /// Result stat label for gem coins.
  ///
  /// In en, this message translates to:
  /// **'Gems'**
  String get gamePusherLabelGems;

  /// Result stat label for coins lost to the side slots.
  ///
  /// In en, this message translates to:
  /// **'Recycled'**
  String get gamePusherLabelRecycled;

  /// HUD chip showing the coins left to drop.
  ///
  /// In en, this message translates to:
  /// **'In hand {n}'**
  String gamePusherChipHeld(int n);

  /// HUD chip showing the coins won.
  ///
  /// In en, this message translates to:
  /// **'Won {n}'**
  String gamePusherChipWon(int n);

  /// HUD chip shown while the game is paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get gamePusherChipPaused;

  /// HUD chip shown while coins are still falling.
  ///
  /// In en, this message translates to:
  /// **'Waiting for coins…'**
  String get gamePusherChipSettling;

  /// HUD chip showing the seconds left in the challenge.
  ///
  /// In en, this message translates to:
  /// **'Time {n}'**
  String gamePusherChipTime(int n);

  /// HUD chip showing the best score.
  ///
  /// In en, this message translates to:
  /// **'Best {n}'**
  String gamePusherChipBest(int n);

  /// Footer hint shown while the game is paused.
  ///
  /// In en, this message translates to:
  /// **'Tap play to keep going'**
  String get gamePusherHintPaused;

  /// Footer hint shown while the pusher plate returns.
  ///
  /// In en, this message translates to:
  /// **'The pusher is resetting. Settling in a moment.'**
  String get gamePusherHintSettling;

  /// Footer hint explaining how to drop a coin.
  ///
  /// In en, this message translates to:
  /// **'Drag to aim · Release to drop · Side slots do not pay back'**
  String get gamePusherHintAim;

  /// Main action button in Coin Pusher.
  ///
  /// In en, this message translates to:
  /// **'Drop!'**
  String get gamePusherButtonDrop;

  /// Disabled drop button label while coins are falling.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get gamePusherButtonWaiting;

  /// Button that collects the coins and settles the round.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get gamePusherButtonCollect;

  /// Label painted on the front payout tray of the cabinet.
  ///
  /// In en, this message translates to:
  /// **'Front tray pays out'**
  String get gamePusherTrayLabel;

  /// Mode name recorded after playing several rounds.
  ///
  /// In en, this message translates to:
  /// **'{n} rounds'**
  String gameDanzhuModeRounds(int n);

  /// Round summary shown in the game records.
  ///
  /// In en, this message translates to:
  /// **'Cards {cards} · Beads left {remaining}'**
  String gameDanzhuSummary(int cards, int remaining);

  /// Result title when the player runs out of beads.
  ///
  /// In en, this message translates to:
  /// **'Out of beads!'**
  String get gameDanzhuResultOutOfBeads;

  /// Result title for the beads won this session.
  ///
  /// In en, this message translates to:
  /// **'This round'**
  String get gameDanzhuResultGain;

  /// Result message summarizing beads and cards won.
  ///
  /// In en, this message translates to:
  /// **'You won {score} beads and collected {cards} score cards!'**
  String gameDanzhuResultMessage(int score, int cards);

  /// Result stat label for the beads won.
  ///
  /// In en, this message translates to:
  /// **'Won'**
  String get gameDanzhuLabelWon;

  /// Result stat label for collected score cards.
  ///
  /// In en, this message translates to:
  /// **'Score cards'**
  String get gameDanzhuLabelCards;

  /// Result stat label for the beads still in hand.
  ///
  /// In en, this message translates to:
  /// **'Beads left'**
  String get gameDanzhuLabelRemaining;

  /// Phase badge shown when the bead inventory is empty.
  ///
  /// In en, this message translates to:
  /// **'No beads left'**
  String get gameDanzhuBadgeEmpty;

  /// Phase badge shown while inserting beads.
  ///
  /// In en, this message translates to:
  /// **'Insert beads'**
  String get gameDanzhuBadgeInsert;

  /// Phase badge shown after a weak lever pull.
  ///
  /// In en, this message translates to:
  /// **'Pull harder'**
  String get gameDanzhuBadgeWeakPull;

  /// Phase badge shown once the lucky multiplier is drawn.
  ///
  /// In en, this message translates to:
  /// **'Multiplier locked'**
  String get gameDanzhuBadgeLocked;

  /// Phase badge shown while the ball is moving.
  ///
  /// In en, this message translates to:
  /// **'Rolling'**
  String get gameDanzhuBadgeRunning;

  /// Phase badge shown while the ball returns to the launcher.
  ///
  /// In en, this message translates to:
  /// **'Returning'**
  String get gameDanzhuBadgeReturning;

  /// Phase label and badge shown while prizes settle.
  ///
  /// In en, this message translates to:
  /// **'Settling'**
  String get gameDanzhuLabelSettling;

  /// Phase badge shown after a completed round.
  ///
  /// In en, this message translates to:
  /// **'Round done'**
  String get gameDanzhuBadgeDone;

  /// Ticker message when fewer than the minimum beads remain.
  ///
  /// In en, this message translates to:
  /// **'You need at least {n} beads. Tap Cash out or start over!'**
  String gameDanzhuStatusEmpty(int n);

  /// Ticker message prompting the player to insert beads.
  ///
  /// In en, this message translates to:
  /// **'Insert at least {n} beads, then tap Start to draw your lucky multiplier!'**
  String gameDanzhuStatusInsert(int n);

  /// Ticker message after a weak lever pull.
  ///
  /// In en, this message translates to:
  /// **'That was a little weak. Pull down a bit more!'**
  String get gameDanzhuStatusWeakPull;

  /// Ticker message once the multiplier is drawn.
  ///
  /// In en, this message translates to:
  /// **'Lucky multiplier locked. Pull the lever down to launch!'**
  String get gameDanzhuStatusLocked;

  /// Ticker message while the ball launches.
  ///
  /// In en, this message translates to:
  /// **'Here it goes!'**
  String get gameDanzhuStatusLaunching;

  /// Ticker message while the ball returns.
  ///
  /// In en, this message translates to:
  /// **'The ball is rolling back to the launcher…'**
  String get gameDanzhuStatusReturning;

  /// Ticker message after a winning drop.
  ///
  /// In en, this message translates to:
  /// **'Great job! You won {n} beads!'**
  String gameDanzhuStatusWin(int n);

  /// Ticker message after a losing drop.
  ///
  /// In en, this message translates to:
  /// **'So close! You will get it next time!'**
  String get gameDanzhuStatusLose;

  /// Ticker message after a completed round.
  ///
  /// In en, this message translates to:
  /// **'Round complete. Tap Play again to keep going!'**
  String get gameDanzhuStatusComplete;

  /// Ticker message when the beads run out.
  ///
  /// In en, this message translates to:
  /// **'No beads left. Tap Cash out to see your score!'**
  String get gameDanzhuStatusCompleteEmpty;

  /// Footer chip showing the beads won.
  ///
  /// In en, this message translates to:
  /// **'Won {n}'**
  String gameDanzhuChipWon(int n);

  /// Footer chip showing the best score.
  ///
  /// In en, this message translates to:
  /// **'Best {n}'**
  String gameDanzhuChipBest(int n);

  /// Button that settles the session and shows the result.
  ///
  /// In en, this message translates to:
  /// **'Cash out'**
  String get gameDanzhuButtonCashOut;

  /// Accessibility label for the physics playfield.
  ///
  /// In en, this message translates to:
  /// **'Playfield'**
  String get gameDanzhuPanelField;

  /// Title of the bead insertion panel.
  ///
  /// In en, this message translates to:
  /// **'BEAD IN'**
  String get gameDanzhuPanelInsert;

  /// Title of the lever panel.
  ///
  /// In en, this message translates to:
  /// **'LEVER'**
  String get gameDanzhuPanelLever;

  /// Button that draws the lucky multiplier.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get gameDanzhuButtonStart;

  /// Flash text painted over a winning gate.
  ///
  /// In en, this message translates to:
  /// **'WIN!'**
  String get gameDanzhuWinFlash;

  /// Header pill showing the collected score cards.
  ///
  /// In en, this message translates to:
  /// **'Cards {n}'**
  String gameDanzhuCardsPill(int n);

  /// Accessibility label before the multiplier is drawn.
  ///
  /// In en, this message translates to:
  /// **'Multiplier not set'**
  String get gameDanzhuMultiplierUndecided;

  /// Accessibility label for a multiplier value.
  ///
  /// In en, this message translates to:
  /// **'{n}x'**
  String gameDanzhuMultiplierValue(int n);

  /// Accessibility label for a prize gate.
  ///
  /// In en, this message translates to:
  /// **'{n}x gate'**
  String gameDanzhuGateLabel(int n);

  /// Accessibility label for a lit prize gate.
  ///
  /// In en, this message translates to:
  /// **'{n}x gate, lit'**
  String gameDanzhuGateLit(int n);

  /// Accessibility label for the gate of the current multiplier.
  ///
  /// In en, this message translates to:
  /// **'{n}x gate, current multiplier'**
  String gameDanzhuGateSelected(int n);

  /// Unit shown after the inserted bead count.
  ///
  /// In en, this message translates to:
  /// **'beads'**
  String get gameDanzhuBeadUnit;

  /// Button that refunds the inserted beads before starting.
  ///
  /// In en, this message translates to:
  /// **'Take back'**
  String get gameDanzhuButtonRefund;

  /// Accessibility label for the enabled plunger.
  ///
  /// In en, this message translates to:
  /// **'Pull the spring lever down to launch'**
  String get gameDanzhuPlungerSemantics;

  /// Accessibility label for the disabled plunger.
  ///
  /// In en, this message translates to:
  /// **'Lever is locked'**
  String get gameDanzhuPlungerDisabled;

  /// Accessibility hint for the plunger.
  ///
  /// In en, this message translates to:
  /// **'Tap to launch quickly, or drag down to build power'**
  String get gameDanzhuPlungerHint;

  /// Overlay text on the locked plunger.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get gameDanzhuLeverLocked;

  /// Text painted on the plunger knob.
  ///
  /// In en, this message translates to:
  /// **'Pull'**
  String get gameDanzhuLeverPullMe;

  /// Accessibility label for the prize tray.
  ///
  /// In en, this message translates to:
  /// **'Prize tray, {beads} prize beads, {cards} score cards'**
  String gameDanzhuTraySemantics(int beads, int cards);

  /// Label of the bead output tray.
  ///
  /// In en, this message translates to:
  /// **'BEAD OUT'**
  String get gameDanzhuTrayBeadsLabel;

  /// Counter shown on the bead output tray.
  ///
  /// In en, this message translates to:
  /// **'Prize beads {n}'**
  String gameDanzhuTrayBeadsCount(int n);

  /// Label of the card output slot.
  ///
  /// In en, this message translates to:
  /// **'CARD OUT'**
  String get gameDanzhuTrayCardsLabel;

  /// Text printed on a lucky score card.
  ///
  /// In en, this message translates to:
  /// **'LUCKY CARD'**
  String get gameDanzhuCardFace;

  /// Accessibility label for a collectable score card.
  ///
  /// In en, this message translates to:
  /// **'A score card came out. Tap to collect'**
  String get gameDanzhuCardCollectSemantics;

  /// Accessibility label for the prize bead outlet.
  ///
  /// In en, this message translates to:
  /// **'Prize bead outlet'**
  String get gameDanzhuPayoutMouth;

  /// Ticker phase label while inserting beads.
  ///
  /// In en, this message translates to:
  /// **'Insert beads'**
  String get gameDanzhuPhaseInserting;

  /// Ticker phase label once the lever is armed.
  ///
  /// In en, this message translates to:
  /// **'Pull the lever'**
  String get gameDanzhuPhaseArmed;

  /// Ticker phase label while the ball flies.
  ///
  /// In en, this message translates to:
  /// **'Ball in flight'**
  String get gameDanzhuPhaseLaunching;

  /// Ticker phase label while the ball returns.
  ///
  /// In en, this message translates to:
  /// **'Heading back'**
  String get gameDanzhuPhaseReturning;

  /// Ticker phase label while prizes are paid out.
  ///
  /// In en, this message translates to:
  /// **'Giving out prizes'**
  String get gameDanzhuPhasePayout;

  /// Ticker phase label after a completed round.
  ///
  /// In en, this message translates to:
  /// **'Round complete'**
  String get gameDanzhuPhaseComplete;

  /// Action label shown while the lever is held.
  ///
  /// In en, this message translates to:
  /// **'Let go'**
  String get gameDanzhuActionReleaseLever;

  /// Action label shown while the ball flies.
  ///
  /// In en, this message translates to:
  /// **'Waiting for result'**
  String get gameDanzhuActionWait;

  /// Action label shown while prizes are paid out.
  ///
  /// In en, this message translates to:
  /// **'Paying out'**
  String get gameDanzhuActionPayout;

  /// Title of the parent center page.
  ///
  /// In en, this message translates to:
  /// **'Parent Center'**
  String get parentsTitle;

  /// Parent center section title for sound settings.
  ///
  /// In en, this message translates to:
  /// **'Sound and haptics'**
  String get parentsSoundSection;

  /// Toggle label for game sound effects.
  ///
  /// In en, this message translates to:
  /// **'Game sounds'**
  String get parentsSoundEffects;

  /// Toggle label for background music.
  ///
  /// In en, this message translates to:
  /// **'Background music'**
  String get parentsBackgroundMusic;

  /// Toggle label for vibration feedback.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get parentsHaptics;

  /// Label of the app volume slider row.
  ///
  /// In en, this message translates to:
  /// **'App volume'**
  String get parentsVolumeLabel;

  /// Parent center section title for the eye-break reminder.
  ///
  /// In en, this message translates to:
  /// **'Eye-break reminder'**
  String get parentsEyeBreakTitle;

  /// Privacy/eye-break description in the parent center.
  ///
  /// In en, this message translates to:
  /// **'When play time reaches the limit, the app reminds your child to rest. A grown-up must unlock to continue.'**
  String get parentsEyeBreakDescription;

  /// Duration chip that disables the eye-break reminder.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get parentsEyeBreakOff;

  /// Eye-break duration choice in minutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String parentsEyeBreakMinutes(int n);

  /// Parent center section title for play-time statistics.
  ///
  /// In en, this message translates to:
  /// **'Game time'**
  String get parentsGameTimeTitle;

  /// Parent center section title for privacy notes.
  ///
  /// In en, this message translates to:
  /// **'Privacy and safety'**
  String get parentsPrivacyTitle;

  /// Privacy bullet: offline operation.
  ///
  /// In en, this message translates to:
  /// **'Runs fully offline. No internet and no account needed.'**
  String get parentsPrivacyOffline;

  /// Privacy bullet: no data collection.
  ///
  /// In en, this message translates to:
  /// **'No personal information or usage data is collected or uploaded.'**
  String get parentsPrivacyNoData;

  /// Privacy bullet: no ads or purchases.
  ///
  /// In en, this message translates to:
  /// **'No ads, no in-app purchases and no external links.'**
  String get parentsPrivacyNoAds;

  /// Privacy bullet: records stay local.
  ///
  /// In en, this message translates to:
  /// **'Game records stay on this device and can be cleared anytime.'**
  String get parentsPrivacyLocalRecords;

  /// Parent center section title for record actions.
  ///
  /// In en, this message translates to:
  /// **'Game records'**
  String get parentsRecordsTitle;

  /// Summary line with total stars and recorded rounds.
  ///
  /// In en, this message translates to:
  /// **'So far {stars, plural, =1{1 star} other{{stars} stars}} collected and {rounds, plural, =1{1 round} other{{rounds} rounds}} recorded.'**
  String parentsRecordsSummary(int stars, int rounds);

  /// Button that exports records as JSON.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get parentsExportJson;

  /// Button that imports records from JSON.
  ///
  /// In en, this message translates to:
  /// **'Import JSON'**
  String get parentsImportJson;

  /// Button that clears every record.
  ///
  /// In en, this message translates to:
  /// **'Clear all records'**
  String get parentsClearAllRecords;

  /// Title of the clear-all confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear all records?'**
  String get parentsClearAllTitle;

  /// Body of the clear-all confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Stars, best scores and play time will all be erased and cannot be restored.'**
  String get parentsClearAllMessage;

  /// Confirm button of the clear-all dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get parentsClearConfirm;

  /// Play time of exactly zero.
  ///
  /// In en, this message translates to:
  /// **'0 min'**
  String get parentsPlayTimeZero;

  /// Play time between 1 and 59 seconds.
  ///
  /// In en, this message translates to:
  /// **'Under 1 min'**
  String get parentsPlayTimeUnderMinute;

  /// Play time in whole minutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String parentsPlayTimeMinutes(int n);

  /// Play time in whole hours.
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String parentsPlayTimeHours(int n);

  /// Play time in hours and minutes.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String parentsPlayTimeHoursMinutes(int h, int m);

  /// Play-time stat label for today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get parentsToday;

  /// Play-time stat label for the last seven days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get parentsLast7Days;

  /// Play-time stat label for the total.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get parentsAllTime;

  /// Per-game play-time line with today and total values.
  ///
  /// In en, this message translates to:
  /// **'Today {today} · All time {total}'**
  String parentsPlayTimeTodayTotal(String today, String total);

  /// Footnote under the per-game play-time list.
  ///
  /// In en, this message translates to:
  /// **'Only counts foreground time inside game screens, stored on this device.'**
  String get parentsPlayTimeFootnote;

  /// App version line at the bottom of the parent center.
  ///
  /// In en, this message translates to:
  /// **'Funme v1.0.0'**
  String get parentsAppVersion;

  /// Title of the per-game records page.
  ///
  /// In en, this message translates to:
  /// **'{name} Records'**
  String recordsTitle(String name);

  /// Snackbar shown after importing records.
  ///
  /// In en, this message translates to:
  /// **'Import complete: {games, plural, =1{1 game} other{{games} games}}, {rounds, plural, =1{1 new round} other{{rounds} new rounds}}.'**
  String recordsImportDone(int games, int rounds);

  /// Title of the clear-game-records dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear {name} records?'**
  String recordsClearGameTitle(String name);

  /// Body of the clear-game-records dialog.
  ///
  /// In en, this message translates to:
  /// **'This game leaderboard, round history and stars will be erased. Export a JSON backup first.'**
  String get recordsClearGameMessage;

  /// Confirm button of the clear-game-records dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get recordsClearConfirm;

  /// Summary ribbon label for total rounds played.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get recordsSummaryPlays;

  /// Summary ribbon label for reached goals.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get recordsSummaryReached;

  /// Summary ribbon label for wins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get recordsSummaryWins;

  /// Summary ribbon label for the best star rating.
  ///
  /// In en, this message translates to:
  /// **'Best stars'**
  String get recordsSummaryBestStars;

  /// Summary ribbon label for the best result.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get recordsSummaryBest;

  /// Tab label for the best leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Best Top 10 ({count})'**
  String recordsTabBest(int count);

  /// Tab label for the round history.
  ///
  /// In en, this message translates to:
  /// **'Round history ({count})'**
  String recordsTabHistory(int count);

  /// Empty state title for the best leaderboard.
  ///
  /// In en, this message translates to:
  /// **'No best records yet'**
  String get recordsEmptyBestTitle;

  /// Empty state subtitle for score games.
  ///
  /// In en, this message translates to:
  /// **'Play a round of {name} and climb the podium!'**
  String recordsEmptyBestSubtitleScore(String name);

  /// Empty state subtitle for match games.
  ///
  /// In en, this message translates to:
  /// **'Win a round of {name} to reach the podium!'**
  String recordsEmptyBestSubtitleWin(String name);

  /// Header of the gold/silver/bronze podium panel.
  ///
  /// In en, this message translates to:
  /// **'Podium'**
  String get recordsPodiumTitle;

  /// Header of the top three detail panel.
  ///
  /// In en, this message translates to:
  /// **'Top 3 details'**
  String get recordsTop3Title;

  /// Header of the rank 4 to last panel.
  ///
  /// In en, this message translates to:
  /// **'Ranks 4 – {end}'**
  String recordsRanksFromFourth(int end);

  /// Placeholder on an empty podium position.
  ///
  /// In en, this message translates to:
  /// **'Open spot'**
  String get recordsPodiumVacant;

  /// Empty state title for the round history.
  ///
  /// In en, this message translates to:
  /// **'No rounds yet'**
  String get recordsEmptyHistoryTitle;

  /// Empty state subtitle for the round history.
  ///
  /// In en, this message translates to:
  /// **'Every finished round is saved on this device so you can look back anytime.'**
  String get recordsEmptyHistorySubtitle;

  /// Header of the round history panel.
  ///
  /// In en, this message translates to:
  /// **'Round results'**
  String get recordsHistoryTitle;

  /// Round count shown next to the history header.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 round} other{{n} rounds}}'**
  String recordsHistoryCount(int n);

  /// Chip label for a round inside the top ten.
  ///
  /// In en, this message translates to:
  /// **'Top {rank}'**
  String recordsTopRank(int rank);

  /// Meta line fragment with a formatted duration.
  ///
  /// In en, this message translates to:
  /// **'Time {time}'**
  String recordsMetaTime(String time);

  /// Title of the export dialog.
  ///
  /// In en, this message translates to:
  /// **'Export JSON records'**
  String get recordsExportTitle;

  /// Export scope pill for one game.
  ///
  /// In en, this message translates to:
  /// **'Only {name}'**
  String recordsExportScopeSingle(String name);

  /// Export scope pill for every game.
  ///
  /// In en, this message translates to:
  /// **'All games'**
  String get recordsExportScopeAll;

  /// Export summary chip with the game count.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 game} other{{n} games}}'**
  String recordsChipGames(int n);

  /// Export summary chip with the best record count.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 best record} other{{n} best records}}'**
  String recordsChipBest(int n);

  /// Export summary chip with the history count.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 round} other{{n} rounds}}'**
  String recordsChipHistory(int n);

  /// Export status when the file was written.
  ///
  /// In en, this message translates to:
  /// **'Saved {fileName}'**
  String recordsExportSavedFile(String fileName);

  /// Export status when the user cancelled.
  ///
  /// In en, this message translates to:
  /// **'Save cancelled'**
  String get recordsExportCancelled;

  /// Export error fallback.
  ///
  /// In en, this message translates to:
  /// **'Could not save the file. You can tap Copy JSON instead.'**
  String get recordsExportFailed;

  /// Status after copying the JSON.
  ///
  /// In en, this message translates to:
  /// **'JSON copied to clipboard'**
  String get recordsExportCopied;

  /// Busy label on the save button.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get recordsExportSaving;

  /// Save-file button in the export dialog.
  ///
  /// In en, this message translates to:
  /// **'Save file'**
  String get recordsExportSaveFile;

  /// Copy-JSON button in the export dialog.
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get recordsExportCopyJson;

  /// Title of the import dialog.
  ///
  /// In en, this message translates to:
  /// **'Import JSON records'**
  String get recordsImportTitle;

  /// Busy label on the choose-file button.
  ///
  /// In en, this message translates to:
  /// **'Reading…'**
  String get recordsImportReading;

  /// Button that opens the file picker.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get recordsImportPickFile;

  /// Button that pastes from the clipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste clipboard'**
  String get recordsImportPaste;

  /// Hint shown after reading a file.
  ///
  /// In en, this message translates to:
  /// **'Loaded file: {name}'**
  String recordsImportFileLoaded(String name);

  /// Hint shown after reading a file without a name.
  ///
  /// In en, this message translates to:
  /// **'JSON file loaded'**
  String get recordsImportFileLoadedNoName;

  /// Import error fallback when the picker fails.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file. You can paste from the clipboard instead.'**
  String get recordsImportPickFailed;

  /// Import error when the clipboard is empty.
  ///
  /// In en, this message translates to:
  /// **'There is no text on the clipboard.'**
  String get recordsImportClipboardEmpty;

  /// Hint shown after pasting.
  ///
  /// In en, this message translates to:
  /// **'Pasted from clipboard'**
  String get recordsImportPasted;

  /// Placeholder of the JSON text field.
  ///
  /// In en, this message translates to:
  /// **'Choose a .json file, or paste the exported JSON here…'**
  String get recordsImportHint;

  /// Import scope pill for one game.
  ///
  /// In en, this message translates to:
  /// **'Only {name}'**
  String recordsImportScopeSingle(String name);

  /// Import scope pill for every game in the file.
  ///
  /// In en, this message translates to:
  /// **'Import all {n}'**
  String recordsImportScopeAll(int n);

  /// Label above the import mode choices.
  ///
  /// In en, this message translates to:
  /// **'Import mode'**
  String get recordsImportModeTitle;

  /// Import mode that merges and dedupes.
  ///
  /// In en, this message translates to:
  /// **'Merge (recommended)'**
  String get recordsImportModeMerge;

  /// Import mode that replaces local records.
  ///
  /// In en, this message translates to:
  /// **'Replace local records'**
  String get recordsImportModeReplace;

  /// Confirm button of the import dialog.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get recordsImportConfirm;

  /// Validation summary of the parsed import file.
  ///
  /// In en, this message translates to:
  /// **'Check passed · {games, plural, =1{1 game} other{{games} games}}, {rounds, plural, =1{1 round} other{{rounds} rounds}}, {bests, plural, =1{1 best record} other{{bests} best records}}'**
  String recordsImportValidated(int games, int rounds, int bests);

  /// Line listing the games inside the import file.
  ///
  /// In en, this message translates to:
  /// **'Includes: {names}'**
  String recordsImportIncluded(String names);

  /// Truncated list of game names in the import file.
  ///
  /// In en, this message translates to:
  /// **'{list} and {total, plural, =1{1 game} other{{total} games}} in total'**
  String recordsImportMoreGames(String list, int total);

  /// Separator placed between game names.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get recordsNameSeparator;

  /// Records metric header for score games.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get recordsMetricScore;

  /// Records metric header for coin pusher.
  ///
  /// In en, this message translates to:
  /// **'Haul'**
  String get recordsMetricHarvest;

  /// Records metric header for pinball.
  ///
  /// In en, this message translates to:
  /// **'Marbles won'**
  String get recordsMetricMarbles;

  /// Records metric header for timed games.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get recordsMetricTime;

  /// Records metric header for board matches.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get recordsMetricMoves;

  /// Points unit.
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get recordsUnitPoints;

  /// Coin unit.
  ///
  /// In en, this message translates to:
  /// **'coins'**
  String get recordsUnitCoins;

  /// Marble unit.
  ///
  /// In en, this message translates to:
  /// **'marbles'**
  String get recordsUnitMarbles;

  /// Seconds unit.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get recordsUnitSeconds;

  /// Moves unit.
  ///
  /// In en, this message translates to:
  /// **'moves'**
  String get recordsUnitMoves;

  /// Score value with unit.
  ///
  /// In en, this message translates to:
  /// **'{n} pts'**
  String recordsPointsValue(int n);

  /// Coin value with unit.
  ///
  /// In en, this message translates to:
  /// **'{n} coins'**
  String recordsCoinsValue(int n);

  /// Marble value with unit.
  ///
  /// In en, this message translates to:
  /// **'{n} marbles'**
  String recordsMarblesValue(int n);

  /// Seconds value with unit.
  ///
  /// In en, this message translates to:
  /// **'{n} s'**
  String recordsSecondsValue(int n);

  /// Move count with unit.
  ///
  /// In en, this message translates to:
  /// **'{n} moves'**
  String recordsMovesValue(int n);

  /// Outcome label for a score-mode round.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get recordsOutcomeReached;

  /// Outcome label for a settled score-mode round.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get recordsOutcomeSettled;

  /// Import error: empty input.
  ///
  /// In en, this message translates to:
  /// **'The JSON content is empty.'**
  String get recordsJsonEmpty;

  /// Import error: malformed JSON.
  ///
  /// In en, this message translates to:
  /// **'This is not valid JSON. Check that you copied all of it.'**
  String get recordsJsonInvalid;

  /// Import error: wrong root type.
  ///
  /// In en, this message translates to:
  /// **'The top level of the JSON must be an object.'**
  String get recordsJsonNotObject;

  /// Import error: wrong app marker.
  ///
  /// In en, this message translates to:
  /// **'This is not a Funme record file.'**
  String get recordsJsonForeign;

  /// Import error: newer schema.
  ///
  /// In en, this message translates to:
  /// **'Unsupported record file version (v{version}).'**
  String recordsJsonVersion(int version);

  /// Import error: missing games map.
  ///
  /// In en, this message translates to:
  /// **'The games record data is missing.'**
  String get recordsJsonNoGames;

  /// Import error: empty games map.
  ///
  /// In en, this message translates to:
  /// **'No valid game records were found in this file.'**
  String get recordsJsonNoRecords;

  /// Import error: requested game absent.
  ///
  /// In en, this message translates to:
  /// **'This file does not contain records for the current game.'**
  String get recordsJsonNoCurrentGame;

  /// File export success message.
  ///
  /// In en, this message translates to:
  /// **'JSON file saved'**
  String get recordsFileSaved;

  /// File export unsupported message.
  ///
  /// In en, this message translates to:
  /// **'System file export is not available on this platform. Use Copy JSON instead.'**
  String get recordsFileExportUnsupported;

  /// File export failure fallback.
  ///
  /// In en, this message translates to:
  /// **'Could not export the file.'**
  String get recordsFileExportFailed;

  /// File import failure message.
  ///
  /// In en, this message translates to:
  /// **'Could not read the JSON file.'**
  String get recordsFileReadFailed;

  /// File import unsupported message.
  ///
  /// In en, this message translates to:
  /// **'System file picking is not available on this platform. Use Paste JSON instead.'**
  String get recordsFileImportUnsupported;

  /// File import failure fallback.
  ///
  /// In en, this message translates to:
  /// **'Could not import the file.'**
  String get recordsFileImportFailed;

  /// Browser export success message.
  ///
  /// In en, this message translates to:
  /// **'JSON file download started'**
  String get recordsFileDownloadStarted;

  /// Browser export failure with detail.
  ///
  /// In en, this message translates to:
  /// **'Browser export failed: {error}'**
  String recordsFileBrowserExportFailed(String error);

  /// Browser read failure.
  ///
  /// In en, this message translates to:
  /// **'Could not read the file contents.'**
  String get recordsFileBrowserReadFailed;

  /// Browser read error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while reading the file.'**
  String get recordsFileBrowserReadError;

  /// Browser picker failure with detail.
  ///
  /// In en, this message translates to:
  /// **'Browser file picker failed: {error}'**
  String recordsFileBrowserPickFailed(String error);

  /// Title of the debug art gallery page.
  ///
  /// In en, this message translates to:
  /// **'Art gallery'**
  String get artGalleryTitle;

  /// Art gallery section title.
  ///
  /// In en, this message translates to:
  /// **'Mascots'**
  String get artMascots;

  /// Art gallery section title.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get artAnimals;

  /// Art gallery section title.
  ///
  /// In en, this message translates to:
  /// **'Game icons'**
  String get artGameIcons;

  /// Localized animal name for the elephant illustration.
  ///
  /// In en, this message translates to:
  /// **'Elephant'**
  String get animalElephant;

  /// Localized animal name for the lion illustration.
  ///
  /// In en, this message translates to:
  /// **'Lion'**
  String get animalLion;

  /// Localized animal name for the tiger illustration.
  ///
  /// In en, this message translates to:
  /// **'Tiger'**
  String get animalTiger;

  /// Localized animal name for the leopard illustration.
  ///
  /// In en, this message translates to:
  /// **'Leopard'**
  String get animalLeopard;

  /// Localized animal name for the wolf illustration.
  ///
  /// In en, this message translates to:
  /// **'Wolf'**
  String get animalWolf;

  /// Localized animal name for the dog illustration.
  ///
  /// In en, this message translates to:
  /// **'Dog'**
  String get animalDog;

  /// Localized animal name for the cat illustration.
  ///
  /// In en, this message translates to:
  /// **'Cat'**
  String get animalCat;

  /// Localized animal name for the mouse illustration.
  ///
  /// In en, this message translates to:
  /// **'Mouse'**
  String get animalMouse;

  /// Localized animal name for the rabbit illustration.
  ///
  /// In en, this message translates to:
  /// **'Rabbit'**
  String get animalRabbit;

  /// Localized animal name for the panda illustration.
  ///
  /// In en, this message translates to:
  /// **'Panda'**
  String get animalPanda;

  /// Localized animal name for the frog illustration.
  ///
  /// In en, this message translates to:
  /// **'Frog'**
  String get animalFrog;

  /// Localized animal name for the pig illustration.
  ///
  /// In en, this message translates to:
  /// **'Pig'**
  String get animalPig;

  /// Localized animal name for the bear illustration.
  ///
  /// In en, this message translates to:
  /// **'Bear'**
  String get animalBear;

  /// Localized animal name for the chick illustration.
  ///
  /// In en, this message translates to:
  /// **'Chick'**
  String get animalChick;

  /// Localized animal name for the fox illustration.
  ///
  /// In en, this message translates to:
  /// **'Fox'**
  String get animalFox;

  /// Localized animal name for the cow illustration.
  ///
  /// In en, this message translates to:
  /// **'Cow'**
  String get animalCow;

  /// Localized animal name for the monkey illustration.
  ///
  /// In en, this message translates to:
  /// **'Monkey'**
  String get animalMonkey;

  /// Localized animal name for the koala illustration.
  ///
  /// In en, this message translates to:
  /// **'Koala'**
  String get animalKoala;

  /// Localized animal name for the penguin illustration.
  ///
  /// In en, this message translates to:
  /// **'Penguin'**
  String get animalPenguin;

  /// Localized animal name for the owl illustration.
  ///
  /// In en, this message translates to:
  /// **'Owl'**
  String get animalOwl;

  /// Localized animal name for the mole illustration.
  ///
  /// In en, this message translates to:
  /// **'Mole'**
  String get animalMole;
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
