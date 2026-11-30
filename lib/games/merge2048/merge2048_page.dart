import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/audio/sound_service.dart';
import '../../core/feedback/fx.dart';
import '../../core/storage/app_store.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/candy_button.dart';
import '../../core/widgets/candy_panel.dart';
import '../../core/widgets/exit_dialog.dart';
import '../../core/widgets/game_scaffold.dart';
import '../../core/widgets/outlined_text.dart';
import '../../core/widgets/particles.dart';
import '../../core/widgets/result_overlay.dart';
import '../../core/widgets/setup_sheet.dart';
import '../../core/widgets/sky_background.dart';
import '../../features/records/game_records_page.dart';
import '../catalog.dart';
import 'merge2048_rules.dart';
import '../../l10n/l10n.dart';

class Merge2048Page extends StatefulWidget {
  const Merge2048Page({super.key});

  static Widget create(BuildContext context) => const Merge2048Page();

  @override
  State<Merge2048Page> createState() => _Merge2048PageState();
}

class _Merge2048PageState extends State<Merge2048Page> {
  final _particles = ParticleController();
  final _focus = FocusNode();
  final _boardKey = GlobalKey();
  final Stopwatch _roundWatch = Stopwatch();

  Merge2048 _game = Merge2048();
  final List<Merge2048> _undoStack = [];
  int _size = 4;
  bool _celebrated = false;
  bool _finishing = false;
  Offset _drag = Offset.zero;
  bool _swiped = false;
  double _side = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkSessionOrSetup());
  }

  @override
  void dispose() {
    _particles.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _saveSession() {
    if (_finishing || !_game.canMove || _game.tiles.isEmpty) return;
    AppStore.instance.saveSession(GameCatalog.merge2048.id, {
      ..._game.toJson(),
      'undo': [for (final u in _undoStack) u.toJson()],
    });
  }

  Future<void> _checkSessionOrSetup() async {
    final saved = AppStore.instance.session(GameCatalog.merge2048.id);
    if (saved != null) {
      try {
        final restored = Merge2048.fromJson(saved);
        if (restored.tiles.isNotEmpty) {
          final undoRaw = saved['undo'];
          final restoredUndo = <Merge2048>[];
          if (undoRaw is List) {
            for (final item in undoRaw) {
              if (item is Map<String, dynamic>) {
                restoredUndo.add(Merge2048.fromJson(item));
              } else if (item is Map) {
                restoredUndo
                    .add(Merge2048.fromJson(item.cast<String, dynamic>()));
              }
            }
          }
          setState(() {
            _game = restored;
            _size = restored.size;
            _undoStack
              ..clear()
              ..addAll(restoredUndo);
            _celebrated = false;
            _finishing = false;
          });
          _roundWatch
            ..reset()
            ..start();
          _focus.requestFocus();
          return;
        }
      } catch (_) {}
    }
    await _openSetup();
  }

  Future<void> _openSetup() async {
    final l10n = AppLocalizations.of(context);
    final raw = AppStore.instance.setup(GameCatalog.merge2048.id) ?? const {};
    final values = await showSetupSheet(
      context,
      title: GameCatalog.merge2048.copy(l10n).name,
      initial: {for (final e in raw.entries) e.key: '${e.value}'},
      groups: [
        SetupGroup(key: 'size', title: l10n.gameMerge2048BoardTitle, choices: [
          SetupChoice('4', l10n.gameMerge2048SizeClassic, candy: Candy.orange),
          SetupChoice('5', l10n.gameMerge2048SizeRelaxed, candy: Candy.mint),
        ]),
      ],
    );
    if (!mounted) return;
    if (values == null && !_finishing && _game.tiles.isNotEmpty) return;
    final v = values ?? {for (final e in raw.entries) e.key: '${e.value}'};
    if (values != null) {
      AppStore.instance.saveSetup(GameCatalog.merge2048.id, values);
    }
    AppStore.instance.clearSession(GameCatalog.merge2048.id);
    _size = int.tryParse(v['size'] ?? '') == 5 ? 5 : 4;
    _newGame();
  }

  void _newGame() {
    _roundWatch
      ..reset()
      ..start();
    setState(() {
      _game = Merge2048(size: _size);
      _undoStack.clear();
      _celebrated = false;
      _finishing = false;
    });
    _focus.requestFocus();
  }

  void _slide(MergeDir d) {
    if (_finishing) return;
    final before = _game.clone();
    if (!_game.move(d)) {
      Fx.play(Sfx.error, volume: 0.4);
      return;
    }
    if (_undoStack.length >= 40) _undoStack.removeAt(0);
    _undoStack.add(before);
    final merged = _game.tiles.where((t) => t.merged).toList();
    if (merged.isEmpty) {
      Fx.play(Sfx.slide, volume: 0.6, buzz: Buzz.tap);
    } else {
      Fx.play(Sfx.merge, buzz: Buzz.light);
      final big = merged.reduce((a, b) => a.value >= b.value ? a : b);
      if (big.value >= 64) _burst(big);
    }
    _saveSession();
    setState(() {});
    if (_game.maxTile >= Merge2048.target && !_celebrated) {
      _celebrated = true;
      _finish(win: true);
    } else if (!_game.canMove) {
      _finish(win: false);
    }
  }

  void _burst(MergeTile t) {
    final ctx = _boardKey.currentContext;
    if (ctx == null || _side == 0) return;
    final cell = _side / _game.size;
    _particles.burstFrom(
        ctx, Offset((t.col + 0.5) * cell, (t.row + 0.5) * cell),
        count: 16,
        colors: const [Color(0xFFFFC83D), Colors.white, Color(0xFFFF8C42)]);
  }

  void _undoMove() {
    if (_undoStack.isEmpty || _finishing) return;
    Fx.play(Sfx.undo, buzz: Buzz.light);
    setState(() {
      _game = _undoStack.removeLast();
    });
    _saveSession();
  }

  Future<void> _openRecords() async {
    final wasRunning = _roundWatch.isRunning;
    if (wasRunning) _roundWatch.stop();
    await openGameRecords(context, GameCatalog.merge2048);
    if (!mounted) return;
    if (wasRunning && !_finishing) _roundWatch.start();
    _focus.requestFocus();
  }

  Future<bool> _confirmRestart() async {
    final wasRunning = _roundWatch.isRunning;
    if (wasRunning) _roundWatch.stop();
    final shouldRestart = await showRestartGameDialog(context);
    if (!mounted) return false;
    if (!shouldRestart && wasRunning && !_finishing) {
      _roundWatch.start();
      _focus.requestFocus();
    }
    return shouldRestart;
  }

  Future<void> _finish({required bool win}) async {
    _finishing = true;
    _roundWatch.stop();
    AppStore.instance.clearSession(GameCatalog.merge2048.id);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final top = _game.maxTile;
    final stars = Merge2048.starsFor(top);
    final id = GameCatalog.merge2048.id;
    final elapsed = _roundWatch.elapsed.inSeconds;
    final outcome = AppStore.instance.submit(
      id,
      stars: win ? 3 : stars,
      win: win,
      score: _game.score,
      outcome: (win || stars > 0) ? RoundOutcome.win : RoundOutcome.lose,
      durationSeconds: elapsed > 0 ? elapsed : null,
      mode: '${_game.size}×${_game.size}',
      summary: l10n.gameMerge2048Summary(top),
      stats: {'maxTile': top, 'size': _game.size},
    );
    final best = AppStore.instance.record(id).bestScore ?? _game.score;
    final action = await showResultOverlay(
      context,
      kind: win || stars > 0 ? ResultKind.win : ResultKind.lose,
      title: win
          ? l10n.gameMerge2048WinTitle
          : (stars > 0
              ? l10n.gameMerge2048GreatTitle
              : l10n.gameMerge2048NoSpaceTitle),
      message:
          win ? l10n.gameMerge2048WinMessage : l10n.gameMerge2048LoseMessage,
      stars: win ? 3 : stars,
      newRecord: outcome.newBestScore,
      bestRank: outcome.bestRank,
      nextLabel: win ? l10n.gameMerge2048KeepGoing : null,
      stats: [
        (l10n.commonScoreLabel, '${_game.score}'),
        (l10n.commonMaxLabel, '$top'),
        (l10n.commonBestLabel, '$best'),
      ],
    );
    if (!mounted) return;
    switch (action) {
      case ResultAction.home:
        Navigator.of(context).maybePop();
      case ResultAction.again:
        _newGame();
      case ResultAction.next:
        _roundWatch.start();
        setState(() => _finishing = false);
        _focus.requestFocus();
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    final hasModifier = HardwareKeyboard.instance.isControlPressed ||
        HardwareKeyboard.instance.isMetaPressed;
    if (hasModifier && e.logicalKey == LogicalKeyboardKey.keyZ) {
      _undoMove();
      return KeyEventResult.handled;
    }
    final dir = {
      LogicalKeyboardKey.arrowUp: MergeDir.up,
      LogicalKeyboardKey.keyW: MergeDir.up,
      LogicalKeyboardKey.arrowDown: MergeDir.down,
      LogicalKeyboardKey.keyS: MergeDir.down,
      LogicalKeyboardKey.arrowLeft: MergeDir.left,
      LogicalKeyboardKey.keyA: MergeDir.left,
      LogicalKeyboardKey.arrowRight: MergeDir.right,
      LogicalKeyboardKey.keyD: MergeDir.right,
    }[e.logicalKey];
    if (dir == null) return KeyEventResult.ignored;
    _slide(dir);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final copy = GameCatalog.merge2048.copy(l10n);
    final best =
        AppStore.instance.record(GameCatalog.merge2048.id).bestScore ?? 0;
    return Focus(
      focusNode: _focus,
      autofocus: true,
      onKeyEvent: _onKey,
      child: GameScaffold(
        title: copy.name,
        scenery: Scenery.sunset,
        rules: copy.rules,
        onRecords: _openRecords,
        onRestart: _openSetup,
        onConfirmRestart: _confirmRestart,
        particles: _particles,
        isGameActive: () => !_finishing && _game.tiles.isNotEmpty,
        onExit: _saveSession,
        actions: [
          CandyIconButton(
            icon: Icons.undo_rounded,
            candy: Candy.ocean,
            onTap: _undoStack.isEmpty || _finishing ? null : _undoMove,
          ),
        ],
        header: Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 6,
          children: [
            CandyChip(
                label: '${l10n.commonScoreLabel} ${_game.score}',
                candy: Candy.sun,
                fontSize: 16),
            CandyChip(
                label: '${l10n.commonBestLabel} $best',
                candy: Candy.cream,
                fontSize: 16),
            CandyChip(
                label: '${l10n.commonMaxLabel} ${_game.maxTile}',
                candy: Candy.orange,
                fontSize: 16),
          ],
        ),
        body: Center(
          child: AspectRatio(
            aspectRatio: 1,
            child: LayoutBuilder(builder: (context, c) {
              _side = c.maxWidth;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onPanStart: (_) {
                  _drag = Offset.zero;
                  _swiped = false;
                },
                onPanUpdate: (d) {
                  if (_swiped) return;
                  _drag += d.delta;
                  if (_drag.distance < 24) return;
                  _swiped = true;
                  if (_drag.dx.abs() > _drag.dy.abs()) {
                    _slide(_drag.dx > 0 ? MergeDir.right : MergeDir.left);
                  } else {
                    _slide(_drag.dy > 0 ? MergeDir.down : MergeDir.up);
                  }
                },
                child: _Board(key: _boardKey, game: _game),
              );
            }),
          ),
        ),
        footer: Text(l10n.gameMerge2048Footer,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: Palette.ink, fontWeight: FontWeight.w800, fontSize: 14)),
      ),
    );
  }
}

