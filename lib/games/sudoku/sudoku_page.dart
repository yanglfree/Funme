import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/game/ai_bridge.dart';

import '../../core/audio/sound_service.dart';
import '../../core/feedback/fx.dart';
import '../../core/storage/app_store.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/candy_button.dart';
import '../../core/widgets/candy_panel.dart';
import '../../core/widgets/exit_dialog.dart';
import '../../core/widgets/game_scaffold.dart';
import '../../core/widgets/particles.dart';
import '../../core/widgets/result_overlay.dart';
import '../../core/widgets/setup_sheet.dart';
import '../../core/widgets/sky_background.dart';
import '../../features/records/game_records_page.dart';
import '../catalog.dart';
import 'sudoku_rules.dart';
import '../../l10n/l10n.dart';

class SudokuPage extends StatefulWidget {
  const SudokuPage({super.key});

  static Widget create(BuildContext context) => const SudokuPage();

  @override
  State<SudokuPage> createState() => _SudokuPageState();
}

class _SudokuPageState extends State<SudokuPage> {
  final _particles = ParticleController();
  final _focus = FocusNode();

  String _level = 'easy';
  List<int> _given = List.filled(81, 0);
  List<int> _solution = List.filled(81, 0);
  List<int> _grid = List.filled(81, 0);
  List<int> _notes = List.filled(81, 0); // bit d set = pencil mark d
  final List<_SudokuStep> _undoStack = [];
  int? _selected;
  bool _noteMode = false;
  bool _loading = true;
  bool _done = false;
  int _hints = 0;
  int _seconds = 0;
  Timer? _timer;
  int _seed = DateTime.now().millisecondsSinceEpoch;

  bool get _canUndo => !_loading && !_done && _undoStack.isNotEmpty;

  void _recordStep() {
    if (_undoStack.length >= 60) _undoStack.removeAt(0);
    _undoStack.add(_SudokuStep(List.of(_grid), List.of(_notes), _selected));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkSessionOrSetup());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _particles.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _saveSession() {
    if (_loading || _done) return;
    AppStore.instance.saveSession(GameCatalog.sudoku.id, {
      'level': _level,
      'given': _given,
      'solution': _solution,
      'grid': _grid,
      'notes': _notes,
      'hints': _hints,
      'seconds': _seconds,
      'undo': [
        for (final s in _undoStack)
          {'g': s.grid, 'n': s.notes, 's': s.selected},
      ],
    });
  }

  Future<void> _checkSessionOrSetup() async {
    final saved = AppStore.instance.session(GameCatalog.sudoku.id);
    if (saved != null) {
      try {
        final given = (saved['given'] as List).cast<int>();
        final solution = (saved['solution'] as List).cast<int>();
        final grid = (saved['grid'] as List).cast<int>();
        final notes = (saved['notes'] as List).cast<int>();
        final level = saved['level'] as String? ?? 'easy';
        final hints = saved['hints'] as int? ?? 0;
        final seconds = saved['seconds'] as int? ?? 0;
        final undoRaw = saved['undo'];
        final restoredUndo = <_SudokuStep>[];
        if (undoRaw is List) {
          for (final item in undoRaw) {
            if (item is! Map) continue;
            final g = (item['g'] as List?)?.cast<int>();
            final n = (item['n'] as List?)?.cast<int>();
            if (g != null && g.length == 81 && n != null && n.length == 81) {
              restoredUndo.add(_SudokuStep(g, n, item['s'] as int?));
            }
          }
        }
        if (given.length == 81 && solution.length == 81 && grid.length == 81) {
          _timer?.cancel();
          setState(() {
            _level = level;
            _given = given;
            _solution = solution;
            _grid = grid;
            _notes = notes.length == 81 ? notes : List.filled(81, 0);
            _undoStack
              ..clear()
              ..addAll(restoredUndo);
            _hints = hints;
            _seconds = seconds;
            _done = false;
            _loading = false;
            _selected = null;
            _noteMode = false;
          });
          _timer = Timer.periodic(const Duration(seconds: 1), (_) {
            if (mounted && !_done) {
              setState(() => _seconds++);
              if (_seconds % 5 == 0) _saveSession();
            }
          });
          _focus.requestFocus();
          return;
        }
      } catch (_) {}
    }
    await _openSetup();
  }

