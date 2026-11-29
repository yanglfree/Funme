import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/palette.dart';
import '../layout/side_panel_scope.dart';
import 'candy_button.dart';
import 'candy_panel.dart';
import 'exit_dialog.dart';
import 'outlined_text.dart';
import 'particles.dart';
import 'rules_sheet.dart';
import 'sky_background.dart';

/// Standard game page frame: animated background, top bar with back /
/// rules / restart, an optional header, the play area and a footer.
class GameScaffold extends StatefulWidget {
  const GameScaffold({
    super.key,
    required this.title,
    required this.body,
    this.scenery = Scenery.sky,
    this.rules,
    this.onRecords,
    this.onRestart,
    this.actions = const [],
    this.header,
    this.footer,
    this.particles,
    this.hills = false,
    this.isGameActive,
    this.onConfirmExit,
    this.onConfirmRestart,
    this.onExit,
  });

  final String title;
  final Widget body;
  final Scenery scenery;
  final List<String>? rules;
  final VoidCallback? onRecords;
  final VoidCallback? onRestart;
  final List<Widget> actions;
  final Widget? header;
  final Widget? footer;
  final ParticleController? particles;
  final bool hills;
  final bool Function()? isGameActive;
  final Future<bool> Function()? onConfirmExit;
  final Future<bool> Function()? onConfirmRestart;
  final FutureOr<void> Function()? onExit;

  @override
  State<GameScaffold> createState() => _GameScaffoldState();
}

class _GameScaffoldState extends State<GameScaffold> {
  bool _isExiting = false;
  bool _isRestarting = false;

  Future<void> _handleRestart(BuildContext context) async {
    final restart = widget.onRestart;
    if (restart == null || _isRestarting || _isExiting) return;
    final active = widget.isGameActive?.call() ?? true;
    if (active) {
      _isRestarting = true;
      try {
        final confirm = widget.onConfirmRestart != null
            ? widget.onConfirmRestart!()
            : showRestartGameDialog(context);
        final shouldRestart = await confirm;
        if (!context.mounted) return;
        if (shouldRestart) {
          restart();
        }
      } finally {
        if (mounted) {
          _isRestarting = false;
        }
      }
    } else {
      restart();
    }
  }

  Future<void> _handleBack(BuildContext context) async {
    if (_isExiting) return;
    final active = widget.isGameActive?.call() ?? false;
    if (active) {
      _isExiting = true;
      try {
        final confirm = widget.onConfirmExit != null
            ? widget.onConfirmExit!()
            : showExitGameDialog(context);
        final shouldExit = await confirm;
        if (!context.mounted) return;
        if (shouldExit) {
          await widget.onExit?.call();
          if (!context.mounted) return;
          Navigator.of(context).pop();
        }
      } finally {
        if (mounted) {
          _isExiting = false;
        }
      }
    } else {
      await widget.onExit?.call();
      if (!context.mounted) return;
      Navigator.of(context).pop();
    }
  }

  /// Wide landscape: the board takes the full height on the left, and one
  /// side panel holds navigation, status and controls.
  Widget _wideBody(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1040),
        child: Row(
          children: [
            Expanded(child: widget.body),
            const SizedBox(width: 16),
            SizedBox(
              width: 300,
              child: Center(
                child: SingleChildScrollView(
                  clipBehavior: Clip.none,
                  child: SidePanelScope(
                    child: CandyPanel(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              CandyIconButton(
                                icon: Icons.arrow_back_rounded,
                                onTap: () => _handleBack(context),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: OutlinedText(widget.title, size: 26),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            runSpacing: 8,
                            children: _actionButtonList(
                              context,
                              title: widget.title,
                              rules: widget.rules,
                              onRecords: widget.onRecords,
                              onRestart: widget.onRestart == null
                                  ? null
                                  : () => _handleRestart(context),
                              actions: widget.actions,
                            ),
                          ),
                          if (widget.header != null) ...[
                            const SizedBox(height: 14),
                            widget.header!,
                          ],
                          if (widget.footer != null) ...[
                            const SizedBox(height: 14),
                            widget.footer!,
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (isWideLandscape(constraints.biggest)) return _wideBody(context);
            return Column(
              children: [
                _TopBar(
                  title: widget.title,
                  rules: widget.rules,
                  onRecords: widget.onRecords,
                  onRestart: widget.onRestart == null
                      ? null
                      : () => _handleRestart(context),
                  actions: widget.actions,
                  onBack: () => _handleBack(context),
                ),
                if (widget.header != null) ...[const SizedBox(height: 8), widget.header!],
                const SizedBox(height: 8),
                Expanded(child: widget.body),
                if (widget.footer != null) ...[const SizedBox(height: 8), widget.footer!],
              ],
            );
          },
        ),
      ),
    );
    if (widget.particles != null) {
      content = ParticleLayer(controller: widget.particles!, child: content);
    }
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBack(context);
      },
      child: Scaffold(
        backgroundColor: widget.scenery.gradient.last,
        body: SkyBackground(scenery: widget.scenery, hills: widget.hills, child: content),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.rules,
    required this.onRecords,
    required this.onRestart,
    required this.actions,
    required this.onBack,
  });

  final String title;
  final List<String>? rules;
  final VoidCallback? onRecords;
  final VoidCallback? onRestart;
  final List<Widget> actions;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final totalButtons = actions.length +
        (onRecords != null ? 1 : 0) +
        (rules != null ? 1 : 0) +
        (onRestart != null ? 1 : 0);
    final compact = totalButtons >= 4;
    final buttonSize = compact ? 44.0 : 50.0;
    final gap = compact ? 6.0 : 8.0;
    final buttons = _actionButtonList(
      context,
      title: title,
      rules: rules,
      onRecords: onRecords,
      onRestart: onRestart,
      actions: actions,
      buttonSize: buttonSize,
    );
    return Row(
      children: [
        CandyIconButton(
          icon: Icons.arrow_back_rounded,
          size: buttonSize,
          onTap: onBack,
        ),
        SizedBox(width: gap),
        Expanded(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: OutlinedText(title, size: compact ? 23 : 26),
            ),
          ),
        ),
        SizedBox(width: gap),
        for (var i = 0; i < buttons.length; i++) ...[
          if (i > 0) SizedBox(width: gap),
          buttons[i],
        ],
      ],
    );
  }
}

/// Action buttons shared by the top bar and the wide-layout side panel:
/// game-specific actions, records, rules and restart.
List<Widget> _actionButtonList(
  BuildContext context, {
  required String title,
  required List<String>? rules,
  required VoidCallback? onRecords,
  required VoidCallback? onRestart,
  required List<Widget> actions,
  double buttonSize = 50,
}) {
  return <Widget>[
    ...actions,
    if (onRecords != null)
      CandyIconButton(
        key: const ValueKey('game-records-button'),
        icon: Icons.emoji_events_rounded,
        candy: Candy.orange,
        size: buttonSize,
        onTap: onRecords,
      ),
    if (rules != null)
      CandyIconButton(
        icon: Icons.question_mark_rounded,
        candy: Candy.sun,
        size: buttonSize,
        onTap: () => showRulesSheet(context, title: title, rules: rules),
      ),
    if (onRestart != null)
      CandyIconButton(
        icon: Icons.refresh_rounded,
        candy: Candy.mint,
        size: buttonSize,
        onTap: onRestart,
      ),
  ];
}