Candy _candyFor(int v) => switch (v) {
      2 => Candy.cream,
      4 => Candy.wood,
      8 => Candy.orange,
      16 => Candy.cherry,
      32 => Candy.berry,
      64 => Candy.grape,
      128 => Candy.sun,
      256 => Candy.lime,
      512 => Candy.mint,
      1024 => Candy.ocean,
      2048 => Candy.sun,
      _ => Candy.slate,
    };

class _Board extends StatelessWidget {
  const _Board({super.key, required this.game});

  final Merge2048 game;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final n = game.size;
      final side = c.maxWidth;
      final inner = side - 6; // inside the 3px border
      final gap = inner * 0.025;
      final cell = (inner - gap * (n + 1)) / n;
      Offset pos(int r, int col) =>
          Offset(gap + col * (cell + gap), gap + r * (cell + gap));
      return DecoratedBox(
        decoration: BoxDecoration(
          color: Candy.wood.shade,
          borderRadius: BorderRadius.circular(side * 0.04),
          border: Border.all(color: Palette.ink, width: 3),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            for (var r = 0; r < n; r++)
              for (var col = 0; col < n; col++)
                Positioned(
                  left: pos(r, col).dx,
                  top: pos(r, col).dy,
                  width: cell,
                  height: cell,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Palette.ink.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(cell * 0.16),
                    ),
                  ),
                ),
            // Absorbed tiles first so survivors draw on top of them.
            for (final t in game.ghosts)
              _tile(t, pos(t.row, t.col), cell, ghost: true),
            for (final t in game.tiles) _tile(t, pos(t.row, t.col), cell),
          ],
        ),
      );
    });
  }

  Widget _tile(MergeTile t, Offset p, double cell, {bool ghost = false}) {
    return AnimatedPositioned(
      key: ValueKey('t${t.id}${ghost ? 'g' : ''}'),
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      left: p.dx,
      top: p.dy,
      width: cell,
      height: cell,
      child: _TileFace(
        key: ValueKey('${t.id}:${t.value}'),
        value: t.value,
        cell: cell,
        begin: t.fresh ? 0.0 : (t.merged ? 1.22 : 1.0),
      ),
    );
  }
}

class _TileFace extends StatelessWidget {
  const _TileFace(
      {super.key,
      required this.value,
      required this.cell,
      required this.begin});

  final int value;
  final double cell;
  final double begin;

  @override
  Widget build(BuildContext context) {
    final candy = _candyFor(value);
    final digits = '$value'.length;
    final size = cell * (digits <= 2 ? 0.46 : (digits == 3 ? 0.38 : 0.3));
    final light = value <= 4;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: begin, end: 1),
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOutBack,
      builder: (context, s, child) => Transform.scale(scale: s, child: child),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: candy.face,
          borderRadius: BorderRadius.circular(cell * 0.16),
          border: Border.all(color: Palette.ink, width: 2.5),
          boxShadow: [
            BoxShadow(color: candy.shade, offset: Offset(0, cell * 0.05))
          ],
        ),
        child: Center(
          child: light
              ? Text('$value',
                  style: FunText.display(color: Palette.ink, size: size))
              : OutlinedText('$value', size: size, strokeWidth: size * 0.2),
        ),
      ),
    );
  }
}
