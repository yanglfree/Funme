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
  String get gameSnakeRule1 => '开始时小蛇会等你。在棋盘上滑动手指，或者按方向键，它才出发。';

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

  @override
  String get gameTictactoeTeamCross => '叉叉队';

  @override
  String get gameTictactoeTeamCircle => '圈圈队';

  @override
  String get gameTictactoeLineReason => '三个连成一条线';

  @override
  String get gameTictactoeBoardFullReason => '棋盘下满啦';

  @override
  String get gameGomokuBlack => '黑棋';

  @override
  String get gameGomokuWhite => '白棋';

  @override
  String get gameGomokuFiveInRowReason => '五子连珠';

  @override
  String get gameGomokuBoardFullReason => '棋盘下满啦';

  @override
  String get gameGomokuBoardSize => '棋盘大小';

  @override
  String get gameGomokuSizeSmall => '小 9×9';

  @override
  String get gameGomokuSizeMedium => '中 13×13';

  @override
  String get gameGomokuSizeLarge => '大 15×15';

  @override
  String get gameWeiqiBlack => '黑棋';

  @override
  String get gameWeiqiWhite => '白棋';

  @override
  String gameWeiqiScore(String black, String white) {
    return '黑 $black 目 · 白 $white 目';
  }

  @override
  String get gameWeiqiBoardSize => '棋盘大小';

  @override
  String get gameWeiqiSizeSmall => '小 9×9';

  @override
  String get gameWeiqiSizeMedium => '中 13×13';

  @override
  String get gameWeiqiSizeStandard => '标准 19×19';

  @override
  String get gameWeiqiLibertiesTitle => '显示气数';

  @override
  String get gameWeiqiLibertiesOff => '关闭';

  @override
  String get gameWeiqiLibertiesOn => '开启';

  @override
  String get gameWeiqiLibertiesShort => '气数';

  @override
  String get gameWeiqiSwitchOn => '开';

  @override
  String get gameWeiqiSwitchOff => '关';

  @override
  String get gameWeiqiPass => '停一手';

  @override
  String get gameWeiqiHintPass => '建议：停一手';

  @override
  String get gameWeiqiBothPass => '双方停一手，数子结算！';

  @override
  String get gameWeiqiPassBlack => '黑棋停一手';

  @override
  String get gameWeiqiPassWhite => '白棋停一手';

  @override
  String gameWeiqiCaptureFlash(int n) {
    return '提掉 $n 子！';
  }

  @override
  String gameWeiqiCapturesLabel(int n) {
    return '提 $n';
  }

  @override
  String gameWeiqiKomi(String komi) {
    return '贴 $komi 目';
  }

  @override
  String get gameWeiqiKoWarning => '打劫，不能立刻提回！';

  @override
  String get gameWeiqiSuicideWarning => '禁着点，不能自杀哦！';

  @override
  String get gameXiangqiRed => '红方';

  @override
  String get gameXiangqiBlack => '黑方';

  @override
  String get gameXiangqiCheckmateReason => '将死对方';

  @override
  String get gameXiangqiStalemateReason => '对方无棋可走（困毙）';

  @override
  String get gameXiangqiRepetitionReason => '同一局面出现三次';

  @override
  String get gameXiangqiQuietReason => '六十回合没有吃子';

  @override
  String get gameXiangqiCheck => '将军！';

  @override
  String gameReversiBlackScore(int n) {
    return '黑棋 $n';
  }

  @override
  String gameReversiWhiteScore(int n) {
    return '白棋 $n';
  }

  @override
  String gameReversiScore(String black, String white) {
    return '$black 比 $white';
  }

  @override
  String get gameReversiSkipWhite => '白棋没地方下，跳过！';

  @override
  String get gameReversiSkipBlack => '黑棋没地方下，跳过！';

  @override
  String get gameConnect4Red => '红色';

  @override
  String get gameConnect4Yellow => '黄色';

  @override
  String get gameConnect4LineReason => '四颗连成一条线';

  @override
  String get gameConnect4BoardFullReason => '格子都放满啦';

  @override
  String get gameJungleSideRed => '红队';

  @override
  String get gameJungleSideBlue => '蓝队';

  @override
  String get gameJungleWinDen => '冲进了对方的兽穴';

  @override
  String get gameJungleWinNoMoves => '对方无路可走';

  @override
  String get gameJungleDrawQuiet => '五十回合没有吃子';

  @override
  String get gameJungleMouseEatsElephant => '老鼠吃大象！';

  @override
  String get gameJungleLionJumpsRiver => '狮子跳河！';

  @override
  String get gameJungleTigerJumpsRiver => '老虎跳河！';

  @override
  String get gameJunqiSideRed => '红方';

  @override
  String get gameJunqiSideBlue => '蓝方';

  @override
  String get gameJunqiFirstMover => '先手';

  @override
  String get gameJunqiSecondMover => '后手';

  @override
  String get gameJunqiWinFlag => '扛走了对方的军旗';

  @override
  String get gameJunqiWinNoMoves => '对方没有能走的棋了';

  @override
  String get gameJunqiDrawQuiet => '四十回合没有吃子';

  @override
  String get gameJunqiFlashTrade => '同归于尽！';

  @override
  String get gameJunqiFlashBomb => '轰！';

  @override
  String get gameJunqiFlashMine => '踩到地雷！';

  @override
  String get gameJunqiFlashDig => '工兵排雷！';

  @override
  String get gameJunqiFlashFlag => '扛旗！';

  @override
  String get gameCheckersCampRed => '红色';

  @override
  String get gameCheckersCampYellow => '黄色';

  @override
  String get gameCheckersCampGreen => '绿色';

  @override
  String get gameCheckersCampBlue => '蓝色';

  @override
  String get gameCheckersCampPurple => '紫色';

  @override
  String get gameCheckersCampOrange => '橙色';

  @override
  String get gameCheckersWinAllHome => '弹珠全部跳进了对面的营地';

  @override
  String get gameCheckersWinFarthest => '走得最远';

  @override
  String get gameLudoColorRed => '红色';

  @override
  String get gameLudoColorYellow => '黄色';

  @override
  String get gameLudoColorBlue => '蓝色';

  @override
  String get gameLudoColorGreen => '绿色';

  @override
  String get gameLudoProgressRestored => '已恢复上次游戏进度';

  @override
  String get gameLudoWinAllHome => '所有飞机都安全到家';

  @override
  String get gameLudoTripleSix => '三连六！罚回机库';

  @override
  String get gameLudoNoMoves => '没有能走的飞机';

  @override
  String get gameLudoTakeoff => '起飞！';

  @override
  String get gameLudoJump => '跳！';

  @override
  String get gameLudoFly => '飞越！';

  @override
  String get gameLudoHome => '到家啦！';

  @override
  String get gameLudoBomb => '航线轰炸！把对手炸回家！';

  @override
  String get gameLudoCrash => '撞机！';

  @override
  String get gameLudoPlanesTitle => '每人几架飞机';

  @override
  String get gameLudoPlanesTwo => '2 架（快速）';

  @override
  String get gameLudoPlanesFour => '4 架（标准）';

  @override
  String gameLudoComputerRolling(String color) {
    return '$color电脑掷骰子…';
  }

  @override
  String gameLudoComputerThinking(String color) {
    return '$color电脑在想…';
  }

  @override
  String get gameLudoTapDice => '点一下骰子！';

  @override
  String get gameLudoNeedTakeoffRoll => '要掷到 1、3、5 或 6 才能起飞哦';

  @override
  String get gameLudoTapPlane => '点一架发光的飞机';

  @override
  String get gameSnakeSpeedTitle => '速度';

  @override
  String get gameSnakeSpeedSlow => '慢慢爬 🐢';

  @override
  String get gameSnakeSpeedNormal => '普通';

  @override
  String get gameSnakeSpeedFast => '飞快 ⚡';

  @override
  String get gameSnakeWallTitle => '墙壁';

  @override
  String get gameSnakeWallSolid => '撞墙会输';

  @override
  String get gameSnakeWallWrap => '可以穿墙';

  @override
  String get gameSnakeControlsTitle => '操作';

  @override
  String get gameSnakeControlsBoth => '方向键 + 滑动';

  @override
  String get gameSnakeControlsSwipe => '只用滑动';

  @override
  String get gameSnakeSpeedLabelSlow => '慢速';

  @override
  String get gameSnakeSpeedLabelFast => '快速';

  @override
  String get gameSnakeSpeedLabelStandard => '标准';

  @override
  String gameSnakeModeClassic(String speed) {
    return '经典·$speed';
  }

  @override
  String gameSnakeModeWrap(String speed) {
    return '穿墙·$speed';
  }

  @override
  String gameSnakeSummary(int fruit, int length) {
    return '水果 $fruit · 长度 $length';
  }

  @override
  String get gameSnakeWinTitle => '好厉害！';

  @override
  String get gameSnakeCrashTitle => '撞到啦！';

  @override
  String get gameSnakeWinMessage => '小蛇吃得饱饱的～';

  @override
  String get gameSnakeLoseMessage => '再来一次，吃更多水果吧';

  @override
  String get gameSnakePaused => '暂停中 · 点一下继续';

  @override
  String get gameSnakeGo => '开始！';

  @override
  String get gameSnakeReadyHint => '按方向键或滑动开始';

  @override
  String get gameMerge2048BoardTitle => '棋盘';

  @override
  String get gameMerge2048SizeClassic => '经典 4×4';

  @override
  String get gameMerge2048SizeRelaxed => '轻松 5×5';

  @override
  String gameMerge2048Summary(int tile) {
    return '最大方块 $tile';
  }

  @override
  String get gameMerge2048WinTitle => '2048 达成！';

  @override
  String get gameMerge2048GreatTitle => '好厉害！';

  @override
  String get gameMerge2048NoSpaceTitle => '没有空位啦';

  @override
  String get gameMerge2048WinMessage => '你合成了 2048，太棒了！';

  @override
  String get gameMerge2048LoseMessage => '再来一局，合成更大的数字吧';

  @override
  String get gameMerge2048KeepGoing => '继续冲刺';

  @override
  String get gameMerge2048Footer => '滑动屏幕，相同的数字会合在一起';

  @override
  String get gameSudokuLevelEasy => '简单';

  @override
  String get gameSudokuLevelNormal => '普通';

  @override
  String get gameSudokuLevelHard => '挑战';

  @override
  String get gameSudokuSummaryNoHints => '无提示通关';

  @override
  String gameSudokuSummaryHints(int hints) {
    return '使用 $hints 次提示';
  }

  @override
  String get gameSudokuWinTitle => '解开啦！';

  @override
  String get gameSudokuWinMessageNoHints => '一个提示都没用，太厉害了！';

  @override
  String gameSudokuWinMessageHints(int hints) {
    return '用了 $hints 次提示，下次试试不用提示吧';
  }

  @override
  String get gamePusherSetupModeTitle => '游玩模式';

  @override
  String get gamePusherModeEndlessChoice => '街机 · 不限时';

  @override
  String get gamePusherModeTimedChoice => '90 秒挑战';

  @override
  String get gamePusherSetupCoinsTitle => '起始硬币';

  @override
  String get gamePusherCoins20 => '20 枚';

  @override
  String get gamePusherCoins30 => '30 枚';

  @override
  String get gamePusherCoins40 => '40 枚';

  @override
  String get gamePusherSetupSpeedTitle => '推板速度';

  @override
  String get gamePusherSpeedSlow => '慢慢推 🐢';

  @override
  String get gamePusherSpeedNormal => '普通';

  @override
  String get gamePusherSpeedFast => '飞快 ⚡';

  @override
  String get gamePusherModeTimed => '90秒挑战';

  @override
  String get gamePusherModeArcade => '街机模式';

  @override
  String gamePusherSummary(int gems, int lost) {
    return '宝石 $gems · 回收 $lost';
  }

  @override
  String get gamePusherResultTimeUp => '挑战完成';

  @override
  String get gamePusherResultOutOfCoins => '硬币用完啦';

  @override
  String get gamePusherResultGain => '本次收获';

  @override
  String gamePusherResultMessage(int score) {
    return '收获了 $score 个币，找准落点再来一局吧！';
  }

  @override
  String get gamePusherLabelWon => '赢得';

  @override
  String get gamePusherLabelGems => '宝石';

  @override
  String get gamePusherLabelRecycled => '回收';

  @override
  String gamePusherChipHeld(int n) {
    return '手上 $n';
  }

  @override
  String gamePusherChipWon(int n) {
    return '赢得 $n';
  }

  @override
  String get gamePusherChipPaused => '已暂停';

  @override
  String get gamePusherChipSettling => '等待落币…';

  @override
  String gamePusherChipTime(int n) {
    return '时间 $n';
  }

  @override
  String gamePusherChipBest(int n) {
    return '最高 $n';
  }

  @override
  String get gamePusherHintPaused => '点击播放按钮继续';

  @override
  String get gamePusherHintSettling => '推板归位后结算，请稍候';

  @override
  String get gamePusherHintAim => '拖动选落点 · 松手投币 · 侧槽不返币';

  @override
  String get gamePusherButtonDrop => '投币！';

  @override
  String get gamePusherButtonWaiting => '等待落币';

  @override
  String get gamePusherButtonCollect => '收币结算';

  @override
  String get gamePusherTrayLabel => '落入前槽返币';

  @override
  String gameDanzhuModeRounds(int n) {
    return '共 $n 轮';
  }

  @override
  String gameDanzhuSummary(int cards, int remaining) {
    return '积分卡 $cards · 余珠 $remaining';
  }

  @override
  String get gameDanzhuResultOutOfBeads => '弹珠用完啦';

  @override
  String get gameDanzhuResultGain => '本次收获';

  @override
  String gameDanzhuResultMessage(int score, int cards) {
    return '一共赢了 $score 颗弹珠，收集 $cards 张积分卡！';
  }

  @override
  String get gameDanzhuLabelWon => '赢得';

  @override
  String get gameDanzhuLabelCards => '积分卡';

  @override
  String get gameDanzhuLabelRemaining => '余珠';

  @override
  String get gameDanzhuBadgeEmpty => '珠量耗尽';

  @override
  String get gameDanzhuBadgeInsert => '投珠';

  @override
  String get gameDanzhuBadgeWeakPull => '拉力不足';

  @override
  String get gameDanzhuBadgeLocked => '倍率已锁定';

  @override
  String get gameDanzhuBadgeRunning => '运行中';

  @override
  String get gameDanzhuBadgeReturning => '回收中';

  @override
  String get gameDanzhuLabelSettling => '结算中';

  @override
  String get gameDanzhuBadgeDone => '已完成';

  @override
  String gameDanzhuStatusEmpty(int n) {
    return '余珠不足 $n 颗，点“结算领奖”或重开吧！';
  }

  @override
  String gameDanzhuStatusInsert(int n) {
    return '投至少 $n 颗弹珠，点“开始”抽幸运倍率！';
  }

  @override
  String get gameDanzhuStatusWeakPull => '力气小了一点，再往下拉多一些试试！';

  @override
  String get gameDanzhuStatusLocked => '幸运倍率已锁定，向下拉动拉杆发射！';

  @override
  String get gameDanzhuStatusLaunching => '弹珠冲出去啦！';

  @override
  String get gameDanzhuStatusReturning => '弹珠正在滑回发射槽…';

  @override
  String gameDanzhuStatusWin(int n) {
    return '太棒啦！赢得 $n 颗弹珠！';
  }

  @override
  String get gameDanzhuStatusLose => '差一点点，下次一定行！';

  @override
  String get gameDanzhuStatusComplete => '本轮完成，点“再来一局”继续玩！';

  @override
  String get gameDanzhuStatusCompleteEmpty => '弹珠用完啦，点“结算领奖”看看成绩吧！';

  @override
  String gameDanzhuChipWon(int n) {
    return '赢得 $n';
  }

  @override
  String gameDanzhuChipBest(int n) {
    return '最高 $n';
  }

  @override
  String get gameDanzhuButtonCashOut => '结算领奖';

  @override
  String get gameDanzhuPanelField => '物理场';

  @override
  String get gameDanzhuPanelInsert => '投 珠 区';

  @override
  String get gameDanzhuPanelLever => '拉 杆';

  @override
  String get gameDanzhuButtonStart => '开始';

  @override
  String get gameDanzhuWinFlash => '中奖!';

  @override
  String gameDanzhuCardsPill(int n) {
    return '积分卡 $n';
  }

  @override
  String get gameDanzhuMultiplierUndecided => '倍率未定';

  @override
  String gameDanzhuMultiplierValue(int n) {
    return '$n倍';
  }

  @override
  String gameDanzhuGateLabel(int n) {
    return '$n倍奖孔';
  }

  @override
  String gameDanzhuGateLit(int n) {
    return '$n倍奖孔，已点亮';
  }

  @override
  String gameDanzhuGateSelected(int n) {
    return '$n倍奖孔，当前倍率';
  }

  @override
  String get gameDanzhuBeadUnit => '颗';

  @override
  String get gameDanzhuButtonRefund => '退珠';

  @override
  String get gameDanzhuPlungerSemantics => '向下拉动弹簧拉杆发射';

  @override
  String get gameDanzhuPlungerDisabled => '拉杆已禁用';

  @override
  String get gameDanzhuPlungerHint => '点击快速发射，或向下拖动蓄力';

  @override
  String get gameDanzhuLeverLocked => '锁定';

  @override
  String get gameDanzhuLeverPullMe => '拉我';

  @override
  String gameDanzhuTraySemantics(int beads, int cards) {
    return '奖励托盘，奖励珠 $beads，积分卡 $cards';
  }

  @override
  String get gameDanzhuTrayBeadsLabel => '出 珠 口';

  @override
  String gameDanzhuTrayBeadsCount(int n) {
    return '奖励珠 $n';
  }

  @override
  String get gameDanzhuTrayCardsLabel => '出 卡 口';

  @override
  String get gameDanzhuCardFace => '幸运奖卡';

  @override
  String get gameDanzhuCardCollectSemantics => '积分卡已从出卡口送出，点击收集';

  @override
  String get gameDanzhuPayoutMouth => '奖励出珠口';

  @override
  String get gameDanzhuPhaseInserting => '投入弹珠';

  @override
  String get gameDanzhuPhaseArmed => '拉动拉杆';

  @override
  String get gameDanzhuPhaseLaunching => '弹珠飞行中';

  @override
  String get gameDanzhuPhaseReturning => '返回出口';

  @override
  String get gameDanzhuPhasePayout => '正在发放奖励';

  @override
  String get gameDanzhuPhaseComplete => '本轮完成';

  @override
  String get gameDanzhuActionReleaseLever => '松开拉杆';

  @override
  String get gameDanzhuActionWait => '等待结果';

  @override
  String get gameDanzhuActionPayout => '奖励发放中';

  @override
  String get parentsTitle => '家长中心';

  @override
  String get parentsSoundSection => '声音与震动';

  @override
  String get parentsSoundEffects => '游戏音效';

  @override
  String get parentsBackgroundMusic => '背景音乐';

  @override
  String get parentsHaptics => '触感震动';

  @override
  String get parentsVolumeLabel => '应用音量';

  @override
  String get parentsEyeBreakTitle => '护眼提醒';

  @override
  String get parentsEyeBreakDescription => '连续游戏到设定时长后，会提醒孩子休息，需要家长解锁才能继续。';

  @override
  String get parentsEyeBreakOff => '关闭';

  @override
  String parentsEyeBreakMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String get parentsGameTimeTitle => '游戏时长';

  @override
  String get parentsPrivacyTitle => '隐私与安全';

  @override
  String get parentsPrivacyOffline => '完全离线运行，不联网、不需要账号。';

  @override
  String get parentsPrivacyNoData => '不收集、不上传任何个人信息或使用数据。';

  @override
  String get parentsPrivacyNoAds => '没有广告，没有内购，没有外部链接。';

  @override
  String get parentsPrivacyLocalRecords => '游戏记录只保存在本机，可随时清除。';

  @override
  String get parentsRecordsTitle => '游戏记录';

  @override
  String parentsRecordsSummary(int stars, int rounds) {
    return '当前共获得 $stars 颗星星，已记录 $rounds 局对局。';
  }

  @override
  String get parentsExportJson => '导出 JSON';

  @override
  String get parentsImportJson => '导入 JSON';

  @override
  String get parentsClearAllRecords => '清除全部记录';

  @override
  String get parentsClearAllTitle => '清除全部记录？';

  @override
  String get parentsClearAllMessage => '星星、最佳成绩和游戏时长都会被清空，无法恢复。';

  @override
  String get parentsClearConfirm => '清除';

  @override
  String get parentsPlayTimeZero => '0 分钟';

  @override
  String get parentsPlayTimeUnderMinute => '不到 1 分钟';

  @override
  String parentsPlayTimeMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String parentsPlayTimeHours(int n) {
    return '$n 小时';
  }

  @override
  String parentsPlayTimeHoursMinutes(int h, int m) {
    return '$h 小时 $m 分钟';
  }

  @override
  String get parentsToday => '今天';

  @override
  String get parentsLast7Days => '近 7 天';

  @override
  String get parentsAllTime => '累计';

  @override
  String parentsPlayTimeTodayTotal(String today, String total) {
    return '今天 $today · 累计 $total';
  }

  @override
  String get parentsPlayTimeFootnote => '仅统计游戏页面内的前台时间，只保存在本机。';

  @override
  String get parentsAppVersion => '趣玩岛 Funme v1.0.0';

  @override
  String recordsTitle(String name) {
    return '$name纪录';
  }

  @override
  String recordsImportDone(int games, int rounds) {
    return '导入完成：$games 款游戏，新增 $rounds 局纪录';
  }

  @override
  String recordsClearGameTitle(String name) {
    return '清空 $name 纪录？';
  }

  @override
  String get recordsClearGameMessage => '该游戏的最佳榜、每局纪录与星星都会被清空，建议先导出 JSON 备份。';

  @override
  String get recordsClearConfirm => '清空';

  @override
  String get recordsSummaryPlays => '总局数';

  @override
  String get recordsSummaryReached => '达标';

  @override
  String get recordsSummaryWins => '胜场';

  @override
  String get recordsSummaryBestStars => '最高星';

  @override
  String get recordsSummaryBest => '最佳';

  @override
  String recordsTabBest(int count) {
    return '最佳榜 Top 10 ($count)';
  }

  @override
  String recordsTabHistory(int count) {
    return '每局纪录 ($count)';
  }

  @override
  String get recordsEmptyBestTitle => '还没有最佳纪录哦';

  @override
  String recordsEmptyBestSubtitleScore(String name) {
    return '快去玩一局 $name，冲击冠亚季领奖台吧！';
  }

  @override
  String recordsEmptyBestSubtitleWin(String name) {
    return '赢下一局 $name，就能登上冠亚季领奖台！';
  }

  @override
  String get recordsPodiumTitle => '冠亚季领奖台';

  @override
  String get recordsTop3Title => '前三名详情';

  @override
  String recordsRanksFromFourth(int end) {
    return '第 4 – $end 名';
  }

  @override
  String get recordsPodiumVacant => '虚位以待';

  @override
  String get recordsEmptyHistoryTitle => '还没有对局纪录';

  @override
  String get recordsEmptyHistorySubtitle => '每完成一局，结果都会自动保存在本地，方便随时回顾！';

  @override
  String get recordsHistoryTitle => '每局结果纪录';

  @override
  String recordsHistoryCount(int n) {
    return '共 $n 局';
  }

  @override
  String recordsTopRank(int rank) {
    return 'Top $rank';
  }

  @override
  String recordsMetaTime(String time) {
    return '用时 $time';
  }

  @override
  String get recordsExportTitle => '导出 JSON 纪录';

  @override
  String recordsExportScopeSingle(String name) {
    return '仅 $name';
  }

  @override
  String get recordsExportScopeAll => '全部游戏';

  @override
  String recordsChipGames(int n) {
    return '$n 款游戏';
  }

  @override
  String recordsChipBest(int n) {
    return '$n 条最佳';
  }

  @override
  String recordsChipHistory(int n) {
    return '$n 局历史';
  }

  @override
  String recordsExportSavedFile(String fileName) {
    return '已保存 $fileName';
  }

  @override
  String get recordsExportCancelled => '已取消保存';

  @override
  String get recordsExportFailed => '保存文件失败，可直接点击“复制 JSON”';

  @override
  String get recordsExportCopied => '已复制 JSON 到剪贴板';

  @override
  String get recordsExportSaving => '保存中…';

  @override
  String get recordsExportSaveFile => '保存文件';

  @override
  String get recordsExportCopyJson => '复制 JSON';

  @override
  String get recordsImportTitle => '导入 JSON 纪录';

  @override
  String get recordsImportReading => '读取中…';

  @override
  String get recordsImportPickFile => '选择文件';

  @override
  String get recordsImportPaste => '粘贴剪贴板';

  @override
  String recordsImportFileLoaded(String name) {
    return '已读取文件：$name';
  }

  @override
  String get recordsImportFileLoadedNoName => '已读取 JSON 文件';

  @override
  String get recordsImportPickFailed => '选择文件失败，可点击“粘贴剪贴板”导入';

  @override
  String get recordsImportClipboardEmpty => '剪贴板里没有文本内容';

  @override
  String get recordsImportPasted => '已从剪贴板粘贴';

  @override
  String get recordsImportHint => '选择 .json 文件，或在此粘贴导出的 JSON 内容…';

  @override
  String recordsImportScopeSingle(String name) {
    return '仅导入 $name';
  }

  @override
  String recordsImportScopeAll(int n) {
    return '导入全部 $n 款';
  }

  @override
  String get recordsImportModeTitle => '导入方式';

  @override
  String get recordsImportModeMerge => '合并去重（推荐）';

  @override
  String get recordsImportModeReplace => '覆盖本地纪录';

  @override
  String get recordsImportConfirm => '确认导入';

  @override
  String recordsImportValidated(int games, int rounds, int bests) {
    return '校验通过 · 共 $games 款游戏，$rounds 局历史，$bests 条最佳';
  }

  @override
  String recordsImportIncluded(String names) {
    return '包含：$names';
  }

  @override
  String recordsImportMoreGames(String list, int total) {
    return '$list 等 $total 款游戏';
  }

  @override
  String get recordsNameSeparator => '、';

  @override
  String get recordsMetricScore => '分数';

  @override
  String get recordsMetricHarvest => '收获';

  @override
  String get recordsMetricMarbles => '赢珠';

  @override
  String get recordsMetricTime => '用时';

  @override
  String get recordsMetricMoves => '步数';

  @override
  String get recordsUnitPoints => '分';

  @override
  String get recordsUnitCoins => '币';

  @override
  String get recordsUnitMarbles => '珠';

  @override
  String get recordsUnitSeconds => '秒';

  @override
  String get recordsUnitMoves => '步';

  @override
  String recordsPointsValue(int n) {
    return '$n 分';
  }

  @override
  String recordsCoinsValue(int n) {
    return '$n 币';
  }

  @override
  String recordsMarblesValue(int n) {
    return '$n 珠';
  }

  @override
  String recordsSecondsValue(int n) {
    return '$n 秒';
  }

  @override
  String recordsMovesValue(int n) {
    return '$n 步';
  }

  @override
  String get recordsOutcomeReached => '达标';

  @override
  String get recordsOutcomeSettled => '结算';

  @override
  String get recordsJsonEmpty => 'JSON 内容为空';

  @override
  String get recordsJsonInvalid => 'JSON 格式不正确，请检查是否完整复制';

  @override
  String get recordsJsonNotObject => 'JSON 顶层结构必须是对象';

  @override
  String get recordsJsonForeign => '这不是趣玩岛 (Funme) 的纪录文件';

  @override
  String recordsJsonVersion(int version) {
    return '不支持的纪录文件版本（v$version）';
  }

  @override
  String get recordsJsonNoGames => '缺少 games 纪录数据';

  @override
  String get recordsJsonNoRecords => '文件中没有找到有效的游戏纪录';

  @override
  String get recordsJsonNoCurrentGame => '导入文件中不包含当前游戏的纪录';

  @override
  String get recordsFileSaved => '已保存 JSON 文件';

  @override
  String get recordsFileExportUnsupported => '当前平台暂不支持系统文件导出，请使用复制 JSON';

  @override
  String get recordsFileExportFailed => '导出文件失败';

  @override
  String get recordsFileReadFailed => '读取 JSON 文件内容失败';

  @override
  String get recordsFileImportUnsupported => '当前平台暂不支持系统文件选择，请使用粘贴 JSON';

  @override
  String get recordsFileImportFailed => '导入文件失败';

  @override
  String get recordsFileDownloadStarted => '已触发 JSON 文件下载';

  @override
  String recordsFileBrowserExportFailed(String error) {
    return '浏览器导出失败：$error';
  }

  @override
  String get recordsFileBrowserReadFailed => '读取文件内容失败';

  @override
  String get recordsFileBrowserReadError => '读取文件出错';

  @override
  String recordsFileBrowserPickFailed(String error) {
    return '浏览器选择文件失败：$error';
  }

  @override
  String get artGalleryTitle => '美术图鉴';

  @override
  String get artMascots => '吉祥物';

  @override
  String get artAnimals => '动物';

  @override
  String get artGameIcons => '游戏图标';

  @override
  String get animalElephant => '大象';

  @override
  String get animalLion => '狮子';

  @override
  String get animalTiger => '老虎';

  @override
  String get animalLeopard => '豹子';

  @override
  String get animalWolf => '灰狼';

  @override
  String get animalDog => '小狗';

  @override
  String get animalCat => '小猫';

  @override
  String get animalMouse => '老鼠';

  @override
  String get animalRabbit => '兔子';

  @override
  String get animalPanda => '熊猫';

  @override
  String get animalFrog => '青蛙';

  @override
  String get animalPig => '小猪';

  @override
  String get animalBear => '小熊';

  @override
  String get animalChick => '小鸡';

  @override
  String get animalFox => '狐狸';

  @override
  String get animalCow => '奶牛';

  @override
  String get animalMonkey => '猴子';

  @override
  String get animalKoala => '考拉';

  @override
  String get animalPenguin => '企鹅';

  @override
  String get animalOwl => '猫头鹰';

  @override
  String get animalMole => '地鼠';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '趣玩島';

  @override
  String get homeGreetingLateNight => '夜深啦，早點睡喔';

  @override
  String get homeGreetingMorning => '早安！今天想玩什麼呢？';

  @override
  String get homeGreetingNoon => '中午好！記得睡個午覺喔';

  @override
  String get homeGreetingAfternoon => '下午好！來挑戰一下吧';

  @override
  String get homeGreetingEvening => '晚上好！再玩一局？';

  @override
  String get homeCategoryAll => '全部';

  @override
  String get categoryBoard => '棋類對戰';

  @override
  String get categoryPuzzle => '益智燒腦';

  @override
  String get categoryArcade => '手速反應';

  @override
  String get commonStart => '開始遊戲';

  @override
  String get commonCancel => '取消';

  @override
  String get commonGotIt => '知道啦';

  @override
  String get commonKeepPlaying => '繼續玩';

  @override
  String get commonExit => '離開';

  @override
  String get commonRestart => '重新開始';

  @override
  String get commonHome => '回首頁';

  @override
  String get commonPlayAgain => '再來一局';

  @override
  String get commonUndo => '悔棋';

  @override
  String get commonHint => '提示';

  @override
  String get commonThinking => '思考中…';

  @override
  String get commonComputer => '電腦';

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
  String get commonYouWin => '你贏啦！';

  @override
  String get commonSoClose => '差一點點！';

  @override
  String get commonTryAgain => '再試一次吧～';

  @override
  String commonWins(String name) {
    return '$name贏啦！';
  }

  @override
  String commonWinsReason(String name, String reason) {
    return '$name獲勝 · $reason';
  }

  @override
  String commonWinsSimple(String name) {
    return '$name勝';
  }

  @override
  String commonThinkingRole(String role) {
    return '$role 思考中…';
  }

  @override
  String commonTurnRole(String role) {
    return '$role · 該你囉';
  }

  @override
  String commonHowToPlay(String title) {
    return '$title 怎麼玩';
  }

  @override
  String get commonScoreLabel => '分數';

  @override
  String get commonBestLabel => '最高';

  @override
  String get commonTimeLabel => '用時';

  @override
  String get commonLevelLabel => '難度';

  @override
  String get commonHintsLabel => '提示';

  @override
  String get commonMovesLabel => '步數';

  @override
  String get commonStarsLabel => '星星';

  @override
  String get commonPointsLabel => '積分';

  @override
  String get commonFruitLabel => '水果';

  @override
  String get commonLengthLabel => '長度';

  @override
  String get commonMaxLabel => '最大';

  @override
  String get commonResultWin => '勝利';

  @override
  String get commonResultDraw => '平局';

  @override
  String get commonResultLose => '惜敗';

  @override
  String get commonChampion => '冠軍';

  @override
  String get commonRunnerUp => '亞軍';

  @override
  String get commonThirdPlace => '季軍';

  @override
  String get exitGameTitle => '要離開遊戲嗎？';

  @override
  String get exitGameMessage => '別擔心，你的遊戲進度已自動儲存～\n下次進來可以繼續玩喔！';

  @override
  String get restartGameTitle => '要重新開始嗎？';

  @override
  String get restartGameMessage => '這一局的進度將會重設，\n確定要重新開始嗎？';

  @override
  String get parentGateTitle => '請家長回答';

  @override
  String get parentGateReasonDefault => '進入家長中心';

  @override
  String get parentGateReasonContinue => '繼續遊戲';

  @override
  String get volumeOff => '已關';

  @override
  String get resultNewRecordChampion => '新紀錄 · 冠軍！';

  @override
  String get resultChampion => '登上冠軍獎台！';

  @override
  String get resultRunnerUp => '登上亞軍獎台！';

  @override
  String get resultThird => '登上季軍獎台！';

  @override
  String get resultNewRecord => '新紀錄！';

  @override
  String get setupModeTitle => '對戰方式';

  @override
  String get setupVsAi => '和電腦玩';

  @override
  String get setupDuo => '兩人對戰';

  @override
  String get setupLevelTitle => '電腦難度';

  @override
  String get setupFirstTitle => '誰先走';

  @override
  String get setupHumanFirst => '我先走';

  @override
  String get setupAiFirst => '電腦先走';

  @override
  String get levelEasy => '簡單 ★';

  @override
  String get levelNormal => '普通 ★★';

  @override
  String get levelHard => '困難 ★★★';

  @override
  String get modeVsAi => '人機對戰';

  @override
  String get modeDuo => '雙人對戰';

  @override
  String modeVsAiWithLevel(String level) {
    return '人機·$level';
  }

  @override
  String get partySeatsTitle => '幾個人玩';

  @override
  String get partyHumansTitle => '其中真人玩家';

  @override
  String partyPlayerCount(int n) {
    return '$n 人';
  }

  @override
  String partySameScreen(int n) {
    return '$n人同螢幕';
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
    return '$name搶先了一步，再試一次吧～';
  }

  @override
  String get playTimeRestTitle => '讓眼睛休息一下吧';

  @override
  String playTimeRestMessage(int minutes) {
    return '已經玩了 $minutes 分鐘囉～\n看看遠方、喝口水、伸個懶腰！';
  }

  @override
  String get playTimeParentUnlock => '家長解鎖';

  @override
  String commonTryAgainWithReason(String reason) {
    return '$reason，再試一次吧～';
  }

  @override
  String get gameTictactoeName => '井字棋';

  @override
  String get gameTictactoeTagline => '三個連一線就贏';

  @override
  String get gameTictactoePlayers => '1-2人';

  @override
  String get gameTictactoeAge => '4歲+';

  @override
  String get gameTictactoeRule1 => '兩人輪流在 3×3 的格子裡畫上自己的記號：叉叉或圈圈。';

  @override
  String get gameTictactoeRule2 => '誰先把三個記號連成一條線（橫、直、斜都可以）就贏啦！';

  @override
  String get gameTictactoeRule3 => '格子畫滿了還沒人連成線，就是平局。';

  @override
  String get gameTictactoeRule4 => '小訣竅：先佔中間的格子，比較容易贏喔。';

  @override
  String get gameGomokuName => '五子棋';

  @override
  String get gameGomokuTagline => '五顆連一線';

  @override
  String get gameGomokuPlayers => '1-2人';

  @override
  String get gameGomokuAge => '5歲+';

  @override
  String get gameGomokuRule1 => '黑棋先下，兩人輪流把棋子放在線的交叉點上。';

  @override
  String get gameGomokuRule2 => '誰先把五顆自己的棋子連成一條線（橫、直、斜）就贏啦！';

  @override
  String get gameGomokuRule3 => '按住棋盤可以預覽位置，放開手指才會落子。';

  @override
  String get gameGomokuRule4 => '要一邊連自己的棋，一邊擋住對方快連成的線喔。';

  @override
  String get gameGomokuRule5 => '小朋友可以先選 9×9 的小棋盤練習。';

  @override
  String get gameWeiqiName => '圍棋';

  @override
  String get gameWeiqiTagline => '圍地吃子 · 棋逢對手';

  @override
  String get gameWeiqiPlayers => '1-2人';

  @override
  String get gameWeiqiAge => '6歲+';

  @override
  String get gameWeiqiRule1 => '黑棋先下，兩人輪流把棋子放在交叉點上，落子後不能移動。';

  @override
  String get gameWeiqiRule2 => '棋子上下左右相連的空點叫做「氣」。把對方棋子的氣全部堵住，就可以把它們提掉！';

  @override
  String get gameWeiqiRule3 => '不能下在沒有氣的地方（自殺），除非這一步剛好能提掉對方的棋子。';

  @override
  String get gameWeiqiRule4 => '打劫規則：剛被對方提掉一顆子時，不能立刻在同一位置回提，要先去別處下一手。';

  @override
  String get gameWeiqiRule5 => '覺得沒地方好下時，可以點「停一手」。雙方連續停一手就結束，按棋子和圍住的空地數子算勝負！';

  @override
  String get gameWeiqiRule6 =>
      '打開棋盤上方的「氣數」開關，可以直接看到每塊棋還剩幾口氣（紅字表示只剩 1 口氣，要小心被吃喔）。';

  @override
  String get gameWeiqiRule7 => '小朋友可以先選 9×9 的小棋盤練習。';

  @override
  String get gameXiangqiName => '象棋';

  @override
  String get gameXiangqiTagline => '楚河漢界大對決';

  @override
  String get gameXiangqiPlayers => '1-2人';

  @override
  String get gameXiangqiAge => '6歲+';

  @override
  String get gameXiangqiRule1 => '紅方先走，雙方輪流走一步，把對方的「將／帥」逼得無路可走就贏了。';

  @override
  String get gameXiangqiRule2 => '車走直線，不限格數；馬走「日」字，前面有子擋住（蹩馬腿）就不能走。';

  @override
  String get gameXiangqiRule3 => '相／象走「田」字，田字中心有子不能走，而且不能過河。';

  @override
  String get gameXiangqiRule4 => '仕／士只能在九宮裡斜走一步；將／帥只能在九宮裡直走一步，兩個老將不能面對面。';

  @override
  String get gameXiangqiRule5 => '炮平時和車一樣走，吃子時必須隔著一個棋子「翻山」去吃。';

  @override
  String get gameXiangqiRule6 => '兵／卒只能向前，過了河以後還能左右走，但永遠不能後退。';

  @override
  String get gameXiangqiRule7 => '點一下自己的棋子，綠點就是能走的地方，紅圈表示可以吃掉對方。';

  @override
  String get gameJungleName => '鬥獸棋';

  @override
  String get gameJungleTagline => '大象老鼠誰厲害';

  @override
  String get gameJunglePlayers => '1-2人';

  @override
  String get gameJungleAge => '5歲+';

  @override
  String get gameJungleRule1 =>
      '每隻動物都有戰鬥力數字：象8 > 獅7 > 虎6 > 豹5 > 狼4 > 狗3 > 貓2 > 鼠1。';

  @override
  String get gameJungleRule2 => '每次走一格（上下左右），數字大的可以吃掉數字一樣或更小的動物。';

  @override
  String get gameJungleRule3 => '小老鼠能鑽進象鼻子吃掉大象，但大象吃不了老鼠！';

  @override
  String get gameJungleRule4 => '只有老鼠會游泳；獅子和老虎能直接跳過河，但河裡有老鼠擋著就跳不過去。';

  @override
  String get gameJungleRule5 => '對方家門口的陷阱裡，誰都能把掉進去的動物吃掉。';

  @override
  String get gameJungleRule6 => '先衝進對方的獸穴（小房子）就贏啦！';

  @override
  String get gameJunqiName => '軍棋';

  @override
  String get gameJunqiTagline => '翻翻棋 · 扛軍旗';

  @override
  String get gameJunqiPlayers => '1-2人';

  @override
  String get gameJunqiAge => '7歲+';

  @override
  String get gameJunqiRule1 => '開局所有棋子都背面朝上。第一個翻開的棋子是什麼顏色，你就是那一方。';

  @override
  String get gameJunqiRule2 => '每回合可以翻開一個棋子，或者走一步自己的棋子。';

  @override
  String get gameJunqiRule3 =>
      '官大的吃官小的：司令 > 軍長 > 師長 > 旅長 > 團長 > 營長 > 連長 > 排長 > 工兵，一樣大就同歸於盡。';

  @override
  String get gameJunqiRule4 => '炸彈碰到誰都會一起消失；地雷和軍旗不能移動，碰到地雷的棋子會被炸掉，只有工兵能排雷。';

  @override
  String get gameJunqiRule5 => '黑白條紋的是鐵路，可以一口氣走很遠；工兵在鐵路上還能轉彎。';

  @override
  String get gameJunqiRule6 => '圓圈是行營，躲在裡面不會被吃。扛走對方的軍旗就贏啦！';

  @override
  String get gameCheckersName => '跳棋';

  @override
  String get gameCheckersTagline => '彈珠連連跳回家';

  @override
  String get gameCheckersPlayers => '2-6人';

  @override
  String get gameCheckersAge => '5歲+';

  @override
  String get gameCheckersRule1 => '每個人有 10 顆彈珠，目標是把它們全部搬到正對面的三角營地。';

  @override
  String get gameCheckersRule2 => '彈珠可以走到旁邊的空洞裡，一次走一步。';

  @override
  String get gameCheckersRule3 => '如果旁邊有任何顏色的彈珠，而且它後面是空洞，就可以跳過去！';

  @override
  String get gameCheckersRule4 => '跳過去以後還能接著跳，一口氣連跳好多次。';

  @override
  String get gameCheckersRule5 => '誰先把對面營地填滿就贏啦！';

  @override
  String get gameCheckersRule6 => '走錯了可以點悔棋按鈕退回上一步。';

  @override
  String get gameLudoName => '飛行棋';

  @override
  String get gameLudoTagline => '擲骰子 起飛啦';

  @override
  String get gameLudoPlayers => '2-4人';

  @override
  String get gameLudoAge => '4歲+';

  @override
  String get gameLudoRule1 =>
      '點骰子擲出點數，擲到 1、3、6 飛機停到起飛區，擲到 5 直接飛上跑道；起飛後要等下一次擲骰才能走。連擲三個 6 會被罰，最遠的飛機回機庫。';

  @override
  String get gameLudoRule2 => '擲到 6（包括起飛時）還能再擲一次，但連擲三個 6 就不算啦！';

  @override
  String get gameLudoRule3 => '飛機按點數一格一格往前飛；停在和自己同色的格子上，會再往前跳 4 格。';

  @override
  String get gameLudoRule4 => '停在帶小飛機圖案的格子上，可以沿著虛線一下子飛過去！';

  @override
  String get gameLudoRule5 => '停在別人飛機的格子上，會把它撞回機場。';

  @override
  String get gameLudoRule6 => '飛進自己顏色的跑道，點數剛好才能到達中心，多出來的會往回退。';

  @override
  String get gameLudoRule7 => '所有飛機都到家就贏啦！';

  @override
  String get gameSnakeName => '貪吃蛇';

  @override
  String get gameSnakeTagline => '吃水果 長長長';

  @override
  String get gameSnakePlayers => '1人';

  @override
  String get gameSnakeAge => '5歲+';

  @override
  String get gameSnakeRule1 => '開始時小蛇會等你。在棋盤上滑動手指，或者按方向鍵，牠才出發。';

  @override
  String get gameSnakeRule2 => '吃到水果小蛇會變長，還能得 10 分。';

  @override
  String get gameSnakeRule3 => '每吃 5 個水果會出現金色星星，趕快去吃能得 50 分！';

  @override
  String get gameSnakeRule4 => '小心別撞到牆（選了「可以穿牆」就不怕）和自己的身體。';

  @override
  String get gameSnakeRule5 => '小蛇越長跑得越快，加油衝高分！';

  @override
  String get gameReversiName => '黑白棋';

  @override
  String get gameReversiTagline => '夾住就翻面';

  @override
  String get gameReversiPlayers => '1-2人';

  @override
  String get gameReversiAge => '6歲+';

  @override
  String get gameReversiRule1 => '黑棋先下。下的棋子要和自己的另一顆棋子把對方的棋子「夾」在中間。';

  @override
  String get gameReversiRule2 => '被夾住的對方棋子會全部翻面，變成你的顏色！';

  @override
  String get gameReversiRule3 => '橫、直、斜都可以夾，一次能翻好多顆。';

  @override
  String get gameReversiRule4 => '棋盤上的小白點就是可以下的地方；沒地方下時會自動跳過。';

  @override
  String get gameReversiRule5 => '下滿或者都沒地方下時，誰的棋子多誰就贏。四個角最珍貴喔！';

  @override
  String get gameConnect4Name => '四子棋';

  @override
  String get gameConnect4Tagline => '投幣連四顆';

  @override
  String get gameConnect4Players => '1-2人';

  @override
  String get gameConnect4Age => '4歲+';

  @override
  String get gameConnect4Rule1 => '兩人輪流把棋子投進一列，棋子會掉到最下面。';

  @override
  String get gameConnect4Rule2 => '先把四顆自己的棋子連成一條線（橫、直、斜）就贏啦！';

  @override
  String get gameConnect4Rule3 => '手指按住可以先看看棋子會掉到哪裡，放開才投下去。';

  @override
  String get gameConnect4Rule4 => '別忘了擋住對方快要連成的線！';

  @override
  String get gameMerge2048Name => '2048';

  @override
  String get gameMerge2048Tagline => '滑動合併 衝向 2048';

  @override
  String get gameMerge2048Players => '1人';

  @override
  String get gameMerge2048Age => '6歲+';

  @override
  String get gameMerge2048Rule1 => '上下左右滑動螢幕，所有數字方塊會一起往那個方向滑。';

  @override
  String get gameMerge2048Rule2 => '兩個相同的數字撞在一起，會合成一個更大的數字（2+2=4，4+4=8……）。';

  @override
  String get gameMerge2048Rule3 => '每次滑動之後，空地上會冒出一個新的 2 或 4。';

  @override
  String get gameMerge2048Rule4 => '合成出 2048 就贏啦！之後還可以繼續衝更高的分數。';

  @override
  String get gameMerge2048Rule5 => '方塊把格子佔滿、又沒有能合併的時候，遊戲就結束了。';

  @override
  String get gameMerge2048Rule6 => '滑錯了不要緊，點右上角的復原按鈕可以退回上一步。';

  @override
  String get gameSudokuName => '數獨';

  @override
  String get gameSudokuTagline => '1到9 不重複';

  @override
  String get gameSudokuPlayers => '1人';

  @override
  String get gameSudokuAge => '7歲+';

  @override
  String get gameSudokuRule1 =>
      '把 1 到 9 填進空格，讓每一行、每一列、每個粗線框起來的 3×3 小宮裡，數字都不重複。';

  @override
  String get gameSudokuRule2 => '先點一個空格，再點下面的數字鍵填進去；再點一次同樣的數字可以擦掉。';

  @override
  String get gameSudokuRule3 => '填錯重複的數字會變紅，提醒你檢查一下。';

  @override
  String get gameSudokuRule4 => '點鉛筆按鈕可以切換成「記筆記」，在格子裡寫下可能的小數字。';

  @override
  String get gameSudokuRule5 => '實在想不出來，就點燈泡按鈕要一個提示，但是星星會少一顆喔。';

  @override
  String get gameSudokuRule6 => '填錯了也沒關係，點復原按鈕可以隨時退回上一步。';

  @override
  String get gamePusherName => '推幣機';

  @override
  String get gamePusherTagline => '投幣推下大獎';

  @override
  String get gamePusherPlayers => '1人';

  @override
  String get gamePusherAge => '4歲+';

  @override
  String get gamePusherRule1 => '在棋盤上拖動手指選好位置，放開（或點「投幣」）就會掉下一枚硬幣。';

  @override
  String get gamePusherRule2 => '觀察推板進退，把硬幣投到幣堆後方；上層硬幣失去支撐會落到下層。';

  @override
  String get gamePusherRule3 => '硬幣被推下邊緣掉進托盤，就是你贏到的！贏到的硬幣還能接著投。';

  @override
  String get gamePusherRule4 => '金幣值 3 個幣，粉色寶石值 5 個幣，快把它們推下來吧！';

  @override
  String get gamePusherRule5 => '兩側條紋槽會回收硬幣，不返幣；只有前方落幣槽計入收穫。';

  @override
  String get gamePusherRule6 => '街機模式不限時，可以隨時收幣結算；挑戰模式限時 90 秒。';

  @override
  String get gamePusherRule7 => '硬幣用完或結束投幣後，推板歸位並等待硬幣落穩，再結算收穫。';

  @override
  String get gameDanzhuName => '彈珠機';

  @override
  String get gameDanzhuTagline => '拉桿發射 贏大獎';

  @override
  String get gameDanzhuPlayers => '1人';

  @override
  String get gameDanzhuAge => '5歲+';

  @override
  String get gameDanzhuRule1 => '先點 +1、+5 或 +10 投入至少 5 顆彈珠；出發前點「退珠」可以隨時取回。';

  @override
  String get gameDanzhuRule2 => '點「開始」抽取本輪幸運倍率，對應顏色的獎孔燈會全部點亮。';

  @override
  String get gameDanzhuRule3 => '向下拖動（或輕點）右側拉桿蓄力，放開把鋼珠發射進釘陣！';

  @override
  String get gameDanzhuRule4 => '鋼珠落進亮燈的獎孔，就能贏得「投入數 × 倍率」的彈珠，還有機會掉出幸運積分卡。';

  @override
  String get gameDanzhuRule5 => '隨時可以點下方的「結算領獎」看看本次收穫和星星評價，中途離開也會自動儲存進度。';

  @override
  String get gameTictactoeTeamCross => '叉叉隊';

  @override
  String get gameTictactoeTeamCircle => '圈圈隊';

  @override
  String get gameTictactoeLineReason => '三個連成一條線';

  @override
  String get gameTictactoeBoardFullReason => '棋盤下滿啦';

  @override
  String get gameGomokuBlack => '黑棋';

  @override
  String get gameGomokuWhite => '白棋';

  @override
  String get gameGomokuFiveInRowReason => '五子連珠';

  @override
  String get gameGomokuBoardFullReason => '棋盤下滿啦';

  @override
  String get gameGomokuBoardSize => '棋盤大小';

  @override
  String get gameGomokuSizeSmall => '小 9×9';

  @override
  String get gameGomokuSizeMedium => '中 13×13';

  @override
  String get gameGomokuSizeLarge => '大 15×15';

  @override
  String get gameWeiqiBlack => '黑棋';

  @override
  String get gameWeiqiWhite => '白棋';

  @override
  String gameWeiqiScore(String black, String white) {
    return '黑 $black 目 · 白 $white 目';
  }

  @override
  String get gameWeiqiBoardSize => '棋盤大小';

  @override
  String get gameWeiqiSizeSmall => '小 9×9';

  @override
  String get gameWeiqiSizeMedium => '中 13×13';

  @override
  String get gameWeiqiSizeStandard => '標準 19×19';

  @override
  String get gameWeiqiLibertiesTitle => '顯示氣數';

  @override
  String get gameWeiqiLibertiesOff => '關閉';

  @override
  String get gameWeiqiLibertiesOn => '開啟';

  @override
  String get gameWeiqiLibertiesShort => '氣數';

  @override
  String get gameWeiqiSwitchOn => '開';

  @override
  String get gameWeiqiSwitchOff => '關';

  @override
  String get gameWeiqiPass => '停一手';

  @override
  String get gameWeiqiHintPass => '建議：停一手';

  @override
  String get gameWeiqiBothPass => '雙方停一手，數子結算！';

  @override
  String get gameWeiqiPassBlack => '黑棋停一手';

  @override
  String get gameWeiqiPassWhite => '白棋停一手';

  @override
  String gameWeiqiCaptureFlash(int n) {
    return '提掉 $n 子！';
  }

  @override
  String gameWeiqiCapturesLabel(int n) {
    return '提 $n';
  }

  @override
  String gameWeiqiKomi(String komi) {
    return '貼 $komi 目';
  }

  @override
  String get gameWeiqiKoWarning => '打劫，不能立刻提回！';

  @override
  String get gameWeiqiSuicideWarning => '禁著點，不能自殺喔！';

  @override
  String get gameXiangqiRed => '紅方';

  @override
  String get gameXiangqiBlack => '黑方';

  @override
  String get gameXiangqiCheckmateReason => '將死對方';

  @override
  String get gameXiangqiStalemateReason => '對方無棋可走（困斃）';

  @override
  String get gameXiangqiRepetitionReason => '同一局面出現三次';

  @override
  String get gameXiangqiQuietReason => '六十回合沒有吃子';

  @override
  String get gameXiangqiCheck => '將軍！';

  @override
  String gameReversiBlackScore(int n) {
    return '黑棋 $n';
  }

  @override
  String gameReversiWhiteScore(int n) {
    return '白棋 $n';
  }

  @override
  String gameReversiScore(String black, String white) {
    return '$black 比 $white';
  }

  @override
  String get gameReversiSkipWhite => '白棋沒地方下，跳過！';

  @override
  String get gameReversiSkipBlack => '黑棋沒地方下，跳過！';

  @override
  String get gameConnect4Red => '紅色';

  @override
  String get gameConnect4Yellow => '黃色';

  @override
  String get gameConnect4LineReason => '四顆連成一條線';

  @override
  String get gameConnect4BoardFullReason => '格子都放滿啦';

  @override
  String get gameJungleSideRed => '紅隊';

  @override
  String get gameJungleSideBlue => '藍隊';

  @override
  String get gameJungleWinDen => '衝進了對方的獸穴';

  @override
  String get gameJungleWinNoMoves => '對方無路可走';

  @override
  String get gameJungleDrawQuiet => '五十回合沒有吃子';

  @override
  String get gameJungleMouseEatsElephant => '老鼠吃大象！';

  @override
  String get gameJungleLionJumpsRiver => '獅子跳河！';

  @override
  String get gameJungleTigerJumpsRiver => '老虎跳河！';

  @override
  String get gameJunqiSideRed => '紅方';

  @override
  String get gameJunqiSideBlue => '藍方';

  @override
  String get gameJunqiFirstMover => '先手';

  @override
  String get gameJunqiSecondMover => '後手';

  @override
  String get gameJunqiWinFlag => '扛走了對方的軍旗';

  @override
  String get gameJunqiWinNoMoves => '對方沒有能走的棋了';

  @override
  String get gameJunqiDrawQuiet => '四十回合沒有吃子';

  @override
  String get gameJunqiFlashTrade => '同歸於盡！';

  @override
  String get gameJunqiFlashBomb => '轟！';

  @override
  String get gameJunqiFlashMine => '踩到地雷！';

  @override
  String get gameJunqiFlashDig => '工兵排雷！';

  @override
  String get gameJunqiFlashFlag => '扛旗！';

  @override
  String get gameCheckersCampRed => '紅色';

  @override
  String get gameCheckersCampYellow => '黃色';

  @override
  String get gameCheckersCampGreen => '綠色';

  @override
  String get gameCheckersCampBlue => '藍色';

  @override
  String get gameCheckersCampPurple => '紫色';

  @override
  String get gameCheckersCampOrange => '橙色';

  @override
  String get gameCheckersWinAllHome => '彈珠全部跳進了對面的營地';

  @override
  String get gameCheckersWinFarthest => '走得最遠';

  @override
  String get gameLudoColorRed => '紅色';

  @override
  String get gameLudoColorYellow => '黃色';

  @override
  String get gameLudoColorBlue => '藍色';

  @override
  String get gameLudoColorGreen => '綠色';

  @override
  String get gameLudoProgressRestored => '已恢復上次遊戲進度';

  @override
  String get gameLudoWinAllHome => '所有飛機都安全到家';

  @override
  String get gameLudoTripleSix => '三連六！罰回機庫';

  @override
  String get gameLudoNoMoves => '沒有能走的飛機';

  @override
  String get gameLudoTakeoff => '起飛！';

  @override
  String get gameLudoJump => '跳！';

  @override
  String get gameLudoFly => '飛越！';

  @override
  String get gameLudoHome => '到家啦！';

  @override
  String get gameLudoBomb => '航線轟炸！把對手炸回家！';

  @override
  String get gameLudoCrash => '撞機！';

  @override
  String get gameLudoPlanesTitle => '每人幾架飛機';

  @override
  String get gameLudoPlanesTwo => '2 架（快速）';

  @override
  String get gameLudoPlanesFour => '4 架（標準）';

  @override
  String gameLudoComputerRolling(String color) {
    return '$color電腦擲骰子…';
  }

  @override
  String gameLudoComputerThinking(String color) {
    return '$color電腦在想…';
  }

  @override
  String get gameLudoTapDice => '點一下骰子！';

  @override
  String get gameLudoNeedTakeoffRoll => '要擲到 1、3、5 或 6 才能起飛喔';

  @override
  String get gameLudoTapPlane => '點一架發光的飛機';

  @override
  String get gameSnakeSpeedTitle => '速度';

  @override
  String get gameSnakeSpeedSlow => '慢慢爬 🐢';

  @override
  String get gameSnakeSpeedNormal => '普通';

  @override
  String get gameSnakeSpeedFast => '飛快 ⚡';

  @override
  String get gameSnakeWallTitle => '牆壁';

  @override
  String get gameSnakeWallSolid => '撞牆會輸';

  @override
  String get gameSnakeWallWrap => '可以穿牆';

  @override
  String get gameSnakeControlsTitle => '操作';

  @override
  String get gameSnakeControlsBoth => '方向鍵 + 滑動';

  @override
  String get gameSnakeControlsSwipe => '只用滑動';

  @override
  String get gameSnakeSpeedLabelSlow => '慢速';

  @override
  String get gameSnakeSpeedLabelFast => '快速';

  @override
  String get gameSnakeSpeedLabelStandard => '標準';

  @override
  String gameSnakeModeClassic(String speed) {
    return '經典·$speed';
  }

  @override
  String gameSnakeModeWrap(String speed) {
    return '穿牆·$speed';
  }

  @override
  String gameSnakeSummary(int fruit, int length) {
    return '水果 $fruit · 長度 $length';
  }

  @override
  String get gameSnakeWinTitle => '好厲害！';

  @override
  String get gameSnakeCrashTitle => '撞到啦！';

  @override
  String get gameSnakeWinMessage => '小蛇吃得飽飽的～';

  @override
  String get gameSnakeLoseMessage => '再來一次，吃更多水果吧';

  @override
  String get gameSnakePaused => '暫停中 · 點一下繼續';

  @override
  String get gameSnakeGo => '開始！';

  @override
  String get gameSnakeReadyHint => '按方向鍵或滑動開始';

  @override
  String get gameMerge2048BoardTitle => '棋盤';

  @override
  String get gameMerge2048SizeClassic => '經典 4×4';

  @override
  String get gameMerge2048SizeRelaxed => '輕鬆 5×5';

  @override
  String gameMerge2048Summary(int tile) {
    return '最大方塊 $tile';
  }

  @override
  String get gameMerge2048WinTitle => '2048 達成！';

  @override
  String get gameMerge2048GreatTitle => '好厲害！';

  @override
  String get gameMerge2048NoSpaceTitle => '沒有空位啦';

  @override
  String get gameMerge2048WinMessage => '你合成了 2048，太棒了！';

  @override
  String get gameMerge2048LoseMessage => '再來一局，合成更大的數字吧';

  @override
  String get gameMerge2048KeepGoing => '繼續衝刺';

  @override
  String get gameMerge2048Footer => '滑動螢幕，相同的數字會合在一起';

  @override
  String get gameSudokuLevelEasy => '簡單';

  @override
  String get gameSudokuLevelNormal => '普通';

  @override
  String get gameSudokuLevelHard => '挑戰';

  @override
  String get gameSudokuSummaryNoHints => '無提示過關';

  @override
  String gameSudokuSummaryHints(int hints) {
    return '使用 $hints 次提示';
  }

  @override
  String get gameSudokuWinTitle => '解開啦！';

  @override
  String get gameSudokuWinMessageNoHints => '一個提示都沒用，太厲害了！';

  @override
  String gameSudokuWinMessageHints(int hints) {
    return '用了 $hints 次提示，下次試試不用提示吧';
  }

  @override
  String get gamePusherSetupModeTitle => '遊玩模式';

  @override
  String get gamePusherModeEndlessChoice => '街機 · 不限時';

  @override
  String get gamePusherModeTimedChoice => '90 秒挑戰';

  @override
  String get gamePusherSetupCoinsTitle => '起始硬幣';

  @override
  String get gamePusherCoins20 => '20 枚';

  @override
  String get gamePusherCoins30 => '30 枚';

  @override
  String get gamePusherCoins40 => '40 枚';

  @override
  String get gamePusherSetupSpeedTitle => '推板速度';

  @override
  String get gamePusherSpeedSlow => '慢慢推 🐢';

  @override
  String get gamePusherSpeedNormal => '普通';

  @override
  String get gamePusherSpeedFast => '飛快 ⚡';

  @override
  String get gamePusherModeTimed => '90秒挑戰';

  @override
  String get gamePusherModeArcade => '街機模式';

  @override
  String gamePusherSummary(int gems, int lost) {
    return '寶石 $gems · 回收 $lost';
  }

  @override
  String get gamePusherResultTimeUp => '挑戰完成';

  @override
  String get gamePusherResultOutOfCoins => '硬幣用完啦';

  @override
  String get gamePusherResultGain => '本次收穫';

  @override
  String gamePusherResultMessage(int score) {
    return '收穫了 $score 個幣，瞄準落點再來一局吧！';
  }

  @override
  String get gamePusherLabelWon => '贏得';

  @override
  String get gamePusherLabelGems => '寶石';

  @override
  String get gamePusherLabelRecycled => '回收';

  @override
  String gamePusherChipHeld(int n) {
    return '手上 $n';
  }

  @override
  String gamePusherChipWon(int n) {
    return '贏得 $n';
  }

  @override
  String get gamePusherChipPaused => '已暫停';

  @override
  String get gamePusherChipSettling => '等待落幣…';

  @override
  String gamePusherChipTime(int n) {
    return '時間 $n';
  }

  @override
  String gamePusherChipBest(int n) {
    return '最高 $n';
  }

  @override
  String get gamePusherHintPaused => '點擊播放按鈕繼續';

  @override
  String get gamePusherHintSettling => '推板歸位後結算，請稍候';

  @override
  String get gamePusherHintAim => '拖動選落點 · 放開投幣 · 側槽不返幣';

  @override
  String get gamePusherButtonDrop => '投幣！';

  @override
  String get gamePusherButtonWaiting => '等待落幣';

  @override
  String get gamePusherButtonCollect => '收幣結算';

  @override
  String get gamePusherTrayLabel => '落入前槽返幣';

  @override
  String gameDanzhuModeRounds(int n) {
    return '共 $n 輪';
  }

  @override
  String gameDanzhuSummary(int cards, int remaining) {
    return '積分卡 $cards · 餘珠 $remaining';
  }

  @override
  String get gameDanzhuResultOutOfBeads => '彈珠用完啦';

  @override
  String get gameDanzhuResultGain => '本次收穫';

  @override
  String gameDanzhuResultMessage(int score, int cards) {
    return '一共贏了 $score 顆彈珠，收集 $cards 張積分卡！';
  }

  @override
  String get gameDanzhuLabelWon => '贏得';

  @override
  String get gameDanzhuLabelCards => '積分卡';

  @override
  String get gameDanzhuLabelRemaining => '餘珠';

  @override
  String get gameDanzhuBadgeEmpty => '珠量耗盡';

  @override
  String get gameDanzhuBadgeInsert => '投珠';

  @override
  String get gameDanzhuBadgeWeakPull => '拉力不足';

  @override
  String get gameDanzhuBadgeLocked => '倍率已鎖定';

  @override
  String get gameDanzhuBadgeRunning => '進行中';

  @override
  String get gameDanzhuBadgeReturning => '回收中';

  @override
  String get gameDanzhuLabelSettling => '結算中';

  @override
  String get gameDanzhuBadgeDone => '已完成';

  @override
  String gameDanzhuStatusEmpty(int n) {
    return '餘珠不足 $n 顆，點「結算領獎」或重新開始吧！';
  }

  @override
  String gameDanzhuStatusInsert(int n) {
    return '投至少 $n 顆彈珠，點「開始」抽幸運倍率！';
  }

  @override
  String get gameDanzhuStatusWeakPull => '力氣小了一點，再往下拉多一些試試！';

  @override
  String get gameDanzhuStatusLocked => '幸運倍率已鎖定，向下拉動拉桿發射！';

  @override
  String get gameDanzhuStatusLaunching => '彈珠衝出去啦！';

  @override
  String get gameDanzhuStatusReturning => '彈珠正在滑回發射槽…';

  @override
  String gameDanzhuStatusWin(int n) {
    return '太棒啦！贏得 $n 顆彈珠！';
  }

  @override
  String get gameDanzhuStatusLose => '差一點點，下次一定行！';

  @override
  String get gameDanzhuStatusComplete => '本輪完成，點「再來一局」繼續玩！';

  @override
  String get gameDanzhuStatusCompleteEmpty => '彈珠用完啦，點「結算領獎」看看成績吧！';

  @override
  String gameDanzhuChipWon(int n) {
    return '贏得 $n';
  }

  @override
  String gameDanzhuChipBest(int n) {
    return '最高 $n';
  }

  @override
  String get gameDanzhuButtonCashOut => '結算領獎';

  @override
  String get gameDanzhuPanelField => '物理場';

  @override
  String get gameDanzhuPanelInsert => '投 珠 區';

  @override
  String get gameDanzhuPanelLever => '拉 桿';

  @override
  String get gameDanzhuButtonStart => '開始';

  @override
  String get gameDanzhuWinFlash => '中獎！';

  @override
  String gameDanzhuCardsPill(int n) {
    return '積分卡 $n';
  }

  @override
  String get gameDanzhuMultiplierUndecided => '倍率未定';

  @override
  String gameDanzhuMultiplierValue(int n) {
    return '$n倍';
  }

  @override
  String gameDanzhuGateLabel(int n) {
    return '$n倍獎孔';
  }

  @override
  String gameDanzhuGateLit(int n) {
    return '$n倍獎孔，已點亮';
  }

  @override
  String gameDanzhuGateSelected(int n) {
    return '$n倍獎孔，目前倍率';
  }

  @override
  String get gameDanzhuBeadUnit => '顆';

  @override
  String get gameDanzhuButtonRefund => '退珠';

  @override
  String get gameDanzhuPlungerSemantics => '向下拉動彈簧拉桿發射';

  @override
  String get gameDanzhuPlungerDisabled => '拉桿已停用';

  @override
  String get gameDanzhuPlungerHint => '點擊快速發射，或向下拖動蓄力';

  @override
  String get gameDanzhuLeverLocked => '鎖定';

  @override
  String get gameDanzhuLeverPullMe => '拉我';

  @override
  String gameDanzhuTraySemantics(int beads, int cards) {
    return '獎勵托盤，獎勵珠 $beads，積分卡 $cards';
  }

  @override
  String get gameDanzhuTrayBeadsLabel => '出 珠 口';

  @override
  String gameDanzhuTrayBeadsCount(int n) {
    return '獎勵珠 $n';
  }

  @override
  String get gameDanzhuTrayCardsLabel => '出 卡 口';

  @override
  String get gameDanzhuCardFace => '幸運獎卡';

  @override
  String get gameDanzhuCardCollectSemantics => '積分卡已從出卡口送出，點擊收集';

  @override
  String get gameDanzhuPayoutMouth => '獎勵出珠口';

  @override
  String get gameDanzhuPhaseInserting => '投入彈珠';

  @override
  String get gameDanzhuPhaseArmed => '拉動拉桿';

  @override
  String get gameDanzhuPhaseLaunching => '彈珠飛行中';

  @override
  String get gameDanzhuPhaseReturning => '返回出口';

  @override
  String get gameDanzhuPhasePayout => '正在發放獎勵';

  @override
  String get gameDanzhuPhaseComplete => '本輪完成';

  @override
  String get gameDanzhuActionReleaseLever => '放開拉桿';

  @override
  String get gameDanzhuActionWait => '等待結果';

  @override
  String get gameDanzhuActionPayout => '獎勵發放中';

  @override
  String get parentsTitle => '家長中心';

  @override
  String get parentsSoundSection => '聲音與震動';

  @override
  String get parentsSoundEffects => '遊戲音效';

  @override
  String get parentsBackgroundMusic => '背景音樂';

  @override
  String get parentsHaptics => '觸感震動';

  @override
  String get parentsVolumeLabel => '應用程式音量';

  @override
  String get parentsEyeBreakTitle => '護眼提醒';

  @override
  String get parentsEyeBreakDescription => '連續遊玩到設定時間後，會提醒孩子休息，需要家長解鎖才能繼續。';

  @override
  String get parentsEyeBreakOff => '關閉';

  @override
  String parentsEyeBreakMinutes(int n) {
    return '$n 分鐘';
  }

  @override
  String get parentsGameTimeTitle => '遊戲時長';

  @override
  String get parentsPrivacyTitle => '隱私與安全';

  @override
  String get parentsPrivacyOffline => '完全離線運作，不需連網、也不需要帳號。';

  @override
  String get parentsPrivacyNoData => '不收集、不上傳任何個人資訊或使用資料。';

  @override
  String get parentsPrivacyNoAds => '沒有廣告，沒有內購，沒有外部連結。';

  @override
  String get parentsPrivacyLocalRecords => '遊戲紀錄只儲存在本機，可隨時清除。';

  @override
  String get parentsRecordsTitle => '遊戲紀錄';

  @override
  String parentsRecordsSummary(int stars, int rounds) {
    return '目前共獲得 $stars 顆星星，已記錄 $rounds 局對戰。';
  }

  @override
  String get parentsExportJson => '匯出 JSON';

  @override
  String get parentsImportJson => '匯入 JSON';

  @override
  String get parentsClearAllRecords => '清除全部紀錄';

  @override
  String get parentsClearAllTitle => '清除全部紀錄？';

  @override
  String get parentsClearAllMessage => '星星、最佳成績和遊戲時間都會被清空，無法復原。';

  @override
  String get parentsClearConfirm => '清除';

  @override
  String get parentsPlayTimeZero => '0 分鐘';

  @override
  String get parentsPlayTimeUnderMinute => '不到 1 分鐘';

  @override
  String parentsPlayTimeMinutes(int n) {
    return '$n 分鐘';
  }

  @override
  String parentsPlayTimeHours(int n) {
    return '$n 小時';
  }

  @override
  String parentsPlayTimeHoursMinutes(int h, int m) {
    return '$h 小時 $m 分鐘';
  }

  @override
  String get parentsToday => '今天';

  @override
  String get parentsLast7Days => '近 7 天';

  @override
  String get parentsAllTime => '累計';

  @override
  String parentsPlayTimeTodayTotal(String today, String total) {
    return '今天 $today · 累計 $total';
  }

  @override
  String get parentsPlayTimeFootnote => '僅統計遊戲頁面內的前景時間，只儲存在本機。';

  @override
  String get parentsAppVersion => '趣玩島 Funme v1.0.0';

  @override
  String recordsTitle(String name) {
    return '$name紀錄';
  }

  @override
  String recordsImportDone(int games, int rounds) {
    return '匯入完成：$games 款遊戲，新增 $rounds 局紀錄';
  }

  @override
  String recordsClearGameTitle(String name) {
    return '清空 $name 紀錄？';
  }

  @override
  String get recordsClearGameMessage => '這款遊戲的最佳榜、每局紀錄與星星都會被清空，建議先匯出 JSON 備份。';

  @override
  String get recordsClearConfirm => '清空';

  @override
  String get recordsSummaryPlays => '總局數';

  @override
  String get recordsSummaryReached => '達標';

  @override
  String get recordsSummaryWins => '勝場';

  @override
  String get recordsSummaryBestStars => '最高星';

  @override
  String get recordsSummaryBest => '最佳';

  @override
  String recordsTabBest(int count) {
    return '最佳榜前 10 名 ($count)';
  }

  @override
  String recordsTabHistory(int count) {
    return '每局紀錄 ($count)';
  }

  @override
  String get recordsEmptyBestTitle => '還沒有最佳紀錄喔';

  @override
  String recordsEmptyBestSubtitleScore(String name) {
    return '快去玩一局 $name，挑戰冠亞季獎台吧！';
  }

  @override
  String recordsEmptyBestSubtitleWin(String name) {
    return '贏下一局 $name，就能登上冠亞季獎台！';
  }

  @override
  String get recordsPodiumTitle => '冠亞季獎台';

  @override
  String get recordsTop3Title => '前三名詳情';

  @override
  String recordsRanksFromFourth(int end) {
    return '第 4 – $end 名';
  }

  @override
  String get recordsPodiumVacant => '虛位以待';

  @override
  String get recordsEmptyHistoryTitle => '還沒有對局紀錄';

  @override
  String get recordsEmptyHistorySubtitle => '每完成一局，結果都會自動儲存在本機，方便隨時回顧！';

  @override
  String get recordsHistoryTitle => '每局結果紀錄';

  @override
  String recordsHistoryCount(int n) {
    return '共 $n 局';
  }

  @override
  String recordsTopRank(int rank) {
    return '前 $rank 名';
  }

  @override
  String recordsMetaTime(String time) {
    return '用時 $time';
  }

  @override
  String get recordsExportTitle => '匯出 JSON 紀錄';

  @override
  String recordsExportScopeSingle(String name) {
    return '僅 $name';
  }

  @override
  String get recordsExportScopeAll => '全部遊戲';

  @override
  String recordsChipGames(int n) {
    return '$n 款遊戲';
  }

  @override
  String recordsChipBest(int n) {
    return '$n 條最佳';
  }

  @override
  String recordsChipHistory(int n) {
    return '$n 局歷史';
  }

  @override
  String recordsExportSavedFile(String fileName) {
    return '已儲存 $fileName';
  }

  @override
  String get recordsExportCancelled => '已取消儲存';

  @override
  String get recordsExportFailed => '儲存檔案失敗，可直接點「複製 JSON」';

  @override
  String get recordsExportCopied => '已複製 JSON 到剪貼簿';

  @override
  String get recordsExportSaving => '儲存中…';

  @override
  String get recordsExportSaveFile => '儲存檔案';

  @override
  String get recordsExportCopyJson => '複製 JSON';

  @override
  String get recordsImportTitle => '匯入 JSON 紀錄';

  @override
  String get recordsImportReading => '讀取中…';

  @override
  String get recordsImportPickFile => '選擇檔案';

  @override
  String get recordsImportPaste => '貼上剪貼簿';

  @override
  String recordsImportFileLoaded(String name) {
    return '已讀取檔案：$name';
  }

  @override
  String get recordsImportFileLoadedNoName => '已讀取 JSON 檔案';

  @override
  String get recordsImportPickFailed => '選擇檔案失敗，可點「貼上剪貼簿」匯入';

  @override
  String get recordsImportClipboardEmpty => '剪貼簿裡沒有文字內容';

  @override
  String get recordsImportPasted => '已從剪貼簿貼上';

  @override
  String get recordsImportHint => '選擇 .json 檔案，或在此貼上匯出的 JSON 內容…';

  @override
  String recordsImportScopeSingle(String name) {
    return '僅匯入 $name';
  }

  @override
  String recordsImportScopeAll(int n) {
    return '匯入全部 $n 款';
  }

  @override
  String get recordsImportModeTitle => '匯入方式';

  @override
  String get recordsImportModeMerge => '合併去重（建議）';

  @override
  String get recordsImportModeReplace => '覆蓋本機紀錄';

  @override
  String get recordsImportConfirm => '確認匯入';

  @override
  String recordsImportValidated(int games, int rounds, int bests) {
    return '驗證通過 · 共 $games 款遊戲，$rounds 局歷史，$bests 條最佳';
  }

  @override
  String recordsImportIncluded(String names) {
    return '包含：$names';
  }

  @override
  String recordsImportMoreGames(String list, int total) {
    return '$list 等 $total 款遊戲';
  }

  @override
  String get recordsNameSeparator => '、';

  @override
  String get recordsMetricScore => '分數';

  @override
  String get recordsMetricHarvest => '收穫';

  @override
  String get recordsMetricMarbles => '贏珠';

  @override
  String get recordsMetricTime => '用時';

  @override
  String get recordsMetricMoves => '步數';

  @override
  String get recordsUnitPoints => '分';

  @override
  String get recordsUnitCoins => '幣';

  @override
  String get recordsUnitMarbles => '珠';

  @override
  String get recordsUnitSeconds => '秒';

  @override
  String get recordsUnitMoves => '步';

  @override
  String recordsPointsValue(int n) {
    return '$n 分';
  }

  @override
  String recordsCoinsValue(int n) {
    return '$n 幣';
  }

  @override
  String recordsMarblesValue(int n) {
    return '$n 珠';
  }

  @override
  String recordsSecondsValue(int n) {
    return '$n 秒';
  }

  @override
  String recordsMovesValue(int n) {
    return '$n 步';
  }

  @override
  String get recordsOutcomeReached => '達標';

  @override
  String get recordsOutcomeSettled => '結算';

  @override
  String get recordsJsonEmpty => 'JSON 內容為空';

  @override
  String get recordsJsonInvalid => 'JSON 格式不正確，請檢查是否完整複製';

  @override
  String get recordsJsonNotObject => 'JSON 最上層結構必須是物件';

  @override
  String get recordsJsonForeign => '這不是趣玩島 (Funme) 的紀錄檔案';

  @override
  String recordsJsonVersion(int version) {
    return '不支援的紀錄檔案版本（v$version）';
  }

  @override
  String get recordsJsonNoGames => '缺少 games 紀錄資料';

  @override
  String get recordsJsonNoRecords => '檔案中沒有找到有效的遊戲紀錄';

  @override
  String get recordsJsonNoCurrentGame => '匯入檔案中不包含目前遊戲的紀錄';

  @override
  String get recordsFileSaved => '已儲存 JSON 檔案';

  @override
  String get recordsFileExportUnsupported => '目前平台暫不支援系統檔案匯出，請使用複製 JSON';

  @override
  String get recordsFileExportFailed => '匯出檔案失敗';

  @override
  String get recordsFileReadFailed => '讀取 JSON 檔案內容失敗';

  @override
  String get recordsFileImportUnsupported => '目前平台暫不支援系統檔案選擇，請使用貼上 JSON';

  @override
  String get recordsFileImportFailed => '匯入檔案失敗';

  @override
  String get recordsFileDownloadStarted => '已觸發 JSON 檔案下載';

  @override
  String recordsFileBrowserExportFailed(String error) {
    return '瀏覽器匯出失敗：$error';
  }

  @override
  String get recordsFileBrowserReadFailed => '讀取檔案內容失敗';

  @override
  String get recordsFileBrowserReadError => '讀取檔案時發生錯誤';

  @override
  String recordsFileBrowserPickFailed(String error) {
    return '瀏覽器選擇檔案失敗：$error';
  }

  @override
  String get artGalleryTitle => '美術圖鑑';

  @override
  String get artMascots => '吉祥物';

  @override
  String get artAnimals => '動物';

  @override
  String get artGameIcons => '遊戲圖示';

  @override
  String get animalElephant => '大象';

  @override
  String get animalLion => '獅子';

  @override
  String get animalTiger => '老虎';

  @override
  String get animalLeopard => '豹子';

  @override
  String get animalWolf => '灰狼';

  @override
  String get animalDog => '小狗';

  @override
  String get animalCat => '小貓';

  @override
  String get animalMouse => '老鼠';

  @override
  String get animalRabbit => '兔子';

  @override
  String get animalPanda => '貓熊';

  @override
  String get animalFrog => '青蛙';

  @override
  String get animalPig => '小豬';

  @override
  String get animalBear => '小熊';

  @override
  String get animalChick => '小雞';

  @override
  String get animalFox => '狐狸';

  @override
  String get animalCow => '乳牛';

  @override
  String get animalMonkey => '猴子';

  @override
  String get animalKoala => '無尾熊';

  @override
  String get animalPenguin => '企鵝';

  @override
  String get animalOwl => '貓頭鷹';

  @override
  String get animalMole => '地鼠';
}
