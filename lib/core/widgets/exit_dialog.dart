import 'package:flutter/material.dart';

import '../art/mascot.dart';
import '../theme/palette.dart';
import '../../l10n/l10n.dart';
import 'candy_button.dart';
import 'candy_panel.dart';

/// Shows a candy-themed confirmation dialog when the player attempts to exit
/// an ongoing game, assuring them that game progress is preserved.
Future<bool> showExitGameDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      return _ConfirmGameDialog(
        title: l10n.exitGameTitle,
        message: l10n.exitGameMessage,
        confirmLabel: l10n.commonExit,
        confirmCandy: Candy.slate,
        confirmForeground: Palette.ink,
        cancelLabel: l10n.commonKeepPlaying,
      );
    },
  );
  return result ?? false;
}

/// Shows a candy-themed confirmation dialog when the player taps the restart
/// (refresh) button during an ongoing game, preventing accidental resets.
Future<bool> showRestartGameDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      return _ConfirmGameDialog(
        title: l10n.restartGameTitle,
        message: l10n.restartGameMessage,
        confirmLabel: l10n.commonRestart,
        confirmCandy: Candy.cherry,
        confirmForeground: Colors.white,
        cancelLabel: l10n.commonKeepPlaying,
      );
    },
  );
  return result ?? false;
}

class _ConfirmGameDialog extends StatelessWidget {
  const _ConfirmGameDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.confirmCandy,
    required this.confirmForeground,
    required this.cancelLabel,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final Candy confirmCandy;
  final Color confirmForeground;
  final String cancelLabel;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: CandyPanel(
          candy: Candy.cream,
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Mascot(mood: MascotMood.think, size: 68),
              const SizedBox(height: 12),
              Text(
                title,
                style: FunText.title(size: 24, color: Palette.ink),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: FunText.body(
                    size: 15, color: Palette.ink.withOpacity(0.75)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: CandyButton(
                      label: confirmLabel,
                      candy: confirmCandy,
                      foreground: confirmForeground,
                      fontSize: 18,
                      onTap: () => Navigator.of(context).pop(true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CandyButton(
                      label: cancelLabel,
                      candy: Candy.mint,
                      fontSize: 18,
                      onTap: () => Navigator.of(context).pop(false),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