  Future<void> _openSetup() async {
    final l10n = AppLocalizations.of(context);
    final raw = AppStore.instance.setup(GameCatalog.sudoku.id) ?? const {};
    final values = await showSetupSheet(
      context,
      title: GameCatalog.sudoku.copy(l10n).name,
      initial: {for (final e in raw.entries) e.key: '${e.value}'},
      groups: [
        SetupGroup(key: 'level', title: l10n.commonLevelLabel, choices: [
          SetupChoice('easy', l10n.gameSudokuLevelEasy, candy: Candy.mint),
          SetupChoice('normal', l10n.gameSudokuLevelNormal, candy: Candy.sun),
          SetupChoice('hard', l10n.gameSudokuLevelHard, candy: Candy.cherry),
        ]),
      ],
    );
    if (!mounted) return;
    if (values == null && !_loading && !_done) return;
    final v = values ?? {for (final e in raw.entries) e.key: '${e.value}'};
    if (values != null) {
      AppStore.instance.saveSetup(GameCatalog.sudoku.id, values);
    }
    AppStore.instance.clearSession(GameCatalog.sudoku.id);
    final level = v['level'];
    _level = Sudoku.clueCounts.containsKey(level) ? level! : 'easy';
    await _newGame();
  }

  Future<void> _newGame() async {
    _timer?.cancel();
    setState(() => _loading = true);
    final seed = _seed++;
    final out = await runAiInts(
          'sudoku',
          [seed, Sudoku.clueCounts[_level]!],
          () =>
              compute(Sudoku.generateEntry, (seed, Sudoku.clueCounts[_level]!)),
        ) ??
        Sudoku.generateEntry((seed, Sudoku.clueCounts[_level]!));
    if (!mounted) return;
    setState(() {
      _given = out.sublist(0, 81);
      _solution = out.sublist(81);
      _grid = List.of(_given);
      _notes = List.filled(81, 0);
      _undoStack.clear();
      _selected = null;
      _noteMode = false;
      _hints = 0;
      _seconds = 0;
      _done = false;
      _loading = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && !_done) setState(() => _seconds++);
    });
    _focus.requestFocus();
  }

  bool _fixed(int i) => _given[i] != 0;

  void _select(int i) {
    if (_done || _loading) return;
    Fx.play(Sfx.tap, volume: 0.4);
    setState(() => _selected = i);
  }

  void _enter(int digit) {
    final i = _selected;
    if (i == null || _fixed(i) || _done) return;
    if (_noteMode) {
      if (_grid[i] != 0) return;
      Fx.play(Sfx.tap, volume: 0.4);
      _recordStep();
      setState(() => _notes[i] ^= 1 << digit);
      _saveSession();
      return;
    }
    _recordStep();
    setState(() {
      _grid[i] = _grid[i] == digit ? 0 : digit;
      _notes[i] = 0;
      if (_grid[i] != 0) _clearNotesAround(i, digit);
    });
    if (_grid[i] == 0) {
      _saveSession();
      return;
    }
    if (Sudoku.conflicts(_grid).contains(i)) {
      Fx.play(Sfx.error, buzz: Buzz.light);
    } else {
      Fx.play(Sfx.place, buzz: Buzz.tap);
      _checkDone();
    }
    _saveSession();
  }

  void _clearNotesAround(int i, int digit) {
    for (var j = 0; j < 81; j++) {
      if (Sudoku.sees(i, j)) _notes[j] &= ~(1 << digit);
    }
  }

  void _erase() {
    final i = _selected;
    if (i == null || _fixed(i) || _done) return;
    if (_grid[i] == 0 && _notes[i] == 0) return;
    Fx.tap();
    _recordStep();
    setState(() {
      _grid[i] = 0;
      _notes[i] = 0;
    });
    _saveSession();
  }

  void _hint() {
    if (_done) return;
    var i = _selected;
    if (i == null || _fixed(i) || _grid[i] == _solution[i]) {
      final wrong = [
        for (var k = 0; k < 81; k++)
          if (_grid[k] != _solution[k]) k
      ];
      if (wrong.isEmpty) return;
      i = wrong.first;
    }
    _recordStep();
    Fx.play(Sfx.star, buzz: Buzz.light);
    setState(() {
      _selected = i;
      _grid[i!] = _solution[i];
      _notes[i] = 0;
      _clearNotesAround(i, _solution[i]);
      _hints++;
    });
    _saveSession();
    _checkDone();
  }

  void _undo() {
    if (!_canUndo) return;
    Fx.play(Sfx.undo, buzz: Buzz.light);
    final prev = _undoStack.removeLast();
    setState(() {
      _grid = List.of(prev.grid);
      _notes = List.of(prev.notes);
      _selected = prev.selected;
    });
    _saveSession();
  }

  void _checkDone() {
    if (!Sudoku.isSolved(_grid)) return;
    _done = true;
    _timer?.cancel();
    AppStore.instance.clearSession(GameCatalog.sudoku.id);
    _finish();
  }

  Future<void> _openRecords() async {
    final wasRunning = !_done && !_loading;
    _timer?.cancel();
    await openGameRecords(context, GameCatalog.sudoku);
    if (!mounted) return;
    if (wasRunning && !_done && !_loading) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted && !_done) setState(() => _seconds++);
      });
    }
    _focus.requestFocus();
  }

  Future<bool> _confirmRestart() async {
    final wasRunning = !_done && !_loading;
    _timer?.cancel();
    final shouldRestart = await showRestartGameDialog(context);
    if (!mounted) return false;
    if (!shouldRestart && wasRunning && !_done && !_loading) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted && !_done) setState(() => _seconds++);
      });
      _focus.requestFocus();
    }
    return shouldRestart;
  }

  Future<void> _finish() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final stars = Sudoku.starsFor(level: _level, hints: _hints);
    final outcome = AppStore.instance.submit(
      GameCatalog.sudoku.id,
      stars: stars,
      win: true,
      score: _seconds,
      lowerIsBetter: true,
      outcome: RoundOutcome.win,
      durationSeconds: _seconds,
      mode: _levelLabel(l10n, _level),
      summary: _hints == 0
          ? l10n.gameSudokuSummaryNoHints
          : l10n.gameSudokuSummaryHints(_hints),
      stats: {'level': _level, 'hints': _hints},
    );
    final action = await showResultOverlay(
      context,
      kind: ResultKind.win,
      title: l10n.gameSudokuWinTitle,
      message: _hints == 0
          ? l10n.gameSudokuWinMessageNoHints
          : l10n.gameSudokuWinMessageHints(_hints),
      stars: stars,
      newRecord: outcome.newBestScore,
      bestRank: outcome.bestRank,
      stats: [
        (l10n.commonTimeLabel, _clock(_seconds)),
        (l10n.commonLevelLabel, _levelLabel(l10n, _level)),
        (l10n.commonHintsLabel, '$_hints'),
      ],
    );
    if (!mounted) return;
    if (action == ResultAction.home) {
      Navigator.of(context).maybePop();
    } else {
      _newGame();
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    final k = e.logicalKey;
    final hasModifier = HardwareKeyboard.instance.isControlPressed ||
        HardwareKeyboard.instance.isMetaPressed;
    if (hasModifier && k == LogicalKeyboardKey.keyZ) {
      _undo();
      return KeyEventResult.handled;
    }
    final label = k.keyLabel;
    if (label.length == 1 && '123456789'.contains(label)) {
      _enter(int.parse(label));
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.backspace || k == LogicalKeyboardKey.delete) {
      _erase();
      return KeyEventResult.handled;
    }
    final s = _selected;
    if (s != null) {
      final next = {
        LogicalKeyboardKey.arrowUp: s - 9,
        LogicalKeyboardKey.arrowDown: s + 9,
        LogicalKeyboardKey.arrowLeft: s % 9 == 0 ? -1 : s - 1,
        LogicalKeyboardKey.arrowRight: s % 9 == 8 ? -1 : s + 1,
      }[k];
      if (next != null && next >= 0 && next < 81) {
        setState(() => _selected = next);
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final copy = GameCatalog.sudoku.copy(l10n);
    final remaining = List.filled(10, 9);
    for (final v in _grid) {
      if (v != 0) remaining[v]--;
    }
    return Focus(
      focusNode: _focus,
      autofocus: true,
      onKeyEvent: _onKey,
      child: GameScaffold(
        title: copy.name,
        scenery: Scenery.grape,
        rules: copy.rules,
        onRecords: _openRecords,
        onRestart: _openSetup,
        onConfirmRestart: _confirmRestart,
        particles: _particles,
        isGameActive: () => !_loading && !_done,
        onExit: _saveSession,
        header: Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 6,
          children: [
            CandyChip(
                label: _levelLabel(l10n, _level),
                candy: Candy.grape,
                fontSize: 16),
            CandyChip(label: _clock(_seconds), candy: Candy.sun, fontSize: 16),
            CandyChip(
                label: '${l10n.commonHintsLabel} $_hints',
                candy: Candy.cream,
                fontSize: 16),
          ],
        ),
        body: Center(
          child: AspectRatio(
            aspectRatio: 1,
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : LayoutBuilder(builder: (context, c) {
                    final side = c.maxWidth;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapUp: (d) {
                        final col = (d.localPosition.dx / side * 9).floor();
                        final row = (d.localPosition.dy / side * 9).floor();
                        if (col < 0 || col > 8 || row < 0 || row > 8) return;
                        _select(row * 9 + col);
                      },
                      child: CustomPaint(
                        size: Size.square(side),
                        painter: _SudokuPainter(
                          given: _given,
                          grid: _grid,
                          notes: _notes,
                          selected: _selected,
                          conflicts: Sudoku.conflicts(_grid),
                        ),
                      ),
                    );
                  }),
          ),
        ),
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 8,
              children: [
                CandyIconButton(
                  icon: Icons.undo_rounded,
                  candy: Candy.ocean,
                  onTap: _canUndo ? _undo : null,
                ),
                CandyIconButton(
                  icon: Icons.edit_rounded,
                  candy: _noteMode ? Candy.sun : Candy.cream,
                  onTap: () => setState(() => _noteMode = !_noteMode),
                ),
                CandyIconButton(
                  icon: Icons.backspace_rounded,
                  candy: Candy.berry,
                  onTap: _erase,
                ),
                CandyIconButton(
                  icon: Icons.lightbulb_rounded,
                  candy: Candy.mint,
                  onTap: _hint,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 6,
              runSpacing: 6,
              children: [
                for (var d = 1; d <= 9; d++)
                  CandyButton(
                    label: '$d',
                    width: 44,
                    height: 46,
                    lip: 4,
                    radius: 14,
                    fontSize: 22,
                    candy: _noteMode ? Candy.sun : Candy.grape,
                    foreground: _noteMode ? Palette.ink : Colors.white,
                    onTap: remaining[d] <= 0 ? null : () => _enter(d),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String _clock(int s) =>
    '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

String _levelLabel(AppLocalizations l10n, String l) => switch (l) {
      'easy' => l10n.gameSudokuLevelEasy,
      'normal' => l10n.gameSudokuLevelNormal,
      _ => l10n.gameSudokuLevelHard,
    };

class _SudokuPainter extends CustomPainter {
  _SudokuPainter({
    required this.given,
    required this.grid,
    required this.notes,
    required this.selected,
    required this.conflicts,
  });

  final List<int> given;
  final List<int> grid;
  final List<int> notes;
  final int? selected;
  final Set<int> conflicts;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final cell = s / 9;
    final board =
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(s * 0.03));
    canvas.drawRRect(board, Paint()..color = Palette.cream);
    canvas.save();
    canvas.clipRRect(board);

    final sel = selected;
    final selVal = sel == null ? 0 : grid[sel];
    for (var i = 0; i < 81; i++) {
      final rect = Rect.fromLTWH((i % 9) * cell, (i ~/ 9) * cell, cell, cell);
      Color? fill;
      if (sel != null) {
        if (i == sel) {
          fill = Candy.sun.face;
        } else if (selVal != 0 && grid[i] == selVal) {
          fill = Candy.sun.light;
        } else if (Sudoku.sees(sel, i)) {
          fill = Candy.ocean.light.withOpacity(0.45);
        }
      }
      if (conflicts.contains(i)) {
        fill = Candy.cherry.light;
      }
      if (fill != null) canvas.drawRect(rect, Paint()..color = fill);
    }

    final thin = Paint()
      ..color = Palette.inkSoft.withOpacity(0.45)
      ..strokeWidth = 1;
    final thick = Paint()
      ..color = Palette.ink
      ..strokeWidth = 3;
    for (var k = 1; k < 9; k++) {
      final p = k * cell;
      final paint = k % 3 == 0 ? thick : thin;
      canvas.drawLine(Offset(p, 0), Offset(p, s), paint);
      canvas.drawLine(Offset(0, p), Offset(s, p), paint);
    }

    for (var i = 0; i < 81; i++) {
      final origin = Offset((i % 9) * cell, (i ~/ 9) * cell);
      final v = grid[i];
      if (v != 0) {
        final color = given[i] != 0
            ? Palette.ink
            : (conflicts.contains(i) ? Candy.cherry.shade : Candy.grape.shade);
        _text(canvas, '$v', origin + Offset(cell / 2, cell / 2), cell * 0.62,
            color, given[i] != 0 ? FontWeight.w900 : FontWeight.w700);
      } else if (notes[i] != 0) {
        for (var d = 1; d <= 9; d++) {
          if ((notes[i] & (1 << d)) == 0) continue;
          final c = origin +
              Offset(((d - 1) % 3 + 0.5) * cell / 3,
                  ((d - 1) ~/ 3 + 0.5) * cell / 3);
          _text(canvas, '$d', c, cell * 0.24, Palette.inkSoft, FontWeight.w700);
        }
      }
    }
    canvas.restore();
    canvas.drawRRect(
        board,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..color = Palette.ink);
  }

  void _text(Canvas canvas, String text, Offset center, double size,
      Color color, FontWeight weight) {
    final tp = TextPainter(
      text: TextSpan(
          text: text,
          style: TextStyle(
              fontFamily: FunFonts.family,
              color: color,
              fontSize: size,
              fontWeight: weight)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_SudokuPainter old) => true;
}

@immutable
class _SudokuStep {
  const _SudokuStep(this.grid, this.notes, this.selected);

  final List<int> grid;
  final List<int> notes;
  final int? selected;
}
