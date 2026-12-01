// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Funme';

  @override
  String get homeGreetingLateNight => '夜おそいね。もう寝るじかんだよ！';

  @override
  String get homeGreetingMorning => 'おはよう！今日は何して遊ぶ？';

  @override
  String get homeGreetingNoon => 'お昼だよ！おひるねも忘れずにね';

  @override
  String get homeGreetingAfternoon => 'こんにちは！チャレンジしてみる？';

  @override
  String get homeGreetingEvening => 'こんばんは！もう一局どう？';

  @override
  String get homeCategoryAll => 'すべて';

  @override
  String get categoryBoard => 'ボード';

  @override
  String get categoryPuzzle => 'パズル';

  @override
  String get categoryArcade => 'アーケード';

  @override
  String get commonStart => 'スタート';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonGotIt => 'わかった';

  @override
  String get commonKeepPlaying => '続ける';

  @override
  String get commonExit => 'やめる';

  @override
  String get commonRestart => 'やり直す';

  @override
  String get commonHome => 'ホーム';

  @override
  String get commonPlayAgain => 'もう一局';

  @override
  String get commonUndo => '待った';

  @override
  String get commonHint => 'ヒント';

  @override
  String get commonThinking => '考え中…';

  @override
  String get commonComputer => 'コンピューター';

  @override
  String get commonYou => 'あなた';

  @override
  String commonPlayer(int n) {
    return 'プレイヤー$n';
  }

  @override
  String get commonDraw => '引き分け';

  @override
  String get commonDrawExclaim => '引き分け！';

  @override
  String get commonYouWin => 'あなたの勝ち！';

  @override
  String get commonSoClose => 'おしい！';

  @override
  String get commonTryAgain => 'もう一度やってみよう！';

  @override
  String commonWins(String name) {
    return '$nameの勝ち！';
  }

  @override
  String commonWinsReason(String name, String reason) {
    return '$nameの勝ち · $reason';
  }

  @override
  String commonWinsSimple(String name) {
    return '$nameの勝ち';
  }

  @override
  String commonThinkingRole(String role) {
    return '$roleが考え中…';
  }

  @override
  String commonTurnRole(String role) {
    return '$role · あなたの番';
  }

  @override
  String commonHowToPlay(String title) {
    return '$titleの遊び方';
  }

  @override
  String get commonScoreLabel => 'スコア';

  @override
  String get commonBestLabel => 'ベスト';

  @override
  String get commonTimeLabel => 'タイム';

  @override
  String get commonLevelLabel => 'レベル';

  @override
  String get commonHintsLabel => 'ヒント';

  @override
  String get commonMovesLabel => '手数';

  @override
  String get commonStarsLabel => 'スター';

  @override
  String get commonPointsLabel => 'ポイント';

  @override
  String get commonFruitLabel => 'フルーツ';

  @override
  String get commonLengthLabel => '長さ';

  @override
  String get commonMaxLabel => '最大';

  @override
  String get commonResultWin => '勝ち';

  @override
  String get commonResultDraw => '引き分け';

  @override
  String get commonResultLose => '負け';

  @override
  String get commonChampion => '優勝';

  @override
  String get commonRunnerUp => '準優勝';

  @override
  String get commonThirdPlace => '3位';

  @override
  String get exitGameTitle => 'ゲームをやめる？';

  @override
  String get exitGameMessage => 'だいじょうぶ、ゲームの続きは自動で保存されます。\nいつでもまた続きから遊べますよ！';

  @override
  String get restartGameTitle => '最初からやり直す？';

  @override
  String get restartGameMessage => '今の対局はリセットされます。\n新しく始めますか？';

  @override
  String get parentGateTitle => 'おうちの方へ';

  @override
  String get parentGateReasonDefault => '保護者センターへ';

  @override
  String get parentGateReasonContinue => 'ゲームを続ける';

  @override
  String get volumeOff => 'オフ';

  @override
  String get resultNewRecordChampion => '新記録 · 優勝！';

  @override
  String get resultChampion => '優勝の台にのぼったよ！';

  @override
  String get resultRunnerUp => '準優勝の台にのぼったよ！';

  @override
  String get resultThird => '3位の台にのぼったよ！';

  @override
  String get resultNewRecord => '新記録！';

  @override
  String get setupModeTitle => '対戦モード';

  @override
  String get setupVsAi => 'コンピューターと対戦';

  @override
  String get setupDuo => 'ふたりで対戦';

  @override
  String get setupLevelTitle => 'コンピューターの強さ';

  @override
  String get setupFirstTitle => '先手はどっち';

  @override
  String get setupHumanFirst => 'あなたが先手';

  @override
  String get setupAiFirst => 'コンピューターが先手';

  @override
  String get levelEasy => 'かんたん ★';

  @override
  String get levelNormal => 'ふつう ★★';

  @override
  String get levelHard => 'むずかしい ★★★';

  @override
  String get modeVsAi => 'コンピューターと対戦';

  @override
  String get modeDuo => 'ふたりで対戦';

  @override
  String modeVsAiWithLevel(String level) {
    return 'コンピューター · $level';
  }

  @override
  String get partySeatsTitle => '何人で遊ぶ？';

  @override
  String get partyHumansTitle => '実際に遊ぶ人数';

  @override
  String partyPlayerCount(int n) {
    return '$n人';
  }

  @override
  String partySameScreen(int n) {
    return '$n人 · 同じ画面で';
  }

  @override
  String get partyOnlyMe => 'ひとりだけ';

  @override
  String partyKidsCount(int n) {
    return '$n人';
  }

  @override
  String partySeatsWithLevel(int n, String level) {
    return '$n人 · $level';
  }

  @override
  String partyGotThereFirst(String name) {
    return '$nameが先に着きました。もう一度やってみよう！';
  }

  @override
  String get playTimeRestTitle => '目を休めよう';

  @override
  String playTimeRestMessage(int minutes) {
    return '$minutes分間遊びました。\n遠くを見て、水を飲んで、のびをしよう！';
  }

  @override
  String get playTimeParentUnlock => 'おうちの方が解除';

  @override
  String commonTryAgainWithReason(String reason) {
    return '$reason、もう一度やってみよう！';
  }

  @override
  String get gameTictactoeName => '三目並べ';

  @override
  String get gameTictactoeTagline => '三つならべたら勝ち';

  @override
  String get gameTictactoePlayers => '1〜2人';

  @override
  String get gameTictactoeAge => '4歳〜';

  @override
  String get gameTictactoeRule1 => 'ふたりで交代しながら、3×3のマスに ○ と × を書いていきます。';

  @override
  String get gameTictactoeRule2 => 'たて・よこ・ななめのどれかで3つならんだら勝ち！';

  @override
  String get gameTictactoeRule3 => 'マスが全部うまっても、ならばなかったら引き分けです。';

  @override
  String get gameTictactoeRule4 => 'コツ：まん中のマスを先に取ると勝ちやすいよ。';

  @override
  String get gameGomokuName => '五目並べ';

  @override
  String get gameGomokuTagline => '五つならべたら勝ち';

  @override
  String get gameGomokuPlayers => '1〜2人';

  @override
  String get gameGomokuAge => '5歳〜';

  @override
  String get gameGomokuRule1 => '黒からスタート。ふたりで交代しながら、線の交わるところに石を置きます。';

  @override
  String get gameGomokuRule2 => 'たて・よこ・ななめのどれかで5つならんだら勝ち！';

  @override
  String get gameGomokuRule3 => '盤面を長おしすると置く場所を確認できます。指をはなすと石が置かれます。';

  @override
  String get gameGomokuRule4 => '自分の石をのばしながら、相手の並びをふさぐのがコツだよ。';

  @override
  String get gameGomokuRule5 => '小さい子は9×9の小さい盤から始めてもいいよ。';

  @override
  String get gameWeiqiName => '囲碁';

  @override
  String get gameWeiqiTagline => '地を囲んで石を取ろう';

  @override
  String get gameWeiqiPlayers => '1〜2人';

  @override
  String get gameWeiqiAge => '6歳〜';

  @override
  String get gameWeiqiRule1 => '黒からスタート。交差点に交代で石を置きます。置いた石は動かせません。';

  @override
  String get gameWeiqiRule2 => '石の上下左右につながった空点を「ダメ」といいます。相手の石のダメを全部ふさぐと取れます！';

  @override
  String get gameWeiqiRule3 => 'ダメがなくなる場所には置けません（自殺手）。ただし相手の石を取れるときは置けます。';

  @override
  String get gameWeiqiRule4 =>
      'コウのルール：相手に石を取られた直後、同じ場所にすぐ取り返すことはできません。先に別の場所へ打ちましょう。';

  @override
  String get gameWeiqiRule5 =>
      '打つところがないときは「パス」を押します。ふたり続けてパスすると終局。石と囲んだ空点が多い方が勝ち！';

  @override
  String get gameWeiqiRule6 =>
      '盤の上の「ダメ」スイッチをオンにすると、石の集まりの残りのダメが見られます（赤は残り1つ、取られそうなので注意！）。';

  @override
  String get gameWeiqiRule7 => '小さい子は9×9の小さい盤から始めてもいいよ。';

  @override
  String get gameXiangqiName => '中国象棋';

  @override
  String get gameXiangqiTagline => '川をはさんで大決戦';

  @override
  String get gameXiangqiPlayers => '1〜2人';

  @override
  String get gameXiangqiAge => '6歳〜';

  @override
  String get gameXiangqiRule1 => '赤からスタート。交代で1つずつ動かし、相手の将/帥を追いこんで動けなくしたら勝ち。';

  @override
  String get gameXiangqiRule2 =>
      '車はまっすぐ何マスでも進めます。馬は「日」の字に動き、足をふさがれる（馬脚）と進めません。';

  @override
  String get gameXiangqiRule3 =>
      '象/相は「田」の字に2マス動きます。田の中心に石があると進めず、川を渡ることもできません。';

  @override
  String get gameXiangqiRule4 =>
      '仕/士は九宮の中でななめに1マス。将/帥は九宮の中でまっすぐ1マス。ふたりの将/帥は向かい合わせにできません。';

  @override
  String get gameXiangqiRule5 => '砲は車と同じように動きますが、相手を取るときは石を1つだけ飛びこえて取ります。';

  @override
  String get gameXiangqiRule6 => '兵/卒は前にしか進めません。川を渡ると左右にも進めますが、後ろには戻れません。';

  @override
  String get gameXiangqiRule7 => '自分の石をタップすると、緑の点が動ける場所、赤い輪が取れる相手です。';

  @override
  String get gameJungleName => 'ジャングルチェス';

  @override
  String get gameJungleTagline => 'ゾウとネズミ、強いのはどっち？';

  @override
  String get gameJunglePlayers => '1〜2人';

  @override
  String get gameJungleAge => '5歳〜';

  @override
  String get gameJungleRule1 =>
      'どうぶつには強さの数字があります：ゾウ8 > ライオン7 > トラ6 > ヒョウ5 > オオカミ4 > イヌ3 > ネコ2 > ネズミ1。';

  @override
  String get gameJungleRule2 => '1回に1マス、上下左右に動きます。数字が同じか小さいどうぶつを取れます。';

  @override
  String get gameJungleRule3 => '小さなネズミはゾウの鼻に入りこんで食べられますが、ゾウはネズミを食べられません！';

  @override
  String get gameJungleRule4 =>
      '泳げるのはネズミだけ。ライオンとトラは川を飛びこせますが、川にネズミがいると飛びこせません。';

  @override
  String get gameJungleRule5 => '相手の巣の前のワナに落ちたどうぶつは、だれでも食べられます。';

  @override
  String get gameJungleRule6 => '相手の巣に飛びこんだら勝ち！';

  @override
  String get gameJunqiName => '陸軍棋';

  @override
  String get gameJunqiTagline => 'めくって取って、軍旗を運ぼう';

  @override
  String get gameJunqiPlayers => '1〜2人';

  @override
  String get gameJunqiAge => '7歳〜';

  @override
  String get gameJunqiRule1 => '最初は全部の駒がうら返し。最初にめくった駒の色があなたの陣営になります。';

  @override
  String get gameJunqiRule2 => '自分の番では、駒を1つめくるか、自分の駒を1つ動かします。';

  @override
  String get gameJunqiRule3 =>
      '階級が上の駒が下の駒を取ります：司令 > 軍長 > 師長 > 旅長 > 団長 > 営長 > 連長 > 排長 > 工兵。同じ階級なら両方消えます。';

  @override
  String get gameJunqiRule4 =>
      '爆弾はふれた駒を道づれに消します。地雷と軍旗は動けません。地雷はふれた駒を爆発させ、工兵だけが取りのぞけます。';

  @override
  String get gameJunqiRule5 => '白黒しま模様の道は鉄道です。鉄道の上では遠くまで一度に動け、工兵は曲がることもできます。';

  @override
  String get gameJunqiRule6 => '丸は行営（陣地）で、中にいる駒は取られません。相手の軍旗を運び出したら勝ち！';

  @override
  String get gameCheckersName => '中国跳棋';

  @override
  String get gameCheckersTagline => 'ビー玉をぴょんぴょんゴールへ';

  @override
  String get gameCheckersPlayers => '2〜6人';

  @override
  String get gameCheckersAge => '5歳〜';

  @override
  String get gameCheckersRule1 => 'ひとり10個のビー玉を持ち、むかい側の三角形の陣地に全部運べたら完成です。';

  @override
  String get gameCheckersRule2 => 'ビー玉はとなりの空いた穴へ1歩ずつ進めます。';

  @override
  String get gameCheckersRule3 => 'となりのビー玉のすぐ先が空いた穴なら、飛びこえられます！';

  @override
  String get gameCheckersRule4 => '飛びこえたあとも続けて飛べます。1回で何回も飛べるよ。';

  @override
  String get gameCheckersRule5 => 'むかい側の陣地を先にいっぱいにした人の勝ち！';

  @override
  String get gameCheckersRule6 => 'まちがえたら「待った」ボタンで1手戻せます。';

  @override
  String get gameLudoName => 'すごろく';

  @override
  String get gameLudoTagline => 'サイコロをふって、出発！';

  @override
  String get gameLudoPlayers => '2〜4人';

  @override
  String get gameLudoAge => '4歳〜';

  @override
  String get gameLudoRule1 =>
      'サイコロをタップしてふります。1・3・6で飛行機が滑走路へ、5ならコースへ直接出発。出発したら次の番で動きます。6が3回続くとペナルティで、いちばん進んだ飛行機が格納庫にもどります。';

  @override
  String get gameLudoRule2 => '6を出すと（出発のときも）もう一度ふれます。でも6が3回続くとダメ！';

  @override
  String get gameLudoRule3 => '飛行機は出た目の数だけ1マスずつ進みます。自分の色のマスに止まると、さらに4マス進めます。';

  @override
  String get gameLudoRule4 => '小さな飛行機のマスに止まると、点線にそって一気に飛べます！';

  @override
  String get gameLudoRule5 => 'ほかの人の飛行機のマスに止まると、その飛行機を空港にもどします。';

  @override
  String get gameLudoRule6 => '自分の色の滑走路に入ったら、ちょうどの目でまん中に着きます。多すぎると戻ります。';

  @override
  String get gameLudoRule7 => '飛行機が全部家に着いたら勝ち！';

  @override
  String get gameSnakeName => 'スネーク';

  @override
  String get gameSnakeTagline => 'フルーツを食べて長くなろう';

  @override
  String get gameSnakePlayers => '1人';

  @override
  String get gameSnakeAge => '5歳〜';

  @override
  String get gameSnakeRule1 => 'スタート時はヘビが待っています。盤面を指でスライドするか、矢印キーで出発します。';

  @override
  String get gameSnakeRule2 => 'フルーツを食べるとヘビが長くなって、10ポイントもらえます。';

  @override
  String get gameSnakeRule3 => 'フルーツを5個食べるごとに金色のスターが出ます。取ると50ポイント！';

  @override
  String get gameSnakeRule4 => '壁（「すりぬけ」を選べば大丈夫）と自分の体にぶつからないようにね。';

  @override
  String get gameSnakeRule5 => 'ヘビが長くなるほど速くなります。がんばってハイスコアをめざそう！';

  @override
  String get gameReversiName => 'リバーシ';

  @override
  String get gameReversiTagline => 'はさんでひっくり返そう';

  @override
  String get gameReversiPlayers => '1〜2人';

  @override
  String get gameReversiAge => '6歳〜';

  @override
  String get gameReversiRule1 => '黒からスタート。打つときは、相手の石を自分の石ではさむように置きます。';

  @override
  String get gameReversiRule2 => 'はさまれた相手の石は、ぜんぶ自分の色にひっくり返ります！';

  @override
  String get gameReversiRule3 => 'よこ・たて・ななめ、どこでもはさめます。1手でたくさん返せることも。';

  @override
  String get gameReversiRule4 => '白い小さな点が打てる場所です。打てる場所がないときは自動でパスになります。';

  @override
  String get gameReversiRule5 =>
      '盤がいっぱいになるか、だれも打てなくなったら、石が多い方の勝ち。四すみがとっても大事だよ！';

  @override
  String get gameConnect4Name => 'コネクトフォー';

  @override
  String get gameConnect4Tagline => 'おとして4つならべよう';

  @override
  String get gameConnect4Players => '1〜2人';

  @override
  String get gameConnect4Age => '4歳〜';

  @override
  String get gameConnect4Rule1 => '交代で1列に駒を落とします。駒はいちばん下の空いたところまで落ちます。';

  @override
  String get gameConnect4Rule2 => 'たて・よこ・ななめのどれかで4つならべたら勝ち！';

  @override
  String get gameConnect4Rule3 => '長おしすると落ちる場所を確認できます。指をはなすと落ちます。';

  @override
  String get gameConnect4Rule4 => '相手の並びをふさぐのを忘れずにね！';

  @override
  String get gameMerge2048Name => '2048';

  @override
  String get gameMerge2048Tagline => 'スライドして2048をめざそう';

  @override
  String get gameMerge2048Players => '1人';

  @override
  String get gameMerge2048Age => '6歳〜';

  @override
  String get gameMerge2048Rule1 => '上下左右にスライドすると、数字のタイルがみんなその向きに動きます。';

  @override
  String get gameMerge2048Rule2 => '同じ数字がぶつかると1つに合体して大きくなります（2+2=4、4+4=8…）。';

  @override
  String get gameMerge2048Rule3 => 'スライドするたびに、空いたところへ新しい2か4が出てきます。';

  @override
  String get gameMerge2048Rule4 => '2048を作れたら勝ち！そのあとももっと高いスコアをめざせます。';

  @override
  String get gameMerge2048Rule5 => 'マスがいっぱいで、合体できるタイルがなくなったらゲーム終了です。';

  @override
  String get gameMerge2048Rule6 => 'まちがった向きに動かしたら、右上の「待った」ボタンで1手戻せます。';

  @override
  String get gameSudokuName => '数独';

  @override
  String get gameSudokuTagline => '1から9、かぶらないように';

  @override
  String get gameSudokuPlayers => '1人';

  @override
  String get gameSudokuAge => '7歳〜';

  @override
  String get gameSudokuRule1 =>
      '空いたマスに1〜9を入れて、どのよこ1列・たて1列・太線の3×3ブロックの中でも数字がかぶらないようにします。';

  @override
  String get gameSudokuRule2 => '空いたマスをタップしてから下の数字をタップで入力。同じ数字をもう一度タップすると消せます。';

  @override
  String get gameSudokuRule3 => '同じ数字がかぶると赤くなって、見なおすおしらせをしてくれます。';

  @override
  String get gameSudokuRule4 => 'えんぴつボタンでメモに切りかえて、マスに小さな候補の数字を書けます。';

  @override
  String get gameSudokuRule5 => 'どうしてもわからないときは電球ボタンでヒント。でもスターが1つへります。';

  @override
  String get gameSudokuRule6 => 'まちがえてもだいじょうぶ。「待った」ボタンでいつでも1手戻せます。';

  @override
  String get gamePusherName => 'コインプッシャー';

  @override
  String get gamePusherTagline => 'コインを押し出して大当たり';

  @override
  String get gamePusherPlayers => '1人';

  @override
  String get gamePusherAge => '4歳〜';

  @override
  String get gamePusherRule1 => '盤面を指でドラッグして狙いを決め、指をはなす（または「投入」をタップ）とコインが落ちます。';

  @override
  String get gamePusherRule2 =>
      '押し板の動きを見て、コインの山の後ろに落とそう。支えをなくした上のコインは下の段へ落ちます。';

  @override
  String get gamePusherRule3 => 'ふちから押し出されてトレイに落ちたコインはあなたのもの！もらったコインでまた遊べます。';

  @override
  String get gamePusherRule4 => '金貨は3枚分、ピンクの宝石は5枚分。どんどん押し出そう！';

  @override
  String get gamePusherRule5 => '横のすき間に入ったコインは戻ってきません。前のトレイに落ちた分だけが手に入ります。';

  @override
  String get gamePusherRule6 => 'アーケードモードは時間制限なし。好きなときに精算できます。チャレンジモードは90秒です。';

  @override
  String get gamePusherRule7 =>
      'コインがなくなったときや投入をやめたときは、押し板がいったん戻り、コインが落ち着いてから収穫を数えます。';

  @override
  String get gameDanzhuName => 'パチンコ';

  @override
  String get gameDanzhuTagline => '引いて打って、賞品をゲット';

  @override
  String get gameDanzhuPlayers => '1人';

  @override
  String get gameDanzhuAge => '5歳〜';

  @override
  String get gameDanzhuRule1 =>
      'まず +1・+5・+10 をタップして、玉を5個以上入れます。始める前に「返却」でいつでも取り出せます。';

  @override
  String get gameDanzhuRule2 => '「スタート」をタップすると、今回のラッキー倍率を抽選。同じ色の賞穴がぜんぶ光ります。';

  @override
  String get gameDanzhuRule3 => '右のレバーを下に引く（またはタップ）と力がたまります。はなすと鉄球がピンの中へ発射！';

  @override
  String get gameDanzhuRule4 =>
      '光っている賞穴に入ると、「入れた数 × 倍率」の玉がもらえて、ラッキーポイントカードが出てくることもあります。';

  @override
  String get gameDanzhuRule5 =>
      'いつでも下の「精算」をタップすると、今回の収穫とスター評価が見られます。途中でやめても自動で保存されます。';

  @override
  String get gameTictactoeTeamCross => 'バツチーム';

  @override
  String get gameTictactoeTeamCircle => 'マルチーム';

  @override
  String get gameTictactoeLineReason => '3つならんだ';

  @override
  String get gameTictactoeBoardFullReason => '盤がいっぱいだよ';

  @override
  String get gameGomokuBlack => '黒';

  @override
  String get gameGomokuWhite => '白';

  @override
  String get gameGomokuFiveInRowReason => '五つならんだ';

  @override
  String get gameGomokuBoardFullReason => '盤がいっぱいだよ';

  @override
  String get gameGomokuBoardSize => '盤の大きさ';

  @override
  String get gameGomokuSizeSmall => '小 9×9';

  @override
  String get gameGomokuSizeMedium => '中 13×13';

  @override
  String get gameGomokuSizeLarge => '大 15×15';

  @override
  String get gameWeiqiBlack => '黒';

  @override
  String get gameWeiqiWhite => '白';

  @override
  String gameWeiqiScore(String black, String white) {
    return '黒 $black目 · 白 $white目';
  }

  @override
  String get gameWeiqiBoardSize => '盤の大きさ';

  @override
  String get gameWeiqiSizeSmall => '小 9×9';

  @override
  String get gameWeiqiSizeMedium => '中 13×13';

  @override
  String get gameWeiqiSizeStandard => '標準 19×19';

  @override
  String get gameWeiqiLibertiesTitle => 'ダメを表示';

  @override
  String get gameWeiqiLibertiesOff => 'オフ';

  @override
  String get gameWeiqiLibertiesOn => 'オン';

  @override
  String get gameWeiqiLibertiesShort => 'ダメ';

  @override
  String get gameWeiqiSwitchOn => 'オン';

  @override
  String get gameWeiqiSwitchOff => 'オフ';

  @override
  String get gameWeiqiPass => 'パス';

  @override
  String get gameWeiqiHintPass => 'ヒント：パスしよう';

  @override
  String get gameWeiqiBothPass => '双方パス。数えて勝負！';

  @override
  String get gameWeiqiPassBlack => '黒がパス';

  @override
  String get gameWeiqiPassWhite => '白がパス';

  @override
  String gameWeiqiCaptureFlash(int n) {
    return '$n子取った！';
  }

  @override
  String gameWeiqiCapturesLabel(int n) {
    return '取った $n';
  }

  @override
  String gameWeiqiKomi(String komi) {
    return '白に $komi目おまけ';
  }

  @override
  String get gameWeiqiKoWarning => 'コウ！すぐには取り返せません。';

  @override
  String get gameWeiqiSuicideWarning => 'ここはダメがないよ。別の場所に打とう！';

  @override
  String get gameXiangqiRed => '赤';

  @override
  String get gameXiangqiBlack => '黒';

  @override
  String get gameXiangqiCheckmateReason => '相手を詰ませた';

  @override
  String get gameXiangqiStalemateReason => '相手が動けない（困窮）';

  @override
  String get gameXiangqiRepetitionReason => '同じ局面が3回出た';

  @override
  String get gameXiangqiQuietReason => '60手のあいだ駒を取らなかった';

  @override
  String get gameXiangqiCheck => '王手！';

  @override
  String gameReversiBlackScore(int n) {
    return '黒 $n';
  }

  @override
  String gameReversiWhiteScore(int n) {
    return '白 $n';
  }

  @override
  String gameReversiScore(String black, String white) {
    return '$black 対 $white';
  }

  @override
  String get gameReversiSkipWhite => '白は打てません。パス！';

  @override
  String get gameReversiSkipBlack => '黒は打てません。パス！';

  @override
  String get gameConnect4Red => '赤';

  @override
  String get gameConnect4Yellow => '黄';

  @override
  String get gameConnect4LineReason => '4つならんだ';

  @override
  String get gameConnect4BoardFullReason => 'マスがいっぱいだよ';

  @override
  String get gameJungleSideRed => '赤チーム';

  @override
  String get gameJungleSideBlue => '青チーム';

  @override
  String get gameJungleWinDen => '相手の巣に飛びこんだ';

  @override
  String get gameJungleWinNoMoves => '相手が動けなくなった';

  @override
  String get gameJungleDrawQuiet => '50手のあいだ駒を取らなかった';

  @override
  String get gameJungleMouseEatsElephant => 'ネズミがゾウを食べた！';

  @override
  String get gameJungleLionJumpsRiver => 'ライオンが川を飛びこえた！';

  @override
  String get gameJungleTigerJumpsRiver => 'トラが川を飛びこえた！';

  @override
  String get gameJunqiSideRed => '赤';

  @override
  String get gameJunqiSideBlue => '青';

  @override
  String get gameJunqiFirstMover => '先手';

  @override
  String get gameJunqiSecondMover => '後手';

  @override
  String get gameJunqiWinFlag => '相手の軍旗を運び出した';

  @override
  String get gameJunqiWinNoMoves => '相手に動ける駒がない';

  @override
  String get gameJunqiDrawQuiet => '40手のあいだ駒を取らなかった';

  @override
  String get gameJunqiFlashTrade => 'ふたりとも消えた！';

  @override
  String get gameJunqiFlashBomb => 'ドカン！';

  @override
  String get gameJunqiFlashMine => '地雷をふんだ！';

  @override
  String get gameJunqiFlashDig => '工兵が地雷をとった！';

  @override
  String get gameJunqiFlashFlag => '軍旗を取った！';

  @override
  String get gameCheckersCampRed => '赤';

  @override
  String get gameCheckersCampYellow => '黄';

  @override
  String get gameCheckersCampGreen => '緑';

  @override
  String get gameCheckersCampBlue => '青';

  @override
  String get gameCheckersCampPurple => '紫';

  @override
  String get gameCheckersCampOrange => 'オレンジ';

  @override
  String get gameCheckersWinAllHome => 'ビー玉がぜんぶむかいの陣地に入った';

  @override
  String get gameCheckersWinFarthest => 'いちばん遠くまで進んだ';

  @override
  String get gameLudoColorRed => '赤';

  @override
  String get gameLudoColorYellow => '黄';

  @override
  String get gameLudoColorBlue => '青';

  @override
  String get gameLudoColorGreen => '緑';

  @override
  String get gameLudoProgressRestored => '前回の続きから再開しました';

  @override
  String get gameLudoWinAllHome => '飛行機がぜんぶ無事に家へ着いた';

  @override
  String get gameLudoTripleSix => '6が3回！格納庫にもどります';

  @override
  String get gameLudoNoMoves => '動ける飛行機がない';

  @override
  String get gameLudoTakeoff => '出発！';

  @override
  String get gameLudoJump => 'ジャンプ！';

  @override
  String get gameLudoFly => '飛んだ！';

  @override
  String get gameLudoHome => 'ゴール！';

  @override
  String get gameLudoBomb => '空爆！相手を家へかえそう！';

  @override
  String get gameLudoCrash => 'ぶつかった！';

  @override
  String get gameLudoPlanesTitle => 'ひとり何機？';

  @override
  String get gameLudoPlanesTwo => '2機（はやい）';

  @override
  String get gameLudoPlanesFour => '4機（ふつう）';

  @override
  String gameLudoComputerRolling(String color) {
    return '$colorのコンピューターがサイコロをふっています…';
  }

  @override
  String gameLudoComputerThinking(String color) {
    return '$colorのコンピューターが考え中…';
  }

  @override
  String get gameLudoTapDice => 'サイコロをタップ！';

  @override
  String get gameLudoNeedTakeoffRoll => '1・3・5・6を出すと出発できるよ';

  @override
  String get gameLudoTapPlane => '光っている飛行機をタップ';

  @override
  String get gameSnakeSpeedTitle => '速さ';

  @override
  String get gameSnakeSpeedSlow => 'のろのろ 🐢';

  @override
  String get gameSnakeSpeedNormal => 'ふつう';

  @override
  String get gameSnakeSpeedFast => 'すごく速い ⚡';

  @override
  String get gameSnakeWallTitle => '壁';

  @override
  String get gameSnakeWallSolid => '壁にぶつかると終わり';

  @override
  String get gameSnakeWallWrap => '壁をすりぬける';

  @override
  String get gameSnakeControlsTitle => '操作';

  @override
  String get gameSnakeControlsBoth => '矢印パッド＋スワイプ';

  @override
  String get gameSnakeControlsSwipe => 'スワイプだけ';

  @override
  String get gameSnakeSpeedLabelSlow => 'ゆっくり';

  @override
  String get gameSnakeSpeedLabelFast => 'はやい';

  @override
  String get gameSnakeSpeedLabelStandard => 'ふつう';

  @override
  String gameSnakeModeClassic(String speed) {
    return 'クラシック · $speed';
  }

  @override
  String gameSnakeModeWrap(String speed) {
    return 'すりぬけ · $speed';
  }

  @override
  String gameSnakeSummary(int fruit, int length) {
    return 'フルーツ $fruit · 長さ $length';
  }

  @override
  String get gameSnakeWinTitle => 'すごい！';

  @override
  String get gameSnakeCrashTitle => 'ぶつかった！';

  @override
  String get gameSnakeWinMessage => 'ヘビがおなかいっぱいだよ';

  @override
  String get gameSnakeLoseMessage => 'もう一度、フルーツをたくさん食べよう';

  @override
  String get gameSnakePaused => '一時停止 · タップで続ける';

  @override
  String get gameSnakeGo => 'スタート！';

  @override
  String get gameSnakeReadyHint => '方向キーかスワイプでスタート';

  @override
  String get gameMerge2048BoardTitle => '盤';

  @override
  String get gameMerge2048SizeClassic => 'クラシック 4×4';

  @override
  String get gameMerge2048SizeRelaxed => 'のんびり 5×5';

  @override
  String gameMerge2048Summary(int tile) {
    return 'いちばん大きいタイル $tile';
  }

  @override
  String get gameMerge2048WinTitle => '2048達成！';

  @override
  String get gameMerge2048GreatTitle => 'すごい！';

  @override
  String get gameMerge2048NoSpaceTitle => '空きがないよ';

  @override
  String get gameMerge2048WinMessage => '2048を作ったよ。すばらしい！';

  @override
  String get gameMerge2048LoseMessage => 'もう一局やって、もっと大きい数字を作ろう';

  @override
  String get gameMerge2048KeepGoing => 'このまま続ける';

  @override
  String get gameMerge2048Footer => '盤をスライドすると、同じ数字が合体します';

  @override
  String get gameSudokuLevelEasy => 'かんたん';

  @override
  String get gameSudokuLevelNormal => 'ふつう';

  @override
  String get gameSudokuLevelHard => 'チャレンジ';

  @override
  String get gameSudokuSummaryNoHints => 'ヒントなしでクリア';

  @override
  String gameSudokuSummaryHints(int hints) {
    return 'ヒントを$hints回使った';
  }

  @override
  String get gameSudokuWinTitle => 'とけた！';

  @override
  String get gameSudokuWinMessageNoHints => 'ヒントを一度も使わなかったね。すごい！';

  @override
  String gameSudokuWinMessageHints(int hints) {
    return 'ヒントを$hints回使ったよ。次はヒントなしでやってみよう';
  }

  @override
  String get gamePusherSetupModeTitle => '遊び方';

  @override
  String get gamePusherModeEndlessChoice => 'アーケード · 時間無制限';

  @override
  String get gamePusherModeTimedChoice => '90秒チャレンジ';

  @override
  String get gamePusherSetupCoinsTitle => 'はじめのコイン';

  @override
  String get gamePusherCoins20 => '20枚';

  @override
  String get gamePusherCoins30 => '30枚';

  @override
  String get gamePusherCoins40 => '40枚';

  @override
  String get gamePusherSetupSpeedTitle => '押し板の速さ';

  @override
  String get gamePusherSpeedSlow => 'ゆっくり押す 🐢';

  @override
  String get gamePusherSpeedNormal => 'ふつう';

  @override
  String get gamePusherSpeedFast => 'すごく速い ⚡';

  @override
  String get gamePusherModeTimed => '90秒チャレンジ';

  @override
  String get gamePusherModeArcade => 'アーケードモード';

  @override
  String gamePusherSummary(int gems, int lost) {
    return '宝石 $gems · 回収 $lost';
  }

  @override
  String get gamePusherResultTimeUp => 'チャレンジクリア';

  @override
  String get gamePusherResultOutOfCoins => 'コインがなくなった！';

  @override
  String get gamePusherResultGain => '今回の収穫';

  @override
  String gamePusherResultMessage(int score) {
    return '$score枚のコインを集めたよ。いい場所を見つけてまた遊ぼう！';
  }

  @override
  String get gamePusherLabelWon => '獲得';

  @override
  String get gamePusherLabelGems => '宝石';

  @override
  String get gamePusherLabelRecycled => '回収';

  @override
  String gamePusherChipHeld(int n) {
    return '手持ち $n';
  }

  @override
  String gamePusherChipWon(int n) {
    return '獲得 $n';
  }

  @override
  String get gamePusherChipPaused => '一時停止';

  @override
  String get gamePusherChipSettling => 'コインを待ってるよ…';

  @override
  String gamePusherChipTime(int n) {
    return '時間 $n';
  }

  @override
  String gamePusherChipBest(int n) {
    return 'ベスト $n';
  }

  @override
  String get gamePusherHintPaused => '再生ボタンで続けるよ';

  @override
  String get gamePusherHintSettling => '押し板が戻っています。もうすぐ精算します。';

  @override
  String get gamePusherHintAim => 'ドラッグで狙う · はなして投入 · 横のすき間は戻りません';

  @override
  String get gamePusherButtonDrop => '投入！';

  @override
  String get gamePusherButtonWaiting => '待ってるよ';

  @override
  String get gamePusherButtonCollect => '精算';

  @override
  String get gamePusherTrayLabel => '前のトレイに落ちた分がもらえるよ';

  @override
  String gameDanzhuModeRounds(int n) {
    return '全$nラウンド';
  }

  @override
  String gameDanzhuSummary(int cards, int remaining) {
    return 'ポイントカード $cards · 残りの玉 $remaining';
  }

  @override
  String get gameDanzhuResultOutOfBeads => '玉がなくなった！';

  @override
  String get gameDanzhuResultGain => '今回の収穫';

  @override
  String gameDanzhuResultMessage(int score, int cards) {
    return '$score個の玉と、ポイントカード$cards枚をゲットしたよ！';
  }

  @override
  String get gameDanzhuLabelWon => '獲得';

  @override
  String get gameDanzhuLabelCards => 'ポイントカード';

  @override
  String get gameDanzhuLabelRemaining => '残りの玉';

  @override
  String get gameDanzhuBadgeEmpty => '玉がないよ';

  @override
  String get gameDanzhuBadgeInsert => '玉を入れる';

  @override
  String get gameDanzhuBadgeWeakPull => 'もっと引いて';

  @override
  String get gameDanzhuBadgeLocked => '倍率ロック中';

  @override
  String get gameDanzhuBadgeRunning => '回転中';

  @override
  String get gameDanzhuBadgeReturning => '回収中';

  @override
  String get gameDanzhuLabelSettling => '精算中';

  @override
  String get gameDanzhuBadgeDone => '完了';

  @override
  String gameDanzhuStatusEmpty(int n) {
    return '玉が$n個以上必要です。「精算」を押すか、やり直してね！';
  }

  @override
  String gameDanzhuStatusInsert(int n) {
    return '玉を$n個以上入れて、「スタート」でラッキー倍率を抽選しよう！';
  }

  @override
  String get gameDanzhuStatusWeakPull => '力がちょっと弱かったね。もっと下まで引いてみよう！';

  @override
  String get gameDanzhuStatusLocked => 'ラッキー倍率が決まったよ。レバーを下に引いて発射！';

  @override
  String get gameDanzhuStatusLaunching => 'いけー！';

  @override
  String get gameDanzhuStatusReturning => '玉が発射口へもどっています…';

  @override
  String gameDanzhuStatusWin(int n) {
    return 'やったね！$n個の玉をゲット！';
  }

  @override
  String get gameDanzhuStatusLose => 'おしい！次はきっと当たるよ！';

  @override
  String get gameDanzhuStatusComplete => 'ラウンドクリア。「もう一局」で続けて遊べるよ！';

  @override
  String get gameDanzhuStatusCompleteEmpty => '玉がなくなったよ。「精算」を押して成績を見てみよう！';

  @override
  String gameDanzhuChipWon(int n) {
    return '獲得 $n';
  }

  @override
  String gameDanzhuChipBest(int n) {
    return 'ベスト $n';
  }

  @override
  String get gameDanzhuButtonCashOut => '精算';

  @override
  String get gameDanzhuPanelField => 'プレイ場';

  @override
  String get gameDanzhuPanelInsert => '投 玉 口';

  @override
  String get gameDanzhuPanelLever => 'レ バ ー';

  @override
  String get gameDanzhuButtonStart => 'スタート';

  @override
  String get gameDanzhuWinFlash => '当たり！';

  @override
  String gameDanzhuCardsPill(int n) {
    return 'カード $n';
  }

  @override
  String get gameDanzhuMultiplierUndecided => '倍率はまだ';

  @override
  String gameDanzhuMultiplierValue(int n) {
    return '$n倍';
  }

  @override
  String gameDanzhuGateLabel(int n) {
    return '$n倍の賞穴';
  }

  @override
  String gameDanzhuGateLit(int n) {
    return '$n倍の賞穴、点灯中';
  }

  @override
  String gameDanzhuGateSelected(int n) {
    return '$n倍の賞穴、今回の倍率';
  }

  @override
  String get gameDanzhuBeadUnit => '個';

  @override
  String get gameDanzhuButtonRefund => '返却';

  @override
  String get gameDanzhuPlungerSemantics => 'バネのレバーを下に引いて発射します';

  @override
  String get gameDanzhuPlungerDisabled => 'レバーは使えません';

  @override
  String get gameDanzhuPlungerHint => 'タップですばやく発射、下に引くと力をためます';

  @override
  String get gameDanzhuLeverLocked => 'ロック中';

  @override
  String get gameDanzhuLeverPullMe => '引いてね';

  @override
  String gameDanzhuTraySemantics(int beads, int cards) {
    return '賞品トレイ、賞品の玉 $beads個、ポイントカード $cards枚';
  }

  @override
  String get gameDanzhuTrayBeadsLabel => '出 玉 口';

  @override
  String gameDanzhuTrayBeadsCount(int n) {
    return '賞品の玉 $n';
  }

  @override
  String get gameDanzhuTrayCardsLabel => '出 カ ー ド 口';

  @override
  String get gameDanzhuCardFace => 'ラッキーカード';

  @override
  String get gameDanzhuCardCollectSemantics => 'ポイントカードが出てきました。タップして集めよう';

  @override
  String get gameDanzhuPayoutMouth => '賞品の玉の出口';

  @override
  String get gameDanzhuPhaseInserting => '玉を入れる';

  @override
  String get gameDanzhuPhaseArmed => 'レバーを引く';

  @override
  String get gameDanzhuPhaseLaunching => '玉が飛んでいる';

  @override
  String get gameDanzhuPhaseReturning => '出口へもどる';

  @override
  String get gameDanzhuPhasePayout => '賞品を出している';

  @override
  String get gameDanzhuPhaseComplete => 'ラウンドクリア';

  @override
  String get gameDanzhuActionReleaseLever => 'はなしてね';

  @override
  String get gameDanzhuActionWait => '結果を待っています';

  @override
  String get gameDanzhuActionPayout => '賞品を出しています';

  @override
  String get parentsTitle => '保護者センター';

  @override
  String get parentsSoundSection => '音とふるえ';

  @override
  String get parentsSoundEffects => 'ゲームの音';

  @override
  String get parentsBackgroundMusic => 'BGM';

  @override
  String get parentsHaptics => 'ふるえ（ハプティクス）';

  @override
  String get parentsVolumeLabel => 'アプリの音量';

  @override
  String get parentsEyeBreakTitle => '目の休憩のおしらせ';

  @override
  String get parentsEyeBreakDescription =>
      '設定した時間まで遊ぶと、休憩をおしらせします。続けるにはおうちの方の解除が必要です。';

  @override
  String get parentsEyeBreakOff => 'オフ';

  @override
  String parentsEyeBreakMinutes(int n) {
    return '$n分';
  }

  @override
  String get parentsGameTimeTitle => 'ゲーム時間';

  @override
  String get parentsPrivacyTitle => 'プライバシーと安全';

  @override
  String get parentsPrivacyOffline => '完全にオフラインで動きます。ネットもアカウントもいりません。';

  @override
  String get parentsPrivacyNoData => '個人情報や利用データは一切集めず、送信しません。';

  @override
  String get parentsPrivacyNoAds => '広告・課金・外部リンクはありません。';

  @override
  String get parentsPrivacyLocalRecords => 'ゲーム記録はこの端末だけに保存され、いつでも消せます。';

  @override
  String get parentsRecordsTitle => 'ゲームの記録';

  @override
  String parentsRecordsSummary(int stars, int rounds) {
    return 'これまでにスター$stars個、$rounds局の記録があります。';
  }

  @override
  String get parentsExportJson => 'JSONを書き出す';

  @override
  String get parentsImportJson => 'JSONを読みこむ';

  @override
  String get parentsClearAllRecords => '記録をすべて消す';

  @override
  String get parentsClearAllTitle => '記録をすべて消しますか？';

  @override
  String get parentsClearAllMessage => 'スター・ベスト記録・ゲーム時間がすべて消え、元にもどせません。';

  @override
  String get parentsClearConfirm => '消す';

  @override
  String get parentsPlayTimeZero => '0分';

  @override
  String get parentsPlayTimeUnderMinute => '1分未満';

  @override
  String parentsPlayTimeMinutes(int n) {
    return '$n分';
  }

  @override
  String parentsPlayTimeHours(int n) {
    return '$n時間';
  }

  @override
  String parentsPlayTimeHoursMinutes(int h, int m) {
    return '$h時間$m分';
  }

  @override
  String get parentsToday => '今日';

  @override
  String get parentsLast7Days => '過去7日間';

  @override
  String get parentsAllTime => '累計';

  @override
  String parentsPlayTimeTodayTotal(String today, String total) {
    return '今日 $today · 累計 $total';
  }

  @override
  String get parentsPlayTimeFootnote => 'ゲーム画面を開いている時間だけを数え、この端末に保存します。';

  @override
  String get parentsAppVersion => 'Funme v1.0.0';

  @override
  String recordsTitle(String name) {
    return '$nameの記録';
  }

  @override
  String recordsImportDone(int games, int rounds) {
    return '読みこみ完了：$games本のゲーム、$rounds局を追加しました。';
  }

  @override
  String recordsClearGameTitle(String name) {
    return '$nameの記録を消しますか？';
  }

  @override
  String get recordsClearGameMessage =>
      'このゲームのベストランキング・対局記録・スターが消えます。先にJSONでバックアップしておきましょう。';

  @override
  String get recordsClearConfirm => '消す';

  @override
  String get recordsSummaryPlays => '対局数';

  @override
  String get recordsSummaryReached => '達成';

  @override
  String get recordsSummaryWins => '勝ち';

  @override
  String get recordsSummaryBestStars => '最高スター';

  @override
  String get recordsSummaryBest => 'ベスト';

  @override
  String recordsTabBest(int count) {
    return 'ベスト10（$count）';
  }

  @override
  String recordsTabHistory(int count) {
    return '対局記録（$count）';
  }

  @override
  String get recordsEmptyBestTitle => 'まだベスト記録がないよ';

  @override
  String recordsEmptyBestSubtitleScore(String name) {
    return '$nameを1局遊んで、表彰台をめざそう！';
  }

  @override
  String recordsEmptyBestSubtitleWin(String name) {
    return '$nameを1局勝つと、表彰台にのぼれるよ！';
  }

  @override
  String get recordsPodiumTitle => '表彰台';

  @override
  String get recordsTop3Title => 'トップ3の詳細';

  @override
  String recordsRanksFromFourth(int end) {
    return '4位〜$end位';
  }

  @override
  String get recordsPodiumVacant => '空き';

  @override
  String get recordsEmptyHistoryTitle => 'まだ対局記録がないよ';

  @override
  String get recordsEmptyHistorySubtitle => '1局終わるごとに結果がこの端末に保存され、いつでも見かえせます。';

  @override
  String get recordsHistoryTitle => '対局の結果';

  @override
  String recordsHistoryCount(int n) {
    return '全$n局';
  }

  @override
  String recordsTopRank(int rank) {
    return '$rank位';
  }

  @override
  String recordsMetaTime(String time) {
    return 'タイム $time';
  }

  @override
  String get recordsExportTitle => 'JSON記録を書き出す';

  @override
  String recordsExportScopeSingle(String name) {
    return '$nameだけ';
  }

  @override
  String get recordsExportScopeAll => 'すべてのゲーム';

  @override
  String recordsChipGames(int n) {
    return '$n本';
  }

  @override
  String recordsChipBest(int n) {
    return 'ベスト$n件';
  }

  @override
  String recordsChipHistory(int n) {
    return '$n局の履歴';
  }

  @override
  String recordsExportSavedFile(String fileName) {
    return '$fileNameを保存しました';
  }

  @override
  String get recordsExportCancelled => '保存をやめました';

  @override
  String get recordsExportFailed => 'ファイルを保存できませんでした。「JSONをコピー」も使えます。';

  @override
  String get recordsExportCopied => 'JSONをクリップボードにコピーしました';

  @override
  String get recordsExportSaving => '保存中…';

  @override
  String get recordsExportSaveFile => 'ファイルに保存';

  @override
  String get recordsExportCopyJson => 'JSONをコピー';

  @override
  String get recordsImportTitle => 'JSON記録を読みこむ';

  @override
  String get recordsImportReading => '読みこみ中…';

  @override
  String get recordsImportPickFile => 'ファイルを選ぶ';

  @override
  String get recordsImportPaste => 'クリップボードから貼る';

  @override
  String recordsImportFileLoaded(String name) {
    return 'ファイルを読みこみました：$name';
  }

  @override
  String get recordsImportFileLoadedNoName => 'JSONファイルを読みこみました';

  @override
  String get recordsImportPickFailed => 'ファイルを開けませんでした。クリップボードから貼りつけできます。';

  @override
  String get recordsImportClipboardEmpty => 'クリップボードにテキストがありません。';

  @override
  String get recordsImportPasted => 'クリップボードから貼りつけました';

  @override
  String get recordsImportHint => '.jsonファイルを選ぶか、書き出したJSONをここに貼りつけてください…';

  @override
  String recordsImportScopeSingle(String name) {
    return '$nameだけ読みこむ';
  }

  @override
  String recordsImportScopeAll(int n) {
    return '$n本を全部読みこむ';
  }

  @override
  String get recordsImportModeTitle => '読みこみ方法';

  @override
  String get recordsImportModeMerge => 'まとめる（おすすめ）';

  @override
  String get recordsImportModeReplace => 'この端末の記録を置きかえる';

  @override
  String get recordsImportConfirm => '読みこむ';

  @override
  String recordsImportValidated(int games, int rounds, int bests) {
    return 'チェックOK · $games本のゲーム、$rounds局、ベスト$bests件';
  }

  @override
  String recordsImportIncluded(String names) {
    return '内容：$names';
  }

  @override
  String recordsImportMoreGames(String list, int total) {
    return '$listなど全$total本';
  }

  @override
  String get recordsNameSeparator => '、';

  @override
  String get recordsMetricScore => 'スコア';

  @override
  String get recordsMetricHarvest => '収穫';

  @override
  String get recordsMetricMarbles => '獲得した玉';

  @override
  String get recordsMetricTime => 'タイム';

  @override
  String get recordsMetricMoves => '手数';

  @override
  String get recordsUnitPoints => '点';

  @override
  String get recordsUnitCoins => '枚';

  @override
  String get recordsUnitMarbles => '個';

  @override
  String get recordsUnitSeconds => '秒';

  @override
  String get recordsUnitMoves => '手';

  @override
  String recordsPointsValue(int n) {
    return '$n点';
  }

  @override
  String recordsCoinsValue(int n) {
    return '$n枚';
  }

  @override
  String recordsMarblesValue(int n) {
    return '$n個';
  }

  @override
  String recordsSecondsValue(int n) {
    return '$n秒';
  }

  @override
  String recordsMovesValue(int n) {
    return '$n手';
  }

  @override
  String get recordsOutcomeReached => '達成';

  @override
  String get recordsOutcomeSettled => '精算';

  @override
  String get recordsJsonEmpty => 'JSONの中身が空です。';

  @override
  String get recordsJsonInvalid => 'JSONの形式が正しくありません。全部コピーできたか確認してください。';

  @override
  String get recordsJsonNotObject => 'JSONのいちばん外側はオブジェクトである必要があります。';

  @override
  String get recordsJsonForeign => 'これはFunmeの記録ファイルではありません。';

  @override
  String recordsJsonVersion(int version) {
    return 'この記録ファイルのバージョン（v$version）には対応していません。';
  }

  @override
  String get recordsJsonNoGames => 'ゲーム記録のデータが見つかりません。';

  @override
  String get recordsJsonNoRecords => 'このファイルには有効なゲーム記録がありませんでした。';

  @override
  String get recordsJsonNoCurrentGame => 'このファイルには今のゲームの記録が入っていません。';

  @override
  String get recordsFileSaved => 'JSONファイルを保存しました';

  @override
  String get recordsFileExportUnsupported =>
      'この環境ではファイル書き出しが使えません。「JSONをコピー」を使ってください。';

  @override
  String get recordsFileExportFailed => 'ファイルを書き出せませんでした。';

  @override
  String get recordsFileReadFailed => 'JSONファイルを読めませんでした。';

  @override
  String get recordsFileImportUnsupported =>
      'この環境ではファイル選択が使えません。「JSONを貼りつけ」を使ってください。';

  @override
  String get recordsFileImportFailed => 'ファイルを読みこめませんでした。';

  @override
  String get recordsFileDownloadStarted => 'JSONファイルのダウンロードを開始しました';

  @override
  String recordsFileBrowserExportFailed(String error) {
    return 'ブラウザでの書き出しに失敗しました：$error';
  }

  @override
  String get recordsFileBrowserReadFailed => 'ファイルの中身を読めませんでした。';

  @override
  String get recordsFileBrowserReadError => 'ファイルの読みこみ中にエラーが起きました。';

  @override
  String recordsFileBrowserPickFailed(String error) {
    return 'ブラウザでのファイル選択に失敗しました：$error';
  }

  @override
  String get artGalleryTitle => 'アート図鑑';

  @override
  String get artMascots => 'マスコット';

  @override
  String get artAnimals => 'どうぶつ';

  @override
  String get artGameIcons => 'ゲームアイコン';

  @override
  String get animalElephant => 'ゾウ';

  @override
  String get animalLion => 'ライオン';

  @override
  String get animalTiger => 'トラ';

  @override
  String get animalLeopard => 'ヒョウ';

  @override
  String get animalWolf => 'オオカミ';

  @override
  String get animalDog => 'イヌ';

  @override
  String get animalCat => 'ネコ';

  @override
  String get animalMouse => 'ネズミ';

  @override
  String get animalRabbit => 'ウサギ';

  @override
  String get animalPanda => 'パンダ';

  @override
  String get animalFrog => 'カエル';

  @override
  String get animalPig => 'ブタ';

  @override
  String get animalBear => 'クマ';

  @override
  String get animalChick => 'ヒヨコ';

  @override
  String get animalFox => 'キツネ';

  @override
  String get animalCow => 'ウシ';

  @override
  String get animalMonkey => 'サル';

  @override
  String get animalKoala => 'コアラ';

  @override
  String get animalPenguin => 'ペンギン';

  @override
  String get animalOwl => 'フクロウ';

  @override
  String get animalMole => 'モグラ';
}
