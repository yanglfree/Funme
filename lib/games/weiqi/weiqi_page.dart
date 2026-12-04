import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/art/shapes.dart';
import '../../core/art/stones.dart';
import '../../core/audio/sound_service.dart';
import '../../core/feedback/fx.dart';
import '../../core/game/ai_bridge.dart';
import '../../core/game/duel.dart';
import '../../core/storage/app_store.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/candy_button.dart';
import '../../core/widgets/duel_frame.dart';
import '../../core/widgets/flash_banner.dart';
import '../../core/widgets/setup_sheet.dart';
import '../../core/widgets/sky_background.dart';
import '../catalog.dart';
import 'weiqi_rules.dart';
import '../../l10n/l10n.dart';

class WeiqiController extends DuelController<WeiqiState, int> {
  int boardSize = 9;
  bool _showLiberties = false;
  final flash = FlashController();

  /// Set by the page so move callbacks can show localized banners.
  AppLocalizations? l10n;

  bool get showLiberties => _showLiberties;

  void setShowLiberties(bool value) {
    if (_showLiberties == value) return;
    _showLiberties = value;
    notifyListeners();
  }

  void toggleShowLiberties() => setShowLiberties(!_showLiberties);

  @override
  WeiqiState initialState() => WeiqiState.initial(boardSize);

  @override
  int sideToMove(WeiqiState state) => state.turn;

  @override
  WeiqiState apply(WeiqiState state, int move) => state.play(move);

  @override
  DuelOutcome? judge(WeiqiState state) {
    if (!state.over) return null;
    // The score line is produced by the page, which has the localization.
    return DuelOutcome.win(state.score().winner);
  }

  @override
  Future<int?> aiMove(WeiqiState s, AiLevel level) => runAiInt(
        'weiqi',
        [
          s.cells,
          s.size,
          s.turn,
          level.index,
          s.lastMove,
          s.captures,
          s.consecutivePasses,
          s.koPoint,
          s.moveNumber,
        ],
        () => compute(
          weiqiAiEntry,
          (
            s.cells,
            s.size,
            s.turn,
            level.index,
            s.lastMove,
            s.captures,
            s.consecutivePasses,
            s.koPoint,
            s.moveNumber,
          ),
        ),
      );

  @override
  Future<void> requestHint() async {
    await super.requestHint();
    final l10n = this.l10n;
    if (l10n != null && hint == WeiqiState.passMove) {
      flash.show(l10n.gameWeiqiHintPass, candy: Candy.sun);
    }
  }

  @override
  void onMovePlayed(WeiqiState before, int move, WeiqiState after) {
    final l10n = this.l10n;
    if (move == WeiqiState.passMove) {
      Fx.play(Sfx.turn, buzz: Buzz.light);
      if (l10n == null) return;
      if (after.over) {
        flash.show(l10n.gameWeiqiBothPass, candy: Candy.sun);
      } else {
        flash.show(
            before.turn == 0
                ? l10n.gameWeiqiPassBlack
                : l10n.gameWeiqiPassWhite,
            candy: Candy.grape);
      }
      return;
    }

    Fx.play(Sfx.place, buzz: Buzz.light);
    if (after.lastCaptured.isNotEmpty) {
      Future<void>.delayed(
        const Duration(milliseconds: 120),
        () => Fx.play(Sfx.flip, volume: 0.8),
      );
      if (l10n != null && after.lastCaptured.length >= 2) {
        flash.show(l10n.gameWeiqiCaptureFlash(after.lastCaptured.length),
            candy: Candy.mint);
      }
    }
  }

  @override
  void dispose() {
    flash.dispose();
    super.dispose();
  }

  @override
  Map<String, dynamic>? saveSession() {
    if (!started || outcome != null) return null;
    final hist =
        history.length > 40 ? history.sublist(history.length - 40) : history;
    return {
      'setup': setup.toMap(),
      'boardSize': boardSize,
      'cells': state.cells,
      'turn': state.turn,
      'lastMove': state.lastMove,
      'captures': state.captures,
      'consecutivePasses': state.consecutivePasses,
      'koPoint': state.koPoint,
      'moveNumber': state.moveNumber,
      'showLiberties': _showLiberties,
      'history': [
        for (final (s, m) in hist)
          {
            'cells': s.cells,
            'turn': s.turn,
            'lastMove': s.lastMove,
            'captures': s.captures,
            'consecutivePasses': s.consecutivePasses,
            'koPoint': s.koPoint,
            'moveNumber': s.moveNumber,
            'prevLast': m,
          },
      ],
    };
  }

