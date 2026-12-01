// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Funme';

  @override
  String get homeGreetingLateNight => '늦었어요. 이제 잘 시간이에요!';

  @override
  String get homeGreetingMorning => '좋은 아침이에요! 오늘은 뭐 하고 놀까요?';

  @override
  String get homeGreetingNoon => '점심시간이에요! 낮잠도 잊지 마요.';

  @override
  String get homeGreetingAfternoon => '좋은 오후예요! 한판 도전해 볼까요?';

  @override
  String get homeGreetingEvening => '좋은 저녁이에요! 한 판 더 할까요?';

  @override
  String get homeCategoryAll => '전체';

  @override
  String get categoryBoard => '보드';

  @override
  String get categoryPuzzle => '퍼즐';

  @override
  String get categoryArcade => '아케이드';

  @override
  String get commonStart => '시작';

  @override
  String get commonCancel => '취소';

  @override
  String get commonGotIt => '알겠어요';

  @override
  String get commonKeepPlaying => '계속 놀기';

  @override
  String get commonExit => '나가기';

  @override
  String get commonRestart => '다시 시작';

  @override
  String get commonHome => '홈으로';

  @override
  String get commonPlayAgain => '한 판 더';

  @override
  String get commonUndo => '되돌리기';

  @override
  String get commonHint => '힌트';

  @override
  String get commonThinking => '생각 중…';

  @override
  String get commonComputer => '컴퓨터';

  @override
  String get commonYou => '나';

  @override
  String commonPlayer(int n) {
    return '플레이어 $n';
  }

  @override
  String get commonDraw => '무승부';

  @override
  String get commonDrawExclaim => '무승부예요!';

  @override
  String get commonYouWin => '이겼어요!';

  @override
  String get commonSoClose => '아쉬워요!';

  @override
  String get commonTryAgain => '다시 해 봐요!';

  @override
  String commonWins(String name) {
    return '$name 승리!';
  }

  @override
  String commonWinsReason(String name, String reason) {
    return '$name 승리 · $reason';
  }

  @override
  String commonWinsSimple(String name) {
    return '$name 승리';
  }

  @override
  String commonThinkingRole(String role) {
    return '$role 생각 중…';
  }

  @override
  String commonTurnRole(String role) {
    return '$role · 내 차례';
  }

  @override
  String commonHowToPlay(String title) {
    return '$title · 놀이 방법';
  }

  @override
  String get commonScoreLabel => '점수';

  @override
  String get commonBestLabel => '최고';

  @override
  String get commonTimeLabel => '시간';

  @override
  String get commonLevelLabel => '난이도';

  @override
  String get commonHintsLabel => '힌트';

  @override
  String get commonMovesLabel => '이동';

  @override
  String get commonStarsLabel => '별';

  @override
  String get commonPointsLabel => '포인트';

  @override
  String get commonFruitLabel => '과일';

  @override
  String get commonLengthLabel => '길이';

  @override
  String get commonMaxLabel => '최대';

  @override
  String get commonResultWin => '승리';

  @override
  String get commonResultDraw => '무승부';

  @override
  String get commonResultLose => '패배';

  @override
  String get commonChampion => '우승';

  @override
  String get commonRunnerUp => '준우승';

  @override
  String get commonThirdPlace => '3위';

  @override
  String get exitGameTitle => '게임을 그만둘까요?';

  @override
  String get exitGameMessage =>
      '걱정 마세요, 진행 상황은 자동으로 저장돼요.\n언제든 돌아와서 이어서 놀 수 있어요!';

  @override
  String get restartGameTitle => '다시 시작할까요?';

  @override
  String get restartGameMessage => '지금 판이 처음으로 돌아가요.\n새로 한 판 시작할까요?';

  @override
  String get parentGateTitle => '어른 확인';

  @override
  String get parentGateReasonDefault => '학부모 센터 들어가기';

  @override
  String get parentGateReasonContinue => '계속 놀기';

  @override
  String get volumeOff => '꺼짐';

  @override
  String get resultNewRecordChampion => '신기록 · 우승!';

  @override
  String get resultChampion => '우승 시상대예요!';

  @override
  String get resultRunnerUp => '준우승 시상대예요!';

  @override
  String get resultThird => '3위 시상대예요!';

  @override
  String get resultNewRecord => '신기록!';

  @override
  String get setupModeTitle => '대전 방식';

  @override
  String get setupVsAi => '컴퓨터와 대전';

  @override
  String get setupDuo => '둘이서 대전';

  @override
  String get setupLevelTitle => '컴퓨터 난이도';

  @override
  String get setupFirstTitle => '누가 먼저';

  @override
  String get setupHumanFirst => '내가 먼저';

  @override
  String get setupAiFirst => '컴퓨터 먼저';

  @override
  String get levelEasy => '쉬움 ★';

  @override
  String get levelNormal => '보통 ★★';

  @override
  String get levelHard => '어려움 ★★★';

  @override
  String get modeVsAi => '컴퓨터 대전';

  @override
  String get modeDuo => '2인 대전';

  @override
  String modeVsAiWithLevel(String level) {
    return '컴퓨터 · $level';
  }

  @override
  String get partySeatsTitle => '몇 명이서 놀까요?';

  @override
  String get partyHumansTitle => '사람 플레이어';

  @override
  String partyPlayerCount(int n) {
    return '$n명';
  }

  @override
  String partySameScreen(int n) {
    return '$n명 · 한 화면';
  }

  @override
  String get partyOnlyMe => '나 혼자';

  @override
  String partyKidsCount(int n) {
    return '어린이 $n명';
  }

  @override
  String partySeatsWithLevel(int n, String level) {
    return '$n명 · $level';
  }

  @override
  String partyGotThereFirst(String name) {
    return '$name이(가) 먼저 도착했어요. 다시 해 봐요!';
  }

  @override
  String get playTimeRestTitle => '눈 쉬는 시간이에요';

  @override
  String playTimeRestMessage(int minutes) {
    return '$minutes분 동안 놀았어요.\n먼 곳을 바라보고, 물도 마시고, 기지개도 켜 봐요!';
  }

  @override
  String get playTimeParentUnlock => '어른이 풀기';

  @override
  String commonTryAgainWithReason(String reason) {
    return '$reason — 다시 해 봐요!';
  }

  @override
  String get gameTictactoeName => '틱택토';

  @override
  String get gameTictactoeTagline => '세 개를 이으면 승리';

  @override
  String get gameTictactoePlayers => '1~2명';

  @override
  String get gameTictactoeAge => '4세 이상';

  @override
  String get gameTictactoeRule1 => '두 사람이 번갈아 3×3 칸에 X나 O를 그려요.';

  @override
  String get gameTictactoeRule2 => '가로, 세로, 대각선 어느 쪽이든 세 개를 먼저 이으면 이겨요!';

  @override
  String get gameTictactoeRule3 => '칸이 다 차도 줄이 없으면 무승부예요.';

  @override
  String get gameTictactoeRule4 => '꿀팁: 가운데 칸을 먼저 차지하면 이기기 쉬워요.';

  @override
  String get gameGomokuName => '오목';

  @override
  String get gameGomokuTagline => '다섯 개를 한 줄로';

  @override
  String get gameGomokuPlayers => '1~2명';

  @override
  String get gameGomokuAge => '5세 이상';

  @override
  String get gameGomokuRule1 => '흑이 먼저 두고, 번갈아 가며 선이 만나는 점에 돌을 놓아요.';

  @override
  String get gameGomokuRule2 => '가로, 세로, 대각선으로 다섯 개를 먼저 이으면 이겨요!';

  @override
  String get gameGomokuRule3 => '판을 길게 누르면 놓일 자리를 미리 볼 수 있고, 손을 떼면 돌이 놓여요.';

  @override
  String get gameGomokuRule4 => '내 줄을 만들면서 상대가 이으려는 줄도 막아야 해요.';

  @override
  String get gameGomokuRule5 => '어린이는 작은 9×9 판에서 먼저 연습해 보세요.';

  @override
  String get gameWeiqiName => '바둑';

  @override
  String get gameWeiqiTagline => '집을 짓고 돌을 잡아요';

  @override
  String get gameWeiqiPlayers => '1~2명';

  @override
  String get gameWeiqiAge => '6세 이상';

  @override
  String get gameWeiqiRule1 => '흑이 먼저 두고, 번갈아 교차점에 돌을 놓아요. 놓은 돌은 움직이지 않아요.';

  @override
  String get gameWeiqiRule2 =>
      '돌의 위, 아래, 양옆으로 이어진 빈 점을 “활로”라고 해요. 상대 돌의 활로를 모두 막으면 그 돌을 잡을 수 있어요!';

  @override
  String get gameWeiqiRule3 =>
      '활로가 없는 곳에는 둘 수 없어요(자충수). 단, 그 한 수로 상대 돌을 잡는다면 둘 수 있어요.';

  @override
  String get gameWeiqiRule4 =>
      '패 규칙: 내 돌이 막 잡힌 바로 뒤에는 같은 자리에서 되잡을 수 없어요. 먼저 다른 곳에 두어야 해요.';

  @override
  String get gameWeiqiRule5 =>
      '둘 곳이 없으면 “한 수 쉬기”를 눌러요. 양쪽이 연달아 쉬면 끝나고, 돌과 둘러싼 빈 점이 많은 쪽이 이겨요!';

  @override
  String get gameWeiqiRule6 =>
      '판 위의 “활로” 스위치를 켜면 돌덩이마다 남은 활로가 보여요(빨간색은 활로가 하나뿐이니 조심!).';

  @override
  String get gameWeiqiRule7 => '어린이는 작은 9×9 판에서 먼저 연습해 보세요.';

  @override
  String get gameXiangqiName => '샹치';

  @override
  String get gameXiangqiTagline => '강을 건너는 대결';

  @override
  String get gameXiangqiPlayers => '1~2명';

  @override
  String get gameXiangqiAge => '6세 이상';

  @override
  String get gameXiangqiRule1 =>
      '홍이 먼저 두고 번갈아 한 수씩 움직여요. 상대 장군이 움직일 곳이 없게 만들면 이겨요.';

  @override
  String get gameXiangqiRule2 =>
      '차는 직선으로 거리 제한 없이 움직여요. 마는 날일자로 움직이지만, 앞을 막는 돌이 있으면 못 가요.';

  @override
  String get gameXiangqiRule3 =>
      '상은 대각선으로 두 칸 움직여요. 중간에 돌이 있으면 못 가고, 강을 건널 수 없어요.';

  @override
  String get gameXiangqiRule4 =>
      '사는 궁 안에서 대각선으로 한 칸, 장군은 궁 안에서 직선으로 한 칸 움직여요. 두 장군은 마주 볼 수 없어요.';

  @override
  String get gameXiangqiRule5 => '포는 차처럼 움직이지만, 잡을 때는 반드시 돌 하나를 넘어가야 해요.';

  @override
  String get gameXiangqiRule6 => '졸은 앞으로만 가요. 강을 건너면 옆으로도 갈 수 있지만 뒤로는 절대 못 가요.';

  @override
  String get gameXiangqiRule7 =>
      '내 말을 누르면 갈 수 있는 곳은 초록 점, 잡을 수 있는 곳은 빨간 테두리로 보여요.';

  @override
  String get gameJungleName => '정글 체스';

  @override
  String get gameJungleTagline => '코끼리와 쥐, 누가 더 셀까요?';

  @override
  String get gameJunglePlayers => '1~2명';

  @override
  String get gameJungleAge => '5세 이상';

  @override
  String get gameJungleRule1 =>
      '동물마다 힘이 있어요: 코끼리 8 > 사자 7 > 호랑이 6 > 표범 5 > 늑대 4 > 개 3 > 고양이 2 > 쥐 1.';

  @override
  String get gameJungleRule2 =>
      '한 번에 한 칸씩 위, 아래, 양옆으로 움직여요. 힘이 같거나 약한 동물을 잡을 수 있어요.';

  @override
  String get gameJungleRule3 =>
      '작은 쥐는 코끼리 코에 들어가 잡을 수 있지만, 코끼리는 쥐를 절대 잡을 수 없어요!';

  @override
  String get gameJungleRule4 =>
      '수영은 쥐만 할 수 있어요. 사자와 호랑이는 강을 뛰어넘을 수 있지만, 강에 쥐가 있으면 못 넘어요.';

  @override
  String get gameJungleRule5 => '상대 굴 앞의 덫에 빠진 동물은 누구나 잡을 수 있어요.';

  @override
  String get gameJungleRule6 => '상대 굴로 먼저 들어가면 이겨요!';

  @override
  String get gameJunqiName => '군기';

  @override
  String get gameJunqiTagline => '말을 뒤집고 군기를 빼앗아요';

  @override
  String get gameJunqiPlayers => '1~2명';

  @override
  String get gameJunqiAge => '7세 이상';

  @override
  String get gameJunqiRule1 => '처음에는 모든 말이 뒤집혀 있어요. 처음 뒤집은 말의 색이 내 편이 돼요.';

  @override
  String get gameJunqiRule2 => '내 차례에는 말 하나를 뒤집거나, 내 말 하나를 움직여요.';

  @override
  String get gameJunqiRule3 =>
      '계급이 높으면 이겨요: 사령관 > 군단장 > 사단장 > 여단장 > 연대장 > 대대장 > 중대장 > 소대장 > 공병. 같은 계급은 둘 다 사라져요.';

  @override
  String get gameJunqiRule4 =>
      '폭탄은 닿는 말을 모두 없애요. 지뢰와 군기는 움직일 수 없고, 지뢰에 닿은 말은 터져요. 지뢰는 공병만 치울 수 있어요.';

  @override
  String get gameJunqiRule5 =>
      '검은색과 흰색 줄무늬 길은 철도예요. 철도에서는 멀리까지 갈 수 있고, 공병은 모퉁이도 돌 수 있어요.';

  @override
  String get gameJunqiRule6 => '동그라미는 진영이라 안에 있는 말은 잡히지 않아요. 상대 군기를 빼앗으면 이겨요!';

  @override
  String get gameCheckersName => '중국 체커';

  @override
  String get gameCheckersTagline => '구슬을 폴짝폴짝 집으로';

  @override
  String get gameCheckersPlayers => '2~6명';

  @override
  String get gameCheckersAge => '5세 이상';

  @override
  String get gameCheckersRule1 => '사람마다 구슬 10개를 가지고, 정반대편 삼각형으로 모두 옮기면 돼요.';

  @override
  String get gameCheckersRule2 => '구슬은 바로 옆 빈 구멍으로 한 칸씩 갈 수 있어요.';

  @override
  String get gameCheckersRule3 => '옆에 어떤 구슬이든 있고 그 뒤가 빈 구멍이면 뛰어넘을 수 있어요!';

  @override
  String get gameCheckersRule4 => '한 번 뛰고 나서 계속 뛸 수 있어요. 한 차례에 여러 번도 가능해요.';

  @override
  String get gameCheckersRule5 => '반대편 진영을 먼저 채우면 이겨요!';

  @override
  String get gameCheckersRule6 => '잘못 두었으면 되돌리기를 눌러 한 수 물러요.';

  @override
  String get gameLudoName => '루도';

  @override
  String get gameLudoTagline => '주사위를 굴려 출발!';

  @override
  String get gameLudoPlayers => '2~4명';

  @override
  String get gameLudoAge => '4세 이상';

  @override
  String get gameLudoRule1 =>
      '주사위를 눌러 굴려요. 1, 3, 6이 나오면 비행기가 활주로로 가고, 5가 나오면 바로 트랙으로 가요. 이륙한 뒤에는 다음 주사위를 기다려야 움직여요. 6이 세 번 연속 나오면 벌칙으로 가장 멀리 간 비행기가 격납고로 돌아가요.';

  @override
  String get gameLudoRule2 =>
      '6이 나오면(이륙할 때도) 한 번 더 굴릴 수 있어요. 하지만 6이 세 번 연속이면 안 돼요!';

  @override
  String get gameLudoRule3 =>
      '비행기는 나온 숫자만큼 한 칸씩 앞으로 가요. 내 색 칸에 멈추면 4칸 더 앞으로 가요.';

  @override
  String get gameLudoRule4 => '작은 비행기 그림이 있는 칸에 멈추면 점선을 따라 날아갈 수 있어요!';

  @override
  String get gameLudoRule5 => '다른 사람의 비행기 칸에 멈추면 그 비행기는 공항으로 돌아가요.';

  @override
  String get gameLudoRule6 => '내 색 활주로로 들어가요. 숫자가 정확해야 가운데에 도착하고, 넘으면 뒤로 돌아가요.';

  @override
  String get gameLudoRule7 => '내 비행기가 모두 집에 도착하면 이겨요!';

  @override
  String get gameSnakeName => '스네이크';

  @override
  String get gameSnakeTagline => '과일 먹고 길게 길게';

  @override
  String get gameSnakePlayers => '1명';

  @override
  String get gameSnakeAge => '5세 이상';

  @override
  String get gameSnakeRule1 => '시작할 때 뱀이 기다려요. 판 위에서 손가락을 밀거나 방향키를 누르면 출발해요.';

  @override
  String get gameSnakeRule2 => '과일을 먹으면 뱀이 길어지고 10점을 받아요.';

  @override
  String get gameSnakeRule3 => '과일을 5개 먹을 때마다 금별이 나타나요. 먹으면 50점!';

  @override
  String get gameSnakeRule4 => '벽(벽 통과를 고르면 괜찮아요)이나 내 몸에 부딪히지 않게 조심해요.';

  @override
  String get gameSnakeRule5 => '뱀이 길수록 더 빨라져요. 높은 점수에 도전해 봐요!';

  @override
  String get gameReversiName => '리버시';

  @override
  String get gameReversiTagline => '끼워서 뒤집어요';

  @override
  String get gameReversiPlayers => '1~2명';

  @override
  String get gameReversiAge => '6세 이상';

  @override
  String get gameReversiRule1 => '흑이 먼저 두어요. 내 돌 두 개 사이에 상대 돌을 끼워야 해요.';

  @override
  String get gameReversiRule2 => '끼인 상대 돌은 뒤집혀서 내 색이 돼요!';

  @override
  String get gameReversiRule3 =>
      '가로, 세로, 대각선 어느 쪽으로도 끼울 수 있어 한 수에 여러 개를 뒤집을 수 있어요.';

  @override
  String get gameReversiRule4 => '작은 흰 점이 바로 둘 수 있는 자리예요. 둘 곳이 없으면 차례를 건너뛰어요.';

  @override
  String get gameReversiRule5 =>
      '판이 다 차거나 아무도 둘 수 없으면 돌이 많은 쪽이 이겨요. 네 모서리가 가장 중요해요!';

  @override
  String get gameConnect4Name => '커넥트 포';

  @override
  String get gameConnect4Tagline => '네 개를 이어요';

  @override
  String get gameConnect4Players => '1~2명';

  @override
  String get gameConnect4Age => '4세 이상';

  @override
  String get gameConnect4Rule1 => '번갈아 한 열에 말을 떨어뜨리면, 말은 가장 아래 빈 칸까지 내려가요.';

  @override
  String get gameConnect4Rule2 => '가로, 세로, 대각선으로 네 개를 먼저 이으면 이겨요!';

  @override
  String get gameConnect4Rule3 => '길게 누르면 말이 어디에 떨어질지 미리 보여요. 손을 떼면 떨어져요.';

  @override
  String get gameConnect4Rule4 => '상대가 이으려는 줄을 막는 것도 잊지 마요!';

  @override
  String get gameMerge2048Name => '2048';

  @override
  String get gameMerge2048Tagline => '밀고 합쳐서 2048';

  @override
  String get gameMerge2048Players => '1명';

  @override
  String get gameMerge2048Age => '6세 이상';

  @override
  String get gameMerge2048Rule1 => '위, 아래, 왼쪽, 오른쪽으로 밀면 숫자 타일이 모두 그쪽으로 밀려요.';

  @override
  String get gameMerge2048Rule2 =>
      '같은 숫자 타일 두 개가 만나면 더 큰 숫자가 돼요(2+2=4, 4+4=8…).';

  @override
  String get gameMerge2048Rule3 => '한 번 밀 때마다 빈칸에 새 2나 4가 나타나요.';

  @override
  String get gameMerge2048Rule4 =>
      '2048 타일을 만들면 이겨요! 그 뒤에도 더 높은 점수에 도전할 수 있어요.';

  @override
  String get gameMerge2048Rule5 => '판이 가득 차고 합칠 타일이 없으면 게임이 끝나요.';

  @override
  String get gameMerge2048Rule6 => '잘못 밀었으면 오른쪽 위 되돌리기 버튼을 눌러 한 번 되돌려요.';

  @override
  String get gameSudokuName => '스도쿠';

  @override
  String get gameSudokuTagline => '1부터 9까지, 겹치지 않게';

  @override
  String get gameSudokuPlayers => '1명';

  @override
  String get gameSudokuAge => '7세 이상';

  @override
  String get gameSudokuRule1 =>
      '빈칸에 1부터 9까지 채워서 가로줄, 세로줄, 3×3 칸 모두 숫자가 겹치지 않게 해요.';

  @override
  String get gameSudokuRule2 => '빈칸을 누르고 아래 숫자를 눌러 채워요. 같은 숫자를 다시 누르면 지워져요.';

  @override
  String get gameSudokuRule3 => '같은 숫자가 겹치면 빨갛게 변해서 확인하라고 알려 줘요.';

  @override
  String get gameSudokuRule4 => '연필 버튼을 누르면 메모 모드로 바뀌어 칸에 작은 후보 숫자를 쓸 수 있어요.';

  @override
  String get gameSudokuRule5 => '막히면 전구를 눌러 힌트를 받아요. 대신 별 하나를 잃어요.';

  @override
  String get gameSudokuRule6 => '틀려도 괜찮아요. 언제든 되돌리기를 눌러 한 단계 물러요.';

  @override
  String get gamePusherName => '코인 푸셔';

  @override
  String get gamePusherTagline => '동전을 밀어서 대박';

  @override
  String get gamePusherPlayers => '1명';

  @override
  String get gamePusherAge => '4세 이상';

  @override
  String get gamePusherRule1 =>
      '판에서 손가락을 끌어 위치를 정하고, 손을 떼거나 “떨어뜨리기”를 누르면 동전이 떨어져요.';

  @override
  String get gamePusherRule2 =>
      '미는 판이 앞뒤로 움직이는 걸 보면서 동전 더미 뒤쪽에 떨어뜨려요. 위층 동전은 받쳐 주는 게 없으면 아래층으로 떨어져요.';

  @override
  String get gamePusherRule3 =>
      '끝에서 밀려 트레이로 떨어진 동전은 내 거예요! 번 동전으로 다시 떨어뜨릴 수 있어요.';

  @override
  String get gamePusherRule4 => '금색 동전은 3개, 분홍 보석은 5개로 쳐 줘요. 밀어서 떨어뜨려 봐요!';

  @override
  String get gamePusherRule5 => '옆 구멍으로 떨어진 동전은 사라져요. 앞쪽 트레이에 들어간 것만 쳐 줘요.';

  @override
  String get gamePusherRule6 =>
      '아케이드 모드는 시간 제한이 없어 언제든 정산할 수 있어요. 도전 모드는 90초예요.';

  @override
  String get gamePusherRule7 =>
      '동전이 다 떨어지거나 그만두면 미는 판이 돌아가고, 동전이 멈출 때까지 기다린 뒤에 획득을 계산해요.';

  @override
  String get gameDanzhuName => '파친코';

  @override
  String get gameDanzhuTagline => '당겨 쏘고 상품 받아요';

  @override
  String get gameDanzhuPlayers => '1명';

  @override
  String get gameDanzhuAge => '5세 이상';

  @override
  String get gameDanzhuRule1 =>
      '+1, +5, +10을 눌러 구슬을 5개 이상 넣어요. 시작 전에는 “돌려받기”를 눌러 다시 뺄 수 있어요.';

  @override
  String get gameDanzhuRule2 =>
      '“시작”을 누르면 이번 판의 행운 배수가 정해지고, 해당하는 상품 구멍에 모두 불이 켜져요.';

  @override
  String get gameDanzhuRule3 =>
      '오른쪽 발사대를 아래로 끌거나 살짝 눌러 힘을 모으고, 손을 떼면 쇠구슬이 핀 사이로 날아가요!';

  @override
  String get gameDanzhuRule4 =>
      '구슬이 불 켜진 상품 구멍에 들어가면 “넣은 구슬 × 배수”만큼 구슬을 받고, 행운 점수 카드가 나올 수도 있어요.';

  @override
  String get gameDanzhuRule5 =>
      '아래의 “정산하기”를 언제든 눌러 이번 획득과 별점을 볼 수 있어요. 중간에 나가도 진행은 자동 저장돼요.';

  @override
  String get gameTictactoeTeamCross => 'X 팀';

  @override
  String get gameTictactoeTeamCircle => 'O 팀';

  @override
  String get gameTictactoeLineReason => '세 개가 한 줄';

  @override
  String get gameTictactoeBoardFullReason => '판이 다 찼어요';

  @override
  String get gameGomokuBlack => '흑';

  @override
  String get gameGomokuWhite => '백';

  @override
  String get gameGomokuFiveInRowReason => '다섯 개가 한 줄';

  @override
  String get gameGomokuBoardFullReason => '판이 다 찼어요';

  @override
  String get gameGomokuBoardSize => '판 크기';

  @override
  String get gameGomokuSizeSmall => '작은 9×9';

  @override
  String get gameGomokuSizeMedium => '중간 13×13';

  @override
  String get gameGomokuSizeLarge => '큰 15×15';

  @override
  String get gameWeiqiBlack => '흑';

  @override
  String get gameWeiqiWhite => '백';

  @override
  String gameWeiqiScore(String black, String white) {
    return '흑 $black집 · 백 $white집';
  }

  @override
  String get gameWeiqiBoardSize => '판 크기';

  @override
  String get gameWeiqiSizeSmall => '작은 9×9';

  @override
  String get gameWeiqiSizeMedium => '중간 13×13';

  @override
  String get gameWeiqiSizeStandard => '표준 19×19';

  @override
  String get gameWeiqiLibertiesTitle => '활로 보기';

  @override
  String get gameWeiqiLibertiesOff => '끔';

  @override
  String get gameWeiqiLibertiesOn => '켬';

  @override
  String get gameWeiqiLibertiesShort => '활로';

  @override
  String get gameWeiqiSwitchOn => '켜기';

  @override
  String get gameWeiqiSwitchOff => '끄기';

  @override
  String get gameWeiqiPass => '한 수 쉬기';

  @override
  String get gameWeiqiHintPass => '힌트: 이번엔 한 수 쉬어요';

  @override
  String get gameWeiqiBothPass => '양쪽 모두 쉬었어요. 집을 세어 볼게요!';

  @override
  String get gameWeiqiPassBlack => '흑이 한 수 쉬어요';

  @override
  String get gameWeiqiPassWhite => '백이 한 수 쉬어요';

  @override
  String gameWeiqiCaptureFlash(int n) {
    return '$n개를 잡았어요!';
  }

  @override
  String gameWeiqiCapturesLabel(int n) {
    return '잡은 돌 $n';
  }

  @override
  String gameWeiqiKomi(String komi) {
    return '백 덤 $komi';
  }

  @override
  String get gameWeiqiKoWarning => '패! 바로 되잡을 수 없어요.';

  @override
  String get gameWeiqiSuicideWarning => '활로가 없는 자리예요. 다른 곳에 두어 봐요!';

  @override
  String get gameXiangqiRed => '홍';

  @override
  String get gameXiangqiBlack => '흑';

  @override
  String get gameXiangqiCheckmateReason => '외통수';

  @override
  String get gameXiangqiStalemateReason => '움직일 수 있는 수가 없음';

  @override
  String get gameXiangqiRepetitionReason => '같은 국면이 세 번 나옴';

  @override
  String get gameXiangqiQuietReason => '60수 동안 잡은 말이 없음';

  @override
  String get gameXiangqiCheck => '장군!';

  @override
  String gameReversiBlackScore(int n) {
    return '흑 $n';
  }

  @override
  String gameReversiWhiteScore(int n) {
    return '백 $n';
  }

  @override
  String gameReversiScore(String black, String white) {
    return '$black 대 $white';
  }

  @override
  String get gameReversiSkipWhite => '백이 둘 곳이 없어 건너뛰어요!';

  @override
  String get gameReversiSkipBlack => '흑이 둘 곳이 없어 건너뛰어요!';

  @override
  String get gameConnect4Red => '빨강';

  @override
  String get gameConnect4Yellow => '노랑';

  @override
  String get gameConnect4LineReason => '네 개가 한 줄';

  @override
  String get gameConnect4BoardFullReason => '판이 다 찼어요';

  @override
  String get gameJungleSideRed => '빨강 팀';

  @override
  String get gameJungleSideBlue => '파랑 팀';

  @override
  String get gameJungleWinDen => '상대 굴로 들어감';

  @override
  String get gameJungleWinNoMoves => '상대가 움직일 곳이 없음';

  @override
  String get gameJungleDrawQuiet => '50수 동안 잡은 동물이 없음';

  @override
  String get gameJungleMouseEatsElephant => '쥐가 코끼리를 잡았어요!';

  @override
  String get gameJungleLionJumpsRiver => '사자가 강을 뛰어넘어요!';

  @override
  String get gameJungleTigerJumpsRiver => '호랑이가 강을 뛰어넘어요!';

  @override
  String get gameJunqiSideRed => '홍 편';

  @override
  String get gameJunqiSideBlue => '청 편';

  @override
  String get gameJunqiFirstMover => '선수';

  @override
  String get gameJunqiSecondMover => '후수';

  @override
  String get gameJunqiWinFlag => '상대 군기를 빼앗음';

  @override
  String get gameJunqiWinNoMoves => '상대가 둘 수 있는 수가 없음';

  @override
  String get gameJunqiDrawQuiet => '40수 동안 잡은 말이 없음';

  @override
  String get gameJunqiFlashTrade => '둘 다 사라졌어요!';

  @override
  String get gameJunqiFlashBomb => '쾅!';

  @override
  String get gameJunqiFlashMine => '지뢰를 밟았어요!';

  @override
  String get gameJunqiFlashDig => '공병이 지뢰를 치웠어요!';

  @override
  String get gameJunqiFlashFlag => '군기를 뺏었어요!';

  @override
  String get gameCheckersCampRed => '빨강';

  @override
  String get gameCheckersCampYellow => '노랑';

  @override
  String get gameCheckersCampGreen => '초록';

  @override
  String get gameCheckersCampBlue => '파랑';

  @override
  String get gameCheckersCampPurple => '보라';

  @override
  String get gameCheckersCampOrange => '주황';

  @override
  String get gameCheckersWinAllHome => '구슬이 모두 반대편 진영에 들어감';

  @override
  String get gameCheckersWinFarthest => '가장 멀리 감';

  @override
  String get gameLudoColorRed => '빨강';

  @override
  String get gameLudoColorYellow => '노랑';

  @override
  String get gameLudoColorBlue => '파랑';

  @override
  String get gameLudoColorGreen => '초록';

  @override
  String get gameLudoProgressRestored => '지난 게임을 이어서 해요';

  @override
  String get gameLudoWinAllHome => '비행기가 모두 무사히 집에 도착';

  @override
  String get gameLudoTripleSix => '6이 세 번 연속! 격납고로 돌아가요';

  @override
  String get gameLudoNoMoves => '움직일 비행기가 없어요';

  @override
  String get gameLudoTakeoff => '이륙!';

  @override
  String get gameLudoJump => '점프!';

  @override
  String get gameLudoFly => '날아서 통과!';

  @override
  String get gameLudoHome => '도착!';

  @override
  String get gameLudoBomb => '공습! 상대를 집으로 보내요!';

  @override
  String get gameLudoCrash => '충돌!';

  @override
  String get gameLudoPlanesTitle => '사람당 비행기';

  @override
  String get gameLudoPlanesTwo => '2대 (짧게)';

  @override
  String get gameLudoPlanesFour => '4대 (기본)';

  @override
  String gameLudoComputerRolling(String color) {
    return '$color 컴퓨터가 주사위를 굴려요…';
  }

  @override
  String gameLudoComputerThinking(String color) {
    return '$color 컴퓨터가 생각 중…';
  }

  @override
  String get gameLudoTapDice => '주사위를 눌러요!';

  @override
  String get gameLudoNeedTakeoffRoll => '1, 3, 5, 6이 나와야 이륙해요';

  @override
  String get gameLudoTapPlane => '빛나는 비행기를 눌러요';

  @override
  String get gameSnakeSpeedTitle => '속도';

  @override
  String get gameSnakeSpeedSlow => '천천히 기어가기 🐢';

  @override
  String get gameSnakeSpeedNormal => '보통';

  @override
  String get gameSnakeSpeedFast => '아주 빠르게 ⚡';

  @override
  String get gameSnakeWallTitle => '벽';

  @override
  String get gameSnakeWallSolid => '벽에 부딪히면 끝나요';

  @override
  String get gameSnakeWallWrap => '벽을 통과해요';

  @override
  String get gameSnakeControlsTitle => '조작';

  @override
  String get gameSnakeControlsBoth => '방향키 + 밀기';

  @override
  String get gameSnakeControlsSwipe => '밀기만';

  @override
  String get gameSnakeSpeedLabelSlow => '느리게';

  @override
  String get gameSnakeSpeedLabelFast => '빠르게';

  @override
  String get gameSnakeSpeedLabelStandard => '보통';

  @override
  String gameSnakeModeClassic(String speed) {
    return '클래식 · $speed';
  }

  @override
  String gameSnakeModeWrap(String speed) {
    return '벽 통과 · $speed';
  }

  @override
  String gameSnakeSummary(int fruit, int length) {
    return '과일 $fruit · 길이 $length';
  }

  @override
  String get gameSnakeWinTitle => '정말 멋져요!';

  @override
  String get gameSnakeCrashTitle => '부딪혔어요!';

  @override
  String get gameSnakeWinMessage => '뱀이 배부르게 먹었어요';

  @override
  String get gameSnakeLoseMessage => '다시 도전해서 과일을 더 먹어 봐요';

  @override
  String get gameSnakePaused => '잠깐 멈춤 · 눌러서 계속';

  @override
  String get gameSnakeGo => '출발!';

  @override
  String get gameSnakeReadyHint => '방향키나 스와이프로 시작';

  @override
  String get gameMerge2048BoardTitle => '판';

  @override
  String get gameMerge2048SizeClassic => '클래식 4×4';

  @override
  String get gameMerge2048SizeRelaxed => '여유롭게 5×5';

  @override
  String gameMerge2048Summary(int tile) {
    return '가장 큰 타일 $tile';
  }

  @override
  String get gameMerge2048WinTitle => '2048을 만들었어요!';

  @override
  String get gameMerge2048GreatTitle => '정말 멋져요!';

  @override
  String get gameMerge2048NoSpaceTitle => '빈칸이 없어요';

  @override
  String get gameMerge2048WinMessage => '2048을 만들었어요. 정말 대단해요!';

  @override
  String get gameMerge2048LoseMessage => '다시 해서 더 큰 숫자를 만들어 봐요';

  @override
  String get gameMerge2048KeepGoing => '계속 도전';

  @override
  String get gameMerge2048Footer => '판을 밀면 같은 숫자가 합쳐져요';

  @override
  String get gameSudokuLevelEasy => '쉬움';

  @override
  String get gameSudokuLevelNormal => '보통';

  @override
  String get gameSudokuLevelHard => '도전';

  @override
  String get gameSudokuSummaryNoHints => '힌트 없이 성공';

  @override
  String gameSudokuSummaryHints(int hints) {
    return '힌트 $hints번 사용';
  }

  @override
  String get gameSudokuWinTitle => '풀었어요!';

  @override
  String get gameSudokuWinMessageNoHints => '힌트를 하나도 안 썼어요. 정말 대단해요!';

  @override
  String gameSudokuWinMessageHints(int hints) {
    return '힌트를 $hints번 썼어요. 다음엔 힌트 없이 도전해 봐요';
  }

  @override
  String get gamePusherSetupModeTitle => '놀이 모드';

  @override
  String get gamePusherModeEndlessChoice => '아케이드 · 시간 제한 없음';

  @override
  String get gamePusherModeTimedChoice => '90초 도전';

  @override
  String get gamePusherSetupCoinsTitle => '시작 동전';

  @override
  String get gamePusherCoins20 => '20개';

  @override
  String get gamePusherCoins30 => '30개';

  @override
  String get gamePusherCoins40 => '40개';

  @override
  String get gamePusherSetupSpeedTitle => '미는 판 속도';

  @override
  String get gamePusherSpeedSlow => '천천히 🐢';

  @override
  String get gamePusherSpeedNormal => '보통';

  @override
  String get gamePusherSpeedFast => '아주 빠르게 ⚡';

  @override
  String get gamePusherModeTimed => '90초 도전';

  @override
  String get gamePusherModeArcade => '아케이드 모드';

  @override
  String gamePusherSummary(int gems, int lost) {
    return '보석 $gems · 회수 $lost';
  }

  @override
  String get gamePusherResultTimeUp => '도전 완료';

  @override
  String get gamePusherResultOutOfCoins => '동전을 다 썼어요!';

  @override
  String get gamePusherResultGain => '이번 획득';

  @override
  String gamePusherResultMessage(int score) {
    return '동전 $score개를 모았어요. 좋은 자리를 찾아 다시 도전해 봐요!';
  }

  @override
  String get gamePusherLabelWon => '획득';

  @override
  String get gamePusherLabelGems => '보석';

  @override
  String get gamePusherLabelRecycled => '회수';

  @override
  String gamePusherChipHeld(int n) {
    return '남은 동전 $n';
  }

  @override
  String gamePusherChipWon(int n) {
    return '획득 $n';
  }

  @override
  String get gamePusherChipPaused => '멈춤';

  @override
  String get gamePusherChipSettling => '동전 기다리는 중…';

  @override
  String gamePusherChipTime(int n) {
    return '시간 $n';
  }

  @override
  String gamePusherChipBest(int n) {
    return '최고 $n';
  }

  @override
  String get gamePusherHintPaused => '재생을 눌러 계속해요';

  @override
  String get gamePusherHintSettling => '미는 판이 돌아가는 중이에요. 잠시만 기다려요.';

  @override
  String get gamePusherHintAim => '끌어서 조준 · 손을 떼면 투입 · 옆 구멍은 사라져요';

  @override
  String get gamePusherButtonDrop => '떨어뜨리기!';

  @override
  String get gamePusherButtonWaiting => '기다리는 중';

  @override
  String get gamePusherButtonCollect => '정산하기';

  @override
  String get gamePusherTrayLabel => '앞 트레이에 들어가면 획득';

  @override
  String gameDanzhuModeRounds(int n) {
    return '$n판';
  }

  @override
  String gameDanzhuSummary(int cards, int remaining) {
    return '카드 $cards · 남은 구슬 $remaining';
  }

  @override
  String get gameDanzhuResultOutOfBeads => '구슬을 다 썼어요!';

  @override
  String get gameDanzhuResultGain => '이번 획득';

  @override
  String gameDanzhuResultMessage(int score, int cards) {
    return '구슬 $score개를 얻고 점수 카드 $cards장을 모았어요!';
  }

  @override
  String get gameDanzhuLabelWon => '획득';

  @override
  String get gameDanzhuLabelCards => '점수 카드';

  @override
  String get gameDanzhuLabelRemaining => '남은 구슬';

  @override
  String get gameDanzhuBadgeEmpty => '구슬 없음';

  @override
  String get gameDanzhuBadgeInsert => '구슬 넣기';

  @override
  String get gameDanzhuBadgeWeakPull => '힘이 부족해요';

  @override
  String get gameDanzhuBadgeLocked => '배수 확정';

  @override
  String get gameDanzhuBadgeRunning => '굴러가는 중';

  @override
  String get gameDanzhuBadgeReturning => '돌아오는 중';

  @override
  String get gameDanzhuLabelSettling => '정산 중';

  @override
  String get gameDanzhuBadgeDone => '완료';

  @override
  String gameDanzhuStatusEmpty(int n) {
    return '구슬이 $n개 이상 필요해요. 정산하기를 누르거나 다시 시작해요!';
  }

  @override
  String gameDanzhuStatusInsert(int n) {
    return '구슬을 $n개 이상 넣고 시작을 눌러 행운 배수를 뽑아요!';
  }

  @override
  String get gameDanzhuStatusWeakPull => '조금 약했어요. 아래로 조금 더 당겨 봐요!';

  @override
  String get gameDanzhuStatusLocked => '행운 배수가 정해졌어요. 레버를 아래로 당겨 발사해요!';

  @override
  String get gameDanzhuStatusLaunching => '구슬이 날아가요!';

  @override
  String get gameDanzhuStatusReturning => '구슬이 발사대로 굴러 돌아오는 중…';

  @override
  String gameDanzhuStatusWin(int n) {
    return '멋져요! 구슬 $n개를 얻었어요!';
  }

  @override
  String get gameDanzhuStatusLose => '아쉬워요! 다음엔 꼭 될 거예요!';

  @override
  String get gameDanzhuStatusComplete => '이번 판 끝! 한 판 더를 눌러 계속 놀아요!';

  @override
  String get gameDanzhuStatusCompleteEmpty => '구슬을 다 썼어요. 정산하기를 눌러 결과를 봐요!';

  @override
  String gameDanzhuChipWon(int n) {
    return '획득 $n';
  }

  @override
  String gameDanzhuChipBest(int n) {
    return '최고 $n';
  }

  @override
  String get gameDanzhuButtonCashOut => '정산하기';

  @override
  String get gameDanzhuPanelField => '놀이판';

  @override
  String get gameDanzhuPanelInsert => '구슬 넣기';

  @override
  String get gameDanzhuPanelLever => '레버';

  @override
  String get gameDanzhuButtonStart => '시작';

  @override
  String get gameDanzhuWinFlash => '당첨!';

  @override
  String gameDanzhuCardsPill(int n) {
    return '카드 $n';
  }

  @override
  String get gameDanzhuMultiplierUndecided => '배수 미정';

  @override
  String gameDanzhuMultiplierValue(int n) {
    return '$n배';
  }

  @override
  String gameDanzhuGateLabel(int n) {
    return '$n배 구멍';
  }

  @override
  String gameDanzhuGateLit(int n) {
    return '$n배 구멍, 불 켜짐';
  }

  @override
  String gameDanzhuGateSelected(int n) {
    return '$n배 구멍, 현재 배수';
  }

  @override
  String get gameDanzhuBeadUnit => '개';

  @override
  String get gameDanzhuButtonRefund => '돌려받기';

  @override
  String get gameDanzhuPlungerSemantics => '스프링 레버를 아래로 당겨 발사해요';

  @override
  String get gameDanzhuPlungerDisabled => '레버가 잠겨 있어요';

  @override
  String get gameDanzhuPlungerHint => '눌러서 바로 발사하거나, 아래로 끌어 힘을 모아요';

  @override
  String get gameDanzhuLeverLocked => '잠김';

  @override
  String get gameDanzhuLeverPullMe => '당겨요';

  @override
  String gameDanzhuTraySemantics(int beads, int cards) {
    return '상품 트레이, 상품 구슬 $beads개, 점수 카드 $cards장';
  }

  @override
  String get gameDanzhuTrayBeadsLabel => '구슬 나오는 곳';

  @override
  String gameDanzhuTrayBeadsCount(int n) {
    return '상품 구슬 $n';
  }

  @override
  String get gameDanzhuTrayCardsLabel => '카드 나오는 곳';

  @override
  String get gameDanzhuCardFace => '행운 카드';

  @override
  String get gameDanzhuCardCollectSemantics => '점수 카드가 나왔어요. 눌러서 받아요';

  @override
  String get gameDanzhuPayoutMouth => '상품 구슬 출구';

  @override
  String get gameDanzhuPhaseInserting => '구슬 넣기';

  @override
  String get gameDanzhuPhaseArmed => '레버 당기기';

  @override
  String get gameDanzhuPhaseLaunching => '구슬이 날아가는 중';

  @override
  String get gameDanzhuPhaseReturning => '돌아오는 중';

  @override
  String get gameDanzhuPhasePayout => '상품 주는 중';

  @override
  String get gameDanzhuPhaseComplete => '이번 판 완료';

  @override
  String get gameDanzhuActionReleaseLever => '손 떼기';

  @override
  String get gameDanzhuActionWait => '결과 기다리는 중';

  @override
  String get gameDanzhuActionPayout => '상품 주는 중';

  @override
  String get parentsTitle => '학부모 센터';

  @override
  String get parentsSoundSection => '소리와 진동';

  @override
  String get parentsSoundEffects => '게임 소리';

  @override
  String get parentsBackgroundMusic => '배경 음악';

  @override
  String get parentsHaptics => '진동';

  @override
  String get parentsVolumeLabel => '앱 소리 크기';

  @override
  String get parentsEyeBreakTitle => '눈 쉬기 알림';

  @override
  String get parentsEyeBreakDescription =>
      '놀이 시간이 설정한 시간에 이르면 아이에게 쉬라고 알려 줘요. 계속하려면 어른이 잠금을 풀어야 해요.';

  @override
  String get parentsEyeBreakOff => '끄기';

  @override
  String parentsEyeBreakMinutes(int n) {
    return '$n분';
  }

  @override
  String get parentsGameTimeTitle => '놀이 시간';

  @override
  String get parentsPrivacyTitle => '개인정보와 안전';

  @override
  String get parentsPrivacyOffline => '완전히 오프라인으로 실행돼요. 인터넷도 계정도 필요 없어요.';

  @override
  String get parentsPrivacyNoData => '개인정보나 사용 기록을 모으거나 올리지 않아요.';

  @override
  String get parentsPrivacyNoAds => '광고, 앱 내 구매, 외부 링크가 없어요.';

  @override
  String get parentsPrivacyLocalRecords => '게임 기록은 이 기기에만 저장되고 언제든 지울 수 있어요.';

  @override
  String get parentsRecordsTitle => '게임 기록';

  @override
  String parentsRecordsSummary(int stars, int rounds) {
    return '지금까지 별 $stars개를 모았고, $rounds판이 기록됐어요.';
  }

  @override
  String get parentsExportJson => 'JSON 내보내기';

  @override
  String get parentsImportJson => 'JSON 가져오기';

  @override
  String get parentsClearAllRecords => '모든 기록 지우기';

  @override
  String get parentsClearAllTitle => '모든 기록을 지울까요?';

  @override
  String get parentsClearAllMessage => '별, 최고 점수, 놀이 시간이 모두 지워지고 되돌릴 수 없어요.';

  @override
  String get parentsClearConfirm => '지우기';

  @override
  String get parentsPlayTimeZero => '0분';

  @override
  String get parentsPlayTimeUnderMinute => '1분 미만';

  @override
  String parentsPlayTimeMinutes(int n) {
    return '$n분';
  }

  @override
  String parentsPlayTimeHours(int n) {
    return '$n시간';
  }

  @override
  String parentsPlayTimeHoursMinutes(int h, int m) {
    return '$h시간 $m분';
  }

  @override
  String get parentsToday => '오늘';

  @override
  String get parentsLast7Days => '최근 7일';

  @override
  String get parentsAllTime => '전체';

  @override
  String parentsPlayTimeTodayTotal(String today, String total) {
    return '오늘 $today · 전체 $total';
  }

  @override
  String get parentsPlayTimeFootnote => '게임 화면을 보고 있는 시간만 세며, 이 기기에만 저장돼요.';

  @override
  String get parentsAppVersion => 'Funme v1.0.0';

  @override
  String recordsTitle(String name) {
    return '$name 기록';
  }

  @override
  String recordsImportDone(int games, int rounds) {
    return '가져오기 완료: 게임 $games개, 새 기록 $rounds판.';
  }

  @override
  String recordsClearGameTitle(String name) {
    return '$name 기록을 지울까요?';
  }

  @override
  String get recordsClearGameMessage =>
      '이 게임의 최고 기록, 게임 기록, 별이 모두 지워져요. 먼저 JSON으로 백업해 두세요.';

  @override
  String get recordsClearConfirm => '지우기';

  @override
  String get recordsSummaryPlays => '총 판수';

  @override
  String get recordsSummaryReached => '달성';

  @override
  String get recordsSummaryWins => '승리';

  @override
  String get recordsSummaryBestStars => '최고 별';

  @override
  String get recordsSummaryBest => '최고';

  @override
  String recordsTabBest(int count) {
    return '베스트 10 ($count)';
  }

  @override
  String recordsTabHistory(int count) {
    return '판 기록 ($count)';
  }

  @override
  String get recordsEmptyBestTitle => '아직 최고 기록이 없어요';

  @override
  String recordsEmptyBestSubtitleScore(String name) {
    return '$name 한 판 놀고 시상대에 올라가 봐요!';
  }

  @override
  String recordsEmptyBestSubtitleWin(String name) {
    return '$name 한 판을 이기면 시상대에 오를 수 있어요!';
  }

  @override
  String get recordsPodiumTitle => '시상대';

  @override
  String get recordsTop3Title => '톱 3 자세히';

  @override
  String recordsRanksFromFourth(int end) {
    return '4위 – $end위';
  }

  @override
  String get recordsPodiumVacant => '비어 있어요';

  @override
  String get recordsEmptyHistoryTitle => '아직 판 기록이 없어요';

  @override
  String get recordsEmptyHistorySubtitle =>
      '끝난 판은 모두 이 기기에 저장되어 언제든 다시 볼 수 있어요.';

  @override
  String get recordsHistoryTitle => '판별 결과';

  @override
  String recordsHistoryCount(int n) {
    return '총 $n판';
  }

  @override
  String recordsTopRank(int rank) {
    return '상위 $rank';
  }

  @override
  String recordsMetaTime(String time) {
    return '시간 $time';
  }

  @override
  String get recordsExportTitle => 'JSON 기록 내보내기';

  @override
  String recordsExportScopeSingle(String name) {
    return '$name만';
  }

  @override
  String get recordsExportScopeAll => '모든 게임';

  @override
  String recordsChipGames(int n) {
    return '게임 $n개';
  }

  @override
  String recordsChipBest(int n) {
    return '최고 기록 $n';
  }

  @override
  String recordsChipHistory(int n) {
    return '$n판';
  }

  @override
  String recordsExportSavedFile(String fileName) {
    return '$fileName 저장됨';
  }

  @override
  String get recordsExportCancelled => '저장을 취소했어요';

  @override
  String get recordsExportFailed => '파일을 저장하지 못했어요. 대신 JSON 복사를 눌러 주세요.';

  @override
  String get recordsExportCopied => 'JSON을 클립보드에 복사했어요';

  @override
  String get recordsExportSaving => '저장 중…';

  @override
  String get recordsExportSaveFile => '파일 저장';

  @override
  String get recordsExportCopyJson => 'JSON 복사';

  @override
  String get recordsImportTitle => 'JSON 기록 가져오기';

  @override
  String get recordsImportReading => '읽는 중…';

  @override
  String get recordsImportPickFile => '파일 선택';

  @override
  String get recordsImportPaste => '클립보드 붙여넣기';

  @override
  String recordsImportFileLoaded(String name) {
    return '파일을 읽었어요: $name';
  }

  @override
  String get recordsImportFileLoadedNoName => 'JSON 파일을 읽었어요';

  @override
  String get recordsImportPickFailed => '파일을 열지 못했어요. 대신 클립보드에서 붙여넣을 수 있어요.';

  @override
  String get recordsImportClipboardEmpty => '클립보드에 글이 없어요.';

  @override
  String get recordsImportPasted => '클립보드에서 붙여넣었어요';

  @override
  String get recordsImportHint => '.json 파일을 고르거나, 내보낸 JSON을 여기에 붙여넣어요…';

  @override
  String recordsImportScopeSingle(String name) {
    return '$name만 가져오기';
  }

  @override
  String recordsImportScopeAll(int n) {
    return '전체 $n개 가져오기';
  }

  @override
  String get recordsImportModeTitle => '가져오기 방식';

  @override
  String get recordsImportModeMerge => '합치기 (추천)';

  @override
  String get recordsImportModeReplace => '이 기기 기록 덮어쓰기';

  @override
  String get recordsImportConfirm => '가져오기';

  @override
  String recordsImportValidated(int games, int rounds, int bests) {
    return '확인 완료 · 게임 $games개, 기록 $rounds판, 최고 기록 $bests개';
  }

  @override
  String recordsImportIncluded(String names) {
    return '포함: $names';
  }

  @override
  String recordsImportMoreGames(String list, int total) {
    return '$list 등 모두 $total개 게임';
  }

  @override
  String get recordsNameSeparator => ', ';

  @override
  String get recordsMetricScore => '점수';

  @override
  String get recordsMetricHarvest => '수확';

  @override
  String get recordsMetricMarbles => '얻은 구슬';

  @override
  String get recordsMetricTime => '시간';

  @override
  String get recordsMetricMoves => '이동';

  @override
  String get recordsUnitPoints => '점';

  @override
  String get recordsUnitCoins => '동전';

  @override
  String get recordsUnitMarbles => '구슬';

  @override
  String get recordsUnitSeconds => '초';

  @override
  String get recordsUnitMoves => '수';

  @override
  String recordsPointsValue(int n) {
    return '$n점';
  }

  @override
  String recordsCoinsValue(int n) {
    return '동전 $n개';
  }

  @override
  String recordsMarblesValue(int n) {
    return '구슬 $n개';
  }

  @override
  String recordsSecondsValue(int n) {
    return '$n초';
  }

  @override
  String recordsMovesValue(int n) {
    return '$n수';
  }

  @override
  String get recordsOutcomeReached => '목표 달성';

  @override
  String get recordsOutcomeSettled => '정산 완료';

  @override
  String get recordsJsonEmpty => 'JSON 내용이 비어 있어요.';

  @override
  String get recordsJsonInvalid => '올바른 JSON이 아니에요. 전부 복사했는지 확인해 주세요.';

  @override
  String get recordsJsonNotObject => 'JSON의 맨 바깥은 객체여야 해요.';

  @override
  String get recordsJsonForeign => 'Funme 기록 파일이 아니에요.';

  @override
  String recordsJsonVersion(int version) {
    return '지원하지 않는 기록 파일 버전이에요(v$version).';
  }

  @override
  String get recordsJsonNoGames => '게임 기록 데이터가 없어요.';

  @override
  String get recordsJsonNoRecords => '이 파일에서 쓸 수 있는 게임 기록을 찾지 못했어요.';

  @override
  String get recordsJsonNoCurrentGame => '이 파일에는 지금 게임의 기록이 없어요.';

  @override
  String get recordsFileSaved => 'JSON 파일을 저장했어요';

  @override
  String get recordsFileExportUnsupported =>
      '이 기기에서는 파일 내보내기를 쓸 수 없어요. JSON 복사를 이용해 주세요.';

  @override
  String get recordsFileExportFailed => '파일을 내보내지 못했어요.';

  @override
  String get recordsFileReadFailed => 'JSON 파일을 읽지 못했어요.';

  @override
  String get recordsFileImportUnsupported =>
      '이 기기에서는 파일 고르기를 쓸 수 없어요. JSON 붙여넣기를 이용해 주세요.';

  @override
  String get recordsFileImportFailed => '파일을 가져오지 못했어요.';

  @override
  String get recordsFileDownloadStarted => 'JSON 파일 다운로드를 시작했어요';

  @override
  String recordsFileBrowserExportFailed(String error) {
    return '브라우저 내보내기 실패: $error';
  }

  @override
  String get recordsFileBrowserReadFailed => '파일 내용을 읽지 못했어요.';

  @override
  String get recordsFileBrowserReadError => '파일을 읽는 중 문제가 생겼어요.';

  @override
  String recordsFileBrowserPickFailed(String error) {
    return '브라우저 파일 선택 실패: $error';
  }

  @override
  String get artGalleryTitle => '아트 갤러리';

  @override
  String get artMascots => '마스코트';

  @override
  String get artAnimals => '동물';

  @override
  String get artGameIcons => '게임 아이콘';

  @override
  String get animalElephant => '코끼리';

  @override
  String get animalLion => '사자';

  @override
  String get animalTiger => '호랑이';

  @override
  String get animalLeopard => '표범';

  @override
  String get animalWolf => '늑대';

  @override
  String get animalDog => '강아지';

  @override
  String get animalCat => '고양이';

  @override
  String get animalMouse => '쥐';

  @override
  String get animalRabbit => '토끼';

  @override
  String get animalPanda => '판다';

  @override
  String get animalFrog => '개구리';

  @override
  String get animalPig => '아기 돼지';

  @override
  String get animalBear => '아기 곰';

  @override
  String get animalChick => '병아리';

  @override
  String get animalFox => '여우';

  @override
  String get animalCow => '젖소';

  @override
  String get animalMonkey => '원숭이';

  @override
  String get animalKoala => '코알라';

  @override
  String get animalPenguin => '펭귄';

  @override
  String get animalOwl => '부엉이';

  @override
  String get animalMole => '두더지';
}
