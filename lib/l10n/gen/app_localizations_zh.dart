// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '趣玩岛';

  @override
  String get homeGreetingLateNight => '夜深啦，早点睡哦';

  @override
  String get homeGreetingMorning => '早上好！今天玩什么呀？';

  @override
  String get homeGreetingNoon => '中午好！记得午休哦';

  @override
  String get homeGreetingAfternoon => '下午好！来挑战一下吧';

  @override
  String get homeGreetingEvening => '晚上好！再玩一局？';

  @override
  String get homeCategoryAll => '全部';

  @override
  String get categoryBoard => '棋类对战';

  @override
  String get categoryPuzzle => '益智烧脑';

  @override
  String get categoryArcade => '手速反应';

  @override
  String get commonStart => '开始游戏';

  @override
  String get commonCancel => '取消';

  @override
  String get commonGotIt => '知道啦';

  @override
  String get commonKeepPlaying => '继续玩';

  @override
  String get commonExit => '退出';

  @override
  String get commonRestart => '重新开始';

  @override
  String get commonHome => '回首页';

  @override
  String get commonPlayAgain => '再来一局';

  @override
  String get commonUndo => '悔棋';

  @override
  String get commonHint => '提示';

  @override
  String get commonThinking => '思考中…';

  @override
  String get commonComputer => '电脑';

  @override
  String get commonYou => '你';

  @override
  String commonPlayer(int n) {
    return '玩家$n';
  }

  @override
  String get commonDraw => '平局';

  @override
  String get commonDrawExclaim => '平局！';

  @override
  String get commonYouWin => '你赢啦！';

  @override
  String get commonSoClose => '差一点点！';

  @override
  String get commonTryAgain => '再试一次吧～';

  @override
  String commonWins(String name) {
    return '$name赢啦！';
  }

  @override
  String commonWinsReason(String name, String reason) {
    return '$name获胜 · $reason';
  }

  @override
  String commonWinsSimple(String name) {
    return '$name胜';
  }

  @override
  String commonThinkingRole(String role) {
    return '$role 思考中…';
  }

  @override
  String commonTurnRole(String role) {
    return '$role · 该你啦';
  }

  @override
  String commonHowToPlay(String title) {
    return '$title 怎么玩';
  }

  @override
  String get commonScoreLabel => '分数';

  @override
  String get commonBestLabel => '最高';

  @override
  String get commonTimeLabel => '用时';

  @override
  String get commonLevelLabel => '难度';

  @override
  String get commonHintsLabel => '提示';

  @override
  String get commonMovesLabel => '步数';

  @override
  String get commonStarsLabel => '星星';

  @override
  String get commonPointsLabel => '积分';

  @override
  String get commonFruitLabel => '水果';

  @override
  String get commonLengthLabel => '长度';

  @override
  String get commonMaxLabel => '最大';

  @override
  String get commonResultWin => '胜利';

  @override
  String get commonResultDraw => '平局';

  @override
  String get commonResultLose => '惜败';

  @override
  String get commonChampion => '冠军';

  @override
  String get commonRunnerUp => '亚军';

  @override
  String get commonThirdPlace => '季军';

  @override
  String get exitGameTitle => '要退出游戏吗？';

  @override
  String get exitGameMessage => '别担心，你的游戏进度已自动保存～\n下次进入时可以继续玩哦！';

  @override
  String get restartGameTitle => '要重新开始吗？';

  @override
  String get restartGameMessage => '当前对局进度将会重置，\n确定要重新开始一局吗？';

  @override
  String get parentGateTitle => '请家长回答';

  @override
  String get parentGateReasonDefault => '进入家长中心';

  @override
  String get parentGateReasonContinue => '继续游戏';

  @override
  String get volumeOff => '已关';

  @override
  String get resultNewRecordChampion => '新纪录 · 冠军！';

  @override
  String get resultChampion => '登上冠军奖台！';

  @override
  String get resultRunnerUp => '登上亚军奖台！';

  @override
  String get resultThird => '登上季军奖台！';

  @override
  String get resultNewRecord => '新纪录！';

  @override
  String get setupModeTitle => '对战方式';

  @override
  String get setupVsAi => '和电脑玩';

  @override
  String get setupDuo => '两人对战';

  @override
  String get setupLevelTitle => '电脑难度';

  @override
  String get setupFirstTitle => '谁先走';

  @override
  String get setupHumanFirst => '我先走';

  @override
  String get setupAiFirst => '电脑先走';

  @override
  String get levelEasy => '简单 ★';

  @override
  String get levelNormal => '普通 ★★';

  @override
  String get levelHard => '困难 ★★★';

  @override
  String get modeVsAi => '人机对战';

  @override
  String get modeDuo => '双人对战';

  @override
  String modeVsAiWithLevel(String level) {
    return '人机·$level';
  }

  @override
  String get partySeatsTitle => '几个人玩';

  @override
  String get partyHumansTitle => '其中真人玩家';

  @override
  String partyPlayerCount(int n) {
    return '$n 人';
  }

  @override
  String partySameScreen(int n) {
    return '$n人同屏';
  }

  @override
  String get partyOnlyMe => '只有我';

  @override
  String partyKidsCount(int n) {
    return '$n 位小朋友';
  }

  @override
  String partySeatsWithLevel(int n, String level) {
    return '$n人·$level';
  }

  @override
  String partyGotThereFirst(String name) {
    return '$name抢先了一步，再试一次吧～';
  }

  @override
  String get playTimeRestTitle => '休息一下眼睛吧';

  @override
  String playTimeRestMessage(int minutes) {
    return '已经玩了 $minutes 分钟啦～\n看看远处，喝口水，伸个懒腰！';
  }

  @override
  String get playTimeParentUnlock => '家长解锁';

  @override
  String commonTryAgainWithReason(String reason) {
    return '$reason，再试一次吧～';
  }

  @override
  String get gameTictactoeName => '井字棋';

  @override
  String get gameTictactoeTagline => '三个连一线就赢';

  @override
  String get gameTictactoePlayers => '1-2人';

  @override
  String get gameTictactoeAge => '4岁+';

  @override
  String get gameTictactoeRule1 => '两人轮流在 3×3 的格子里画上自己的记号：叉叉或圈圈。';

  @override
  String get gameTictactoeRule2 => '谁先把三个记号连成一条线（横、竖、斜都可以）就赢啦！';

  @override
  String get gameTictactoeRule3 => '格子下满还没人连成线，就是平局。';

  @override
  String get gameTictactoeRule4 => '小窍门：先占中间的格子，更容易赢哦。';

  @override
  String get gameGomokuName => '五子棋';

  @override
  String get gameGomokuTagline => '五颗连一线';

  @override
  String get gameGomokuPlayers => '1-2人';

  @override
  String get gameGomokuAge => '5岁+';

  @override
  String get gameGomokuRule1 => '黑棋先下，两人轮流把棋子放在线的交叉点上。';

  @override
  String get gameGomokuRule2 => '谁先把五颗自己的棋子连成一条线（横、竖、斜）就赢啦！';

  @override
  String get gameGomokuRule3 => '按住棋盘可以预览位置，松开手指才会落子。';

  @override
  String get gameGomokuRule4 => '要一边连自己的棋，一边堵住对方快连成的线哦。';

  @override
  String get gameGomokuRule5 => '小朋友可以先选 9×9 的小棋盘练习。';

  @override
  String get gameWeiqiName => '围棋';

  @override
  String get gameWeiqiTagline => '围地吃子 · 棋逢对手';

  @override
  String get gameWeiqiPlayers => '1-2人';

  @override
  String get gameWeiqiAge => '6岁+';

  @override
  String get gameWeiqiRule1 => '黑棋先下，两人轮流把棋子放在交叉点上，落子后不能移动。';

  @override
  String get gameWeiqiRule2 => '棋子上下左右相连的空点叫“气”。把对方棋子的气全部堵住，就可以把它们提掉！';

  @override
  String get gameWeiqiRule3 => '不能下在没有气的地方（自杀），除非这一步正好能提掉对方的棋子。';

  @override
  String get gameWeiqiRule4 => '打劫规则：刚被对方提掉一颗子时，不能立刻在同一位置回提，要先去别处下一手。';

  @override
  String get gameWeiqiRule5 => '觉得没地方好下时，可以点“停一手”。双方连续停一手就结束，按棋子和围住的空地数子算胜负！';

  @override
  String get gameWeiqiRule6 =>
      '打开棋盘上方的“气数”开关，可以直接看到每块棋还剩几口气（红字表示只剩 1 口气，要小心被吃哦）。';

  @override
  String get gameWeiqiRule7 => '小朋友可以先选 9×9 的小棋盘练习。';

  @override
  String get gameXiangqiName => '象棋';

  @override
  String get gameXiangqiTagline => '楚河汉界大作战';

  @override
  String get gameXiangqiPlayers => '1-2人';

  @override
  String get gameXiangqiAge => '6岁+';

  @override
  String get gameXiangqiRule1 => '红方先走，双方轮流走一步，把对方的“将/帅”逼得无路可走就赢了。';

  @override
  String get gameXiangqiRule2 => '车走直线，不限格数；马走“日”字，前面有子挡住（蹩马腿）就不能走。';

  @override
  String get gameXiangqiRule3 => '相/象走“田”字，田字中心有子不能走，而且不能过河。';

  @override
  String get gameXiangqiRule4 => '仕/士只能在九宫里斜走一步；将/帅只能在九宫里直走一步，两个老将不能面对面。';

  @override
  String get gameXiangqiRule5 => '炮平时和车一样走，吃子时必须隔着一个棋子“翻山”去吃。';

  @override
  String get gameXiangqiRule6 => '兵/卒只能向前，过了河以后还能左右走，但永远不能后退。';

  @override
  String get gameXiangqiRule7 => '点一下自己的棋子，绿点就是能走的地方，红圈表示可以吃掉对方。';

  @override
  String get gameJungleName => '斗兽棋';

  @override
  String get gameJungleTagline => '大象老鼠谁厉害';

  @override
  String get gameJunglePlayers => '1-2人';

  @override
  String get gameJungleAge => '5岁+';

  @override
  String get gameJungleRule1 =>
      '每只动物都有战斗力数字：象8 > 狮7 > 虎6 > 豹5 > 狼4 > 狗3 > 猫2 > 鼠1。';

  @override
  String get gameJungleRule2 => '每次走一格（上下左右），数字大的可以吃掉数字一样或更小的动物。';

  @override
  String get gameJungleRule3 => '小老鼠能钻进象鼻子吃掉大象，但大象吃不了老鼠！';

  @override
  String get gameJungleRule4 => '只有老鼠会游泳；狮子和老虎能直接跳过河，但河里有老鼠挡着就跳不过去。';

  @override
  String get gameJungleRule5 => '对方家门口的陷阱里，谁都能把掉进去的动物吃掉。';

  @override
  String get gameJungleRule6 => '先冲进对方的兽穴（小房子）就赢啦！';

  @override
  String get gameJunqiName => '军棋';

  @override
  String get gameJunqiTagline => '翻翻棋 · 扛军旗';

  @override
  String get gameJunqiPlayers => '1-2人';

  @override
  String get gameJunqiAge => '7岁+';

  @override
  String get gameJunqiRule1 => '开局所有棋子都背面朝上。第一个翻开的棋子是什么颜色，你就是那一方。';

  @override
  String get gameJunqiRule2 => '每回合可以翻开一个棋子，或者走一步自己的棋子。';

  @override
  String get gameJunqiRule3 =>
      '官大的吃官小的：司令 > 军长 > 师长 > 旅长 > 团长 > 营长 > 连长 > 排长 > 工兵，一样大就同归于尽。';

  @override
  String get gameJunqiRule4 => '炸弹碰到谁都会一起消失；地雷和军旗不能移动，碰到地雷的棋子会被炸掉，只有工兵能排雷。';

  @override
  String get gameJunqiRule5 => '黑白条纹的是铁路，可以一口气走很远；工兵在铁路上还能拐弯。';

  @override
  String get gameJunqiRule6 => '圆圈是行营，躲在里面不会被吃。扛走对方的军旗就赢啦！';

  @override
  String get gameCheckersName => '跳棋';

  @override
  String get gameCheckersTagline => '弹珠连连跳回家';

  @override
  String get gameCheckersPlayers => '2-6人';

  @override
  String get gameCheckersAge => '5岁+';

  @override
  String get gameCheckersRule1 => '每个人有 10 颗弹珠，目标是把它们全部搬到正对面的三角营地。';

  @override
  String get gameCheckersRule2 => '弹珠可以走到旁边的空洞里，一次走一步。';

  @override
  String get gameCheckersRule3 => '如果旁边有任何颜色的弹珠，并且它后面是空洞，就可以跳过去！';

  @override
  String get gameCheckersRule4 => '跳过去以后还能接着跳，一口气连跳好多次。';

  @override
  String get gameCheckersRule5 => '谁先把对面营地填满就赢啦！';

  @override
  String get gameCheckersRule6 => '走错了可以点悔棋按钮退回上一步。';

  @override
  String get gameLudoName => '飞行棋';

  @override
  String get gameLudoTagline => '掷骰子 起飞啦';

  @override
  String get gameLudoPlayers => '2-4人';

  @override
  String get gameLudoAge => '4岁+';

  @override
  String get gameLudoRule1 =>
      '点骰子掷出点数，掷到 1、3、6 飞机停到起飞区，掷到 5 直接飞上跑道；起飞后要等下一次掷骰才能走。连掷三个 6 会被罚，最远的飞机回机库。';

  @override
  String get gameLudoRule2 => '掷到 6（包括起飞时）还能再掷一次，但连掷三个 6 就不算啦！';

  @override
  String get gameLudoRule3 => '飞机按点数一格一格往前飞；停在和自己同色的格子上，会再往前跳 4 格。';

  @override
  String get gameLudoRule4 => '停在带小飞机图案的格子上，可以沿着虚线一下子飞过去！';

  @override
  String get gameLudoRule5 => '停在别人飞机的格子上，会把它撞回机场。';

  @override
  String get gameLudoRule6 => '飞进自己颜色的跑道，点数刚好才能到达中心，多出来的会往回退。';

  @override
  String get gameLudoRule7 => '所有飞机都到家就赢啦！';

  @override
  String get gameSnakeName => '贪吃蛇';

  @override
  String get gameSnakeTagline => '吃水果 长长长';

  @override
  String get gameSnakePlayers => '1人';

  @override
  String get gameSnakeAge => '5岁+';

  @override
  String get gameSnakeRule1 => '在棋盘上滑动手指，或者按方向键，告诉小蛇往哪里走。';

  @override
  String get gameSnakeRule2 => '吃到水果小蛇会变长，还能得 10 分。';

  @override
  String get gameSnakeRule3 => '每吃 5 个水果会出现金色星星，赶快去吃能得 50 分！';

  @override
  String get gameSnakeRule4 => '小心别撞到墙（选了“可以穿墙”就不怕）和自己的身体。';

  @override
  String get gameSnakeRule5 => '小蛇越长跑得越快，加油冲高分！';

  @override
  String get gameReversiName => '黑白棋';

  @override
  String get gameReversiTagline => '夹住就翻面';

  @override
  String get gameReversiPlayers => '1-2人';

  @override
  String get gameReversiAge => '6岁+';

  @override
  String get gameReversiRule1 => '黑棋先下。下的棋子要和自己的另一颗棋子把对方的棋子“夹”在中间。';

  @override
  String get gameReversiRule2 => '被夹住的对方棋子会全部翻面，变成你的颜色！';

  @override
  String get gameReversiRule3 => '横、竖、斜都可以夹，一次能翻好多颗。';

  @override
  String get gameReversiRule4 => '棋盘上的小白点就是可以下的地方；没地方下时会自动跳过。';

  @override
  String get gameReversiRule5 => '下满或者都没地方下时，谁的棋子多谁就赢。四个角最珍贵哦！';

  @override
  String get gameConnect4Name => '四子棋';

  @override
  String get gameConnect4Tagline => '投币连四颗';

  @override
  String get gameConnect4Players => '1-2人';

  @override
  String get gameConnect4Age => '4岁+';

  @override
  String get gameConnect4Rule1 => '两人轮流把棋子投进一列，棋子会掉到最下面。';

  @override
  String get gameConnect4Rule2 => '先把四颗自己的棋子连成一条线（横、竖、斜）就赢啦！';

  @override
  String get gameConnect4Rule3 => '手指按住可以先看看棋子会掉到哪里，松手才投下去。';

  @override
  String get gameConnect4Rule4 => '别忘了堵住对方快要连成的线！';

  @override
  String get gameMerge2048Name => '2048';

  @override
  String get gameMerge2048Tagline => '滑动合并 冲向 2048';

  @override
  String get gameMerge2048Players => '1人';

  @override
  String get gameMerge2048Age => '6岁+';

  @override
  String get gameMerge2048Rule1 => '上下左右滑动屏幕，所有数字方块会一起往那个方向滑。';

  @override
  String get gameMerge2048Rule2 => '两个相同的数字撞在一起，会合成一个更大的数字（2+2=4，4+4=8……）。';

  @override
  String get gameMerge2048Rule3 => '每次滑动之后，空地上会冒出一个新的 2 或 4。';

  @override
  String get gameMerge2048Rule4 => '合成出 2048 就赢啦！之后还可以继续冲更高的分数。';

  @override
  String get gameMerge2048Rule5 => '方块把格子占满、又没有能合并的时候，游戏就结束了。';

  @override
  String get gameMerge2048Rule6 => '滑错了不要紧，点右上角的撤销按钮可以退回上一步。';

  @override
  String get gameSudokuName => '数独';

  @override
  String get gameSudokuTagline => '1到9 不重复';

  @override
  String get gameSudokuPlayers => '1人';

  @override
  String get gameSudokuAge => '7岁+';

  @override
  String get gameSudokuRule1 =>
      '把 1 到 9 填进空格，让每一行、每一列、每个粗线框起来的 3×3 小宫里，数字都不重复。';

  @override
  String get gameSudokuRule2 => '先点一个空格，再点下面的数字键填进去；再点一次同样的数字可以擦掉。';

  @override
  String get gameSudokuRule3 => '填错重复的数字会变红，提醒你检查一下。';

  @override
  String get gameSudokuRule4 => '点铅笔按钮可以切换成“记笔记”，在格子里写下可能的小数字。';

  @override
  String get gameSudokuRule5 => '实在想不出来，就点灯泡按钮要一个提示，但是星星会少一颗哦。';

  @override
  String get gameSudokuRule6 => '填错了也没关系，点撤销按钮可以随时退回上一步。';

  @override
  String get gamePusherName => '推币机';

  @override
  String get gamePusherTagline => '投币推下大奖';

  @override
  String get gamePusherPlayers => '1人';

  @override
  String get gamePusherAge => '4岁+';

  @override
  String get gamePusherRule1 => '在棋盘上拖动手指选好位置，松手（或点“投币”）就会掉下一枚硬币。';

  @override
  String get gamePusherRule2 => '观察推板进退，把硬币投到币堆后方；上层硬币失去支撑会落到下层。';

  @override
  String get gamePusherRule3 => '硬币被推下边缘掉进托盘，就是你赢到的！赢到的硬币还能接着投。';

  @override
  String get gamePusherRule4 => '金币值 3 个币，粉色宝石值 5 个币，快把它们推下来吧！';

  @override
  String get gamePusherRule5 => '两侧条纹槽会回收硬币，不返币；只有前方落币槽计入收获。';

  @override
  String get gamePusherRule6 => '街机模式不限时，可以随时收币结算；挑战模式限时 90 秒。';

  @override
  String get gamePusherRule7 => '硬币用完或结束投币后，推板归位并等待硬币落稳，再结算收获。';

  @override
  String get gameDanzhuName => '弹珠机';

  @override
  String get gameDanzhuTagline => '拉杆发射 赢大奖';

  @override
  String get gameDanzhuPlayers => '1人';

  @override
  String get gameDanzhuAge => '5岁+';

  @override
  String get gameDanzhuRule1 => '先点 +1、+5 或 +10 投入至少 5 颗弹珠；出发前点“退珠”可以随时取回。';

  @override
  String get gameDanzhuRule2 => '点“开始”抽取本轮幸运倍率，对应颜色的奖孔灯会全部点亮。';

  @override
  String get gameDanzhuRule3 => '向下拖动（或轻点）右侧拉杆蓄力，松手把钢珠发射进钉阵！';

  @override
  String get gameDanzhuRule4 => '钢珠落进亮灯的奖孔，就能赢得“投入数 × 倍率”的弹珠，还有机会掉出幸运积分卡。';

  @override
  String get gameDanzhuRule5 => '随时可以点下方的“结算领奖”看看本次收获和星星评价，中途退出也会自动保存进度。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '趣玩島';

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
  String get commonStart => '開始遊戲';

  @override
  String get commonCancel => '取消';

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