  @override
  bool restoreSession(Map<String, dynamic> data) {
    try {
      final setupRaw = data['setup'];
      if (setupRaw is! Map) return false;
      final restoredSetup = DuelSetup.fromMap(setupRaw.cast<String, dynamic>());
      boardSize = data['boardSize'] as int? ?? 9;
      _showLiberties = data['showLiberties'] as bool? ?? false;
      final cells = (data['cells'] as List).cast<int>();
      if (cells.length != boardSize * boardSize) return false;
      final turn = data['turn'] as int;
      final lastMove = data['lastMove'] as int?;
      final captures = (data['captures'] as List?)?.cast<int>() ?? const [0, 0];
      final consecutivePasses = data['consecutivePasses'] as int? ?? 0;
      final koPoint = data['koPoint'] as int?;
      final moveNumber = data['moveNumber'] as int? ?? 0;
      final restoredState = WeiqiState(
        size: boardSize,
        cells: cells,
        turn: turn,
        lastMove: lastMove,
        captures: captures,
        consecutivePasses: consecutivePasses,
        koPoint: koPoint,
        moveNumber: moveNumber,
      );
      final histRaw = data['history'];
      final restoredHistory = <(WeiqiState, int?)>[];
      if (histRaw is List) {
        for (final item in histRaw) {
          if (item is! Map) continue;
          final c = (item['cells'] as List?)?.cast<int>();
          final t = item['turn'] as int?;
          if (c == null || c.length != boardSize * boardSize || t == null) {
            continue;
          }
          restoredHistory.add((
            WeiqiState(
              size: boardSize,
              cells: c,
              turn: t,
              lastMove: item['lastMove'] as int?,
              captures:
                  (item['captures'] as List?)?.cast<int>() ?? const [0, 0],
              consecutivePasses: item['consecutivePasses'] as int? ?? 0,
              koPoint: item['koPoint'] as int?,
              moveNumber: item['moveNumber'] as int? ?? 0,
            ),
            item['prevLast'] as int?,
          ));
        }
      }
      restore(
        restoredSetup,
        restoredState,
        lastMove: lastMove,
        history: restoredHistory,
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}

class WeiqiPage extends StatefulWidget {
  const WeiqiPage({super.key});

  static Widget create(BuildContext context) => const WeiqiPage();

  @override
  State<WeiqiPage> createState() => _WeiqiPageState();
}

class _WeiqiPageState extends State<WeiqiPage> {
  final _controller = WeiqiController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.l10n = AppLocalizations.of(context);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLiberties() {
    Fx.tap();
    _controller.toggleShowLiberties();
    final raw = AppStore.instance.setup(GameCatalog.weiqi.id);
    final updated = <String, String>{
      if (raw != null)
        for (final e in raw.entries) e.key: '${e.value}',
    };
    updated['liberties'] = _controller.showLiberties ? 'on' : 'off';
    AppStore.instance.saveSetup(GameCatalog.weiqi.id, updated);
    if (_controller.started && _controller.outcome == null) {
      final session = _controller.saveSession();
      if (session != null) {
        AppStore.instance.saveSession(GameCatalog.weiqi.id, session);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DuelGameFrame<WeiqiState, int>(
      info: GameCatalog.weiqi,
      controller: _controller,
      scenery: Scenery.meadow,
      sides: [
        DuelSide(l10n.gameWeiqiBlack, const StoneToken(0), candy: Candy.slate),
        DuelSide(l10n.gameWeiqiWhite, const StoneToken(1), candy: Candy.cream),
      ],
      describe: (outcome) {
        final score = _controller.state.score();
        return l10n.gameWeiqiScore(
          score.blackTotal.toStringAsFixed(0),
          score.whiteTotal.toStringAsFixed(1),
        );
      },
      setupGroups: [
        ...duelSetupGroups(l10n),
        SetupGroup(
          key: 'size',
          title: l10n.gameWeiqiBoardSize,
          choices: [
            SetupChoice('9', l10n.gameWeiqiSizeSmall, candy: Candy.mint),
            SetupChoice('13', l10n.gameWeiqiSizeMedium, candy: Candy.sun),
            SetupChoice('19', l10n.gameWeiqiSizeStandard, candy: Candy.orange),
          ],
        ),
        SetupGroup(
          key: 'liberties',
          title: l10n.gameWeiqiLibertiesTitle,
          choices: [
            SetupChoice('off', l10n.gameWeiqiLibertiesOff, candy: Candy.slate),
            SetupChoice('on', l10n.gameWeiqiLibertiesOn, candy: Candy.mint),
          ],
        ),
      ],
      onSetup: (values) {
        _controller.boardSize = int.tryParse(values['size'] ?? '') ?? 9;
        _controller.setShowLiberties(values['liberties'] == 'on');
      },
      extraFooterButtons: () => [
        SizedBox(
          width: 102,
          child: CandyButton(
            label: l10n.gameWeiqiPass,
            icon: Icons.skip_next_rounded,
            candy: Candy.mint,
            width: double.infinity,
            height: 50,
            lip: 5,
            fontSize: 15,
            horizontalPadding: 10,
            sound: false,
            onTap: _controller.canHumanAct
                ? () => _controller.play(WeiqiState.passMove)
                : null,
          ),
        ),
      ],
      board: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                _WeiqiStatusBar(state: _controller.state),
                _LibertiesToggle(
                  enabled: _controller.showLiberties,
                  onTap: _toggleLiberties,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: 600, maxHeight: 600),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Stack(
                    children: [
                      _WeiqiBoard(controller: _controller),
                      Positioned.fill(
                        child: IgnorePointer(
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: FlashBanner(controller: _controller.flash),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeiqiStatusBar extends StatelessWidget {
  const _WeiqiStatusBar({required this.state});

  final WeiqiState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Palette.ink, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 18, height: 18, child: StoneToken(0)),
          const SizedBox(width: 5),
          Text(l10n.gameWeiqiCapturesLabel(state.captures[0]),
              style: FunText.body(size: 13)),
          const SizedBox(width: 14),
          const SizedBox(width: 18, height: 18, child: StoneToken(1)),
          const SizedBox(width: 5),
          Text(l10n.gameWeiqiCapturesLabel(state.captures[1]),
              style: FunText.body(size: 13)),
          const SizedBox(width: 14),
          Text(
            l10n.gameWeiqiKomi('${state.komi}'),
            style: FunText.caption(size: 12, color: Palette.inkSoft),
          ),
        ],
      ),
    );
  }
}

class _LibertiesToggle extends StatelessWidget {
  const _LibertiesToggle({required this.enabled, required this.onTap});

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      toggled: enabled,
      label: l10n.gameWeiqiLibertiesTitle,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: enabled ? Candy.sun.face : Colors.white.withOpacity(0.85),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Palette.ink, width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                enabled
                    ? Icons.visibility_rounded
                    : Icons.visibility_off_rounded,
                size: 16,
                color: Palette.ink,
              ),
              const SizedBox(width: 4),
              Text(l10n.gameWeiqiLibertiesShort, style: FunText.body(size: 13)),
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: enabled ? Candy.mint.face : Candy.slate.light,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Palette.ink, width: 1.5),
                ),
                child: Text(
                  enabled ? l10n.gameWeiqiSwitchOn : l10n.gameWeiqiSwitchOff,
                  style: FunText.caption(size: 11, color: Palette.ink),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeiqiBoard extends StatefulWidget {
  const _WeiqiBoard({required this.controller});

  final WeiqiController controller;

  @override
  State<_WeiqiBoard> createState() => _WeiqiBoardState();
}

class _WeiqiBoardState extends State<_WeiqiBoard>
    with TickerProviderStateMixin {
  int? _ghost;
  late final AnimationController _drop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);
  int? _animatedFor;
  WeiqiState? _libertiesForState;
  List<int>? _cachedLiberties;

  @override
  void dispose() {
    _drop.dispose();
    _pulse.dispose();
    super.dispose();
  }

  WeiqiState get _state => widget.controller.state;

  ({double margin, double cell}) _metrics(double side) {
    final n = _state.size;
    final cell = side / (n - 1 + 1.3);
    return (margin: (side - cell * (n - 1)) / 2, cell: cell);
  }

  int? _hit(Offset local, double side) {
    final m = _metrics(side);
    final x = ((local.dx - m.margin) / m.cell).round();
    final y = ((local.dy - m.margin) / m.cell).round();
    if (!_state.inside(x, y)) return null;
    return y * _state.size + x;
  }

  void _down(Offset local, double side) {
    if (!widget.controller.canHumanAct) return;
    final i = _hit(local, side);
    if (i != _ghost) setState(() => _ghost = i);
  }

  void _up() {
    final l10n = AppLocalizations.of(context);
    final i = _ghost;
    setState(() => _ghost = null);
    if (i == null || !widget.controller.canHumanAct) return;
    if (!_state.isLegal(i)) {
      Fx.error();
      if (i == _state.koPoint) {
        widget.controller.flash
            .show(l10n.gameWeiqiKoWarning, candy: Candy.cherry);
      } else if (_state.cells[i] < 0) {
        widget.controller.flash
            .show(l10n.gameWeiqiSuicideWarning, candy: Candy.cherry);
      }
      return;
    }
    widget.controller.play(i);
  }

  @override
  Widget build(BuildContext context) {
    final last = _state.lastMove;
    if (last != _animatedFor) {
      _animatedFor = last;
      if (last != null && last >= 0) _drop.forward(from: 0);
    }
    final territory = _state.over ? _state.score().territoryMap : null;
    final showLiberties = widget.controller.showLiberties;
    if (showLiberties) {
      if (_libertiesForState != _state) {
        _libertiesForState = _state;
        _cachedLiberties = _state.libertyCounts();
      }
    } else {
      _libertiesForState = null;
      _cachedLiberties = null;
    }
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Palette.ink, width: 3),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBDDA6), Color(0xFFEFC27E)],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0xFFC9955A), offset: Offset(0, 7)),
          BoxShadow(color: Palette.ink, offset: Offset(0, 9)),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = constraints.maxWidth;
          return Listener(
            onPointerDown: (e) => _down(e.localPosition, side),
            onPointerMove: (e) => _down(e.localPosition, side),
            onPointerUp: (_) => _up(),
            onPointerCancel: (_) => setState(() => _ghost = null),
            child: CustomPaint(
              size: Size.square(side),
              painter: _WeiqiPainter(
                state: _state,
                ghost: _ghost,
                ghostSide: _state.turn,
                hint: widget.controller.hint,
                territoryMap: territory,
                showLiberties: showLiberties,
                liberties: _cachedLiberties,
                drop: _drop,
                pulse: _pulse,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WeiqiPainter extends CustomPainter {
  _WeiqiPainter({
    required this.state,
    required this.ghost,
    required this.ghostSide,
    required this.hint,
    required this.territoryMap,
    required this.showLiberties,
    required this.liberties,
    required this.drop,
    required this.pulse,
  }) : super(repaint: Listenable.merge([drop, pulse]));

  final WeiqiState state;
  final int? ghost;
  final int ghostSide;
  final int? hint;
  final List<int>? territoryMap;
  final bool showLiberties;
  final List<int>? liberties;
  final Animation<double> drop;
  final Animation<double> pulse;

  @override
  void paint(Canvas canvas, Size size) {
    final n = state.size;
    final cell = size.width / (n - 1 + 1.3);
    final margin = (size.width - cell * (n - 1)) / 2;
    Offset at(int i) =>
        Offset(margin + (i % n) * cell, margin + (i ~/ n) * cell);

    final grid = Paint()
      ..color = const Color(0xFFA8743F)
      ..strokeWidth = n >= 19 ? 1.0 : (n >= 13 ? 1.4 : 2.0);
    for (var k = 0; k < n; k++) {
      final d = margin + k * cell;
      canvas.drawLine(Offset(margin, d), Offset(size.width - margin, d), grid);
      canvas.drawLine(Offset(d, margin), Offset(d, size.height - margin), grid);
    }
    canvas.drawRect(
      Rect.fromLTRB(margin, margin, size.width - margin, size.height - margin),
      inkStroke(n >= 19 ? 1.8 : 2.5, color: const Color(0xFF8A5A2B)),
    );

    // Star points (天元 & 星位).
    final starPaint = Paint()..color = const Color(0xFF8A5A2B);
    for (final (x, y) in _starPoints(n)) {
      canvas.drawCircle(at(y * n + x), cell * 0.13, starPaint);
    }

    // Territory markers when the game has ended.
    if (territoryMap != null) {
      final sq = cell * 0.28;
      for (var i = 0; i < territoryMap!.length; i++) {
        final owner = territoryMap![i];
        if (owner < 0) continue;
        final c = at(i);
        final rect = Rect.fromCenter(center: c, width: sq, height: sq);
        canvas.drawRect(
          rect,
          Paint()
            ..color = owner == 0
                ? const Color(0xFF242842).withOpacity(0.75)
                : Colors.white.withOpacity(0.9),
        );
        canvas.drawRect(
          rect,
          inkStroke(1.2, color: Palette.ink.withOpacity(0.55)),
        );
      }
    }

    // Ko marker (hollow square).
    final ko = state.koPoint;
    if (ko != null && state.cells[ko] < 0) {
      final c = at(ko);
      final s = cell * 0.36;
      canvas.drawRect(
        Rect.fromCenter(center: c, width: s, height: s),
        inkStroke(2.0, color: Candy.cherry.face),
      );
    }

    final r = cell * 0.45;
    for (var i = 0; i < state.cells.length; i++) {
      final v = state.cells[i];
      if (v < 0) continue;
      var c = at(i);
      var radius = r;
      if (i == state.lastMove) {
        final t = Curves.easeOutBack.transform(drop.value.clamp(0.0, 1.0));
        radius = r * (1.45 - 0.45 * t);
        c = c.translate(0, -cell * 0.35 * (1 - t));
      }
      paintStone(canvas, c, radius, v);
      if (showLiberties && liberties != null) {
        if (i == state.lastMove) {
          canvas.drawCircle(
            c,
            radius * 0.84,
            inkStroke((r * 0.16).clamp(1.2, 3.0), color: Candy.cherry.face),
          );
        }
        final libs = liberties![i];
        if (libs > 0) {
          final text = '$libs';
          final fontSize = radius *
              (text.length == 1 ? 1.05 : (text.length == 2 ? 0.82 : 0.65));
          final Color textColor;
          if (libs == 1) {
            textColor = v == 0 ? const Color(0xFFFF6B70) : Candy.cherry.shade;
          } else if (libs == 2) {
            textColor = v == 0 ? Candy.sun.face : const Color(0xFFD97706);
          } else {
            textColor = v == 0 ? Colors.white : Palette.ink;
          }
          final tp = TextPainter(
            text: TextSpan(
              text: text,
              style: TextStyle(
                fontFamily: FunFonts.family,
                fontSize: fontSize,
                fontWeight: FontWeight.w900,
                color: textColor,
                height: 1.0,
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout();
          tp.paint(canvas, c - Offset(tp.width / 2, tp.height / 2));
        }
      } else if (i == state.lastMove) {
        canvas.drawCircle(c, r * 0.22, Paint()..color = Candy.cherry.face);
      }
    }

    final h = hint;
    if (h != null && h >= 0 && state.cells[h] < 0) {
      final c = at(h);
      canvas.drawCircle(
        c,
        r * (0.8 + 0.25 * pulse.value),
        Paint()..color = Candy.sun.face.withOpacity(0.55),
      );
      canvas.drawCircle(c, r * (0.8 + 0.25 * pulse.value), inkStroke(2.2));
    }

    final g = ghost;
    if (g != null) {
      final c = at(g);
      final legal = state.isLegal(g);
      final guide = Paint()
        ..color =
            (legal ? Candy.ocean.face : Candy.cherry.face).withOpacity(0.5)
        ..strokeWidth = 2.5;
      canvas.drawLine(
          Offset(margin, c.dy), Offset(size.width - margin, c.dy), guide);
      canvas.drawLine(
          Offset(c.dx, margin), Offset(c.dx, size.height - margin), guide);
      if (state.cells[g] < 0) {
        if (legal) {
          paintStone(canvas, c, r, ghostSide, opacity: 0.55);
        } else {
          canvas.drawCircle(
            c,
            r * 0.7,
            Paint()..color = Candy.cherry.face.withOpacity(0.5),
          );
        }
      }
    }
  }

  List<(int, int)> _starPoints(int n) {
    if (n == 9) {
      return const [(2, 2), (6, 2), (4, 4), (2, 6), (6, 6)];
    }
    if (n == 13) {
      return const [(3, 3), (9, 3), (6, 6), (3, 9), (9, 9)];
    }
    return const [
      (3, 3),
      (9, 3),
      (15, 3),
      (3, 9),
      (9, 9),
      (15, 9),
      (3, 15),
      (9, 15),
      (15, 15),
    ];
  }

  @override
  bool shouldRepaint(_WeiqiPainter old) =>
      old.state != state ||
      old.ghost != ghost ||
      old.hint != hint ||
      old.showLiberties != showLiberties ||
      old.liberties != liberties;
}
