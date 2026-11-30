import 'package:flutter/material.dart';

import '../../core/feedback/fx.dart';
import '../../games/catalog.dart';
import '../../core/storage/app_store.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/candy_button.dart';
import '../../core/widgets/candy_panel.dart';
import '../../core/widgets/game_scaffold.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/sky_background.dart';
import '../records/record_json_dialog.dart';
import '../../l10n/l10n.dart';

class ParentCenterPage extends StatelessWidget {
  const ParentCenterPage({super.key});

  static const _limits = [0, 15, 20, 30, 45, 60];

  @override
  Widget build(BuildContext context) {
    final store = AppStore.instance;
    final l10n = AppLocalizations.of(context);
    return GameScaffold(
      title: l10n.parentsTitle,
      scenery: Scenery.mint,
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                _Section(
                  title: l10n.parentsSoundSection,
                  children: [
                    _VolumeControlRow(store: store),
                    const SizedBox(height: 6),
                    _ToggleRow(
                      icon: Icons.volume_up_rounded,
                      label: l10n.parentsSoundEffects,
                      value: store.soundOn,
                      onChanged: (v) {
                        if (v && store.volume <= 0) store.volume = 0.8;
                        store.soundOn = v;
                      },
                    ),
                    _ToggleRow(
                      icon: Icons.music_note_rounded,
                      label: l10n.parentsBackgroundMusic,
                      value: store.musicOn,
                      onChanged: (v) {
                        if (v && store.volume <= 0) store.volume = 0.8;
                        store.musicOn = v;
                      },
                    ),
                    _ToggleRow(
                      icon: Icons.vibration_rounded,
                      label: l10n.parentsHaptics,
                      value: store.hapticsOn,
                      onChanged: (v) => store.hapticsOn = v,
                    ),
                  ],
                ),
                _Section(
                  title: l10n.parentsEyeBreakTitle,
                  children: [
                    Text(
                      l10n.parentsEyeBreakDescription,
                      style: FunText.caption(),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final m in _limits)
                          _LimitChip(
                            label: m == 0
                                ? l10n.parentsEyeBreakOff
                                : l10n.parentsEyeBreakMinutes(m),
                            selected: store.playLimitMinutes == m,
                            onTap: () => store.playLimitMinutes = m,
                          ),
                      ],
                    ),
                  ],
                ),
                _Section(
                  title: l10n.parentsGameTimeTitle,
                  children: [_PlayTimeSummary(store: store)],
                ),
                _Section(
                  title: l10n.parentsPrivacyTitle,
                  children: [
                    for (final line in [
                      l10n.parentsPrivacyOffline,
                      l10n.parentsPrivacyNoData,
                      l10n.parentsPrivacyNoAds,
                      l10n.parentsPrivacyLocalRecords,
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_circle_rounded,
                                size: 18, color: Candy.mint.shade),
                            const SizedBox(width: 6),
                            Expanded(
                                child:
                                    Text(line, style: FunText.body(size: 14))),
                          ],
                        ),
                      ),
                  ],
                ),
                _Section(
                  title: l10n.parentsRecordsTitle,
                  children: [
                    Text(
                      l10n.parentsRecordsSummary(
                          store.totalStars, store.totalRoundCount()),
                      style: FunText.body(size: 14),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: CandyButton(
                            key: const ValueKey('parent-export-json'),
                            label: l10n.parentsExportJson,
                            icon: Icons.upload_file_rounded,
                            candy: Candy.sun,
                            height: 48,
                            fontSize: 15,
                            onTap: () => showRecordExportDialog(context),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: CandyButton(
                            key: const ValueKey('parent-import-json'),
                            label: l10n.parentsImportJson,
                            icon: Icons.download_rounded,
                            candy: Candy.ocean,
                            foreground: Colors.white,
                            height: 48,
                            fontSize: 15,
                            onTap: () => _importAllJson(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    CandyButton(
                      label: l10n.parentsClearAllRecords,
                      icon: Icons.delete_outline_rounded,
                      candy: Candy.cherry,
                      foreground: Colors.white,
                      fontSize: 17,
                      onTap: () => _confirmClear(context),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    l10n.parentsAppVersion,
                    textAlign: TextAlign.center,
                    style: FunText.caption(color: Palette.ink.withOpacity(0.6)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _importAllJson(BuildContext context) async {
    final result = await showRecordImportDialog(context);
    if (result == null || !context.mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Palette.ink,
        content: Text(
          l10n.recordsImportDone(result.importedGames, result.addedRounds),
          style: FunText.body(color: Colors.white, size: 14),
        ),
      ),
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Palette.cream,
        title: Text(l10n.parentsClearAllTitle, style: FunText.title()),
        content: Text(l10n.parentsClearAllMessage,
            style: FunText.body(size: 15)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel,
                style: FunText.body(color: Palette.inkSoft)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.parentsClearConfirm,
                style: FunText.body(color: Candy.cherry.shade)),
          ),
        ],
      ),
    );
    if (ok == true) await AppStore.instance.clearRecords();
  }
}

String formatPlayTime(AppLocalizations l10n, int seconds) {
  if (seconds < 60) {
    return seconds == 0
        ? l10n.parentsPlayTimeZero
        : l10n.parentsPlayTimeUnderMinute;
  }
  final minutes = seconds ~/ 60;
  if (minutes < 60) return l10n.parentsPlayTimeMinutes(minutes);
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return m == 0
      ? l10n.parentsPlayTimeHours(h)
      : l10n.parentsPlayTimeHoursMinutes(h, m);
}

class _PlayTimeSummary extends StatelessWidget {
  const _PlayTimeSummary({required this.store});

  final AppStore store;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rows = [
      for (final g in GameCatalog.all)
        (
          info: g,
          today: store.playSeconds(gameId: g.id),
          week: store.playSeconds(gameId: g.id, days: 7),
          total: store.totalPlaySeconds(g.id),
        ),
    ]..sort((a, b) => b.total.compareTo(a.total));
    final maxTotal = rows.first.total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            _Stat(label: l10n.parentsToday, seconds: store.playSeconds()),
            _Stat(
                label: l10n.parentsLast7Days,
                seconds: store.playSeconds(days: 7)),
            _Stat(
                label: l10n.parentsAllTime,
                seconds: store.totalPlaySeconds()),
          ],
        ),
        const SizedBox(height: 12),
        for (final r in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                          r.info.copy(AppLocalizations.of(context)).name,
                          style: FunText.body(size: 15)),
                    ),
                    Text(
                      l10n.parentsPlayTimeTodayTotal(
                        formatPlayTime(l10n, r.today),
                        formatPlayTime(l10n, r.total),
                      ),
                      style: FunText.caption(),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: maxTotal == 0 ? 0 : r.total / maxTotal,
                    minHeight: 8,
                    backgroundColor: Palette.ink.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation(r.info.candy.face),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 6),
        Text(l10n.parentsPlayTimeFootnote, style: FunText.caption()),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.seconds});

  final String label;
  final int seconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Expanded(
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(formatPlayTime(l10n, seconds),
                style: FunText.title(size: 18)),
          ),
          Text(label, style: FunText.caption()),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CandyPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: FunText.title(size: 19)),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _VolumeControlRow extends StatelessWidget {
  const _VolumeControlRow({required this.store});

  final AppStore store;

  static const _notches = 10;

  void _setLevel(int level) {
    final clamped = level.clamp(0, _notches);
    final next = clamped / _notches;
    if ((next - store.volume).abs() < 1e-6) return;
    store.volume = next;
    if (next > 0 && store.soundOn) Fx.tap();
  }

  void _scrub(Offset localPos, double width) {
    if (width <= 0) return;
    final ratio = (localPos.dx / width).clamp(0.0, 1.0);
    final level = (ratio * _notches).round().clamp(0, _notches);
    _setLevel(level);
  }

  @override
  Widget build(BuildContext context) {
    final level = (store.volume * _notches).round().clamp(0, _notches);
    final candy = level >= 8
        ? Candy.cherry
        : level >= 4
            ? Candy.sun
            : Candy.mint;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                level == 0 ? Icons.volume_off_rounded : Icons.tune_rounded,
                color: Palette.ink,
              ),
              const SizedBox(width: 10),
              Expanded(
                  child: Text(AppLocalizations.of(context).parentsVolumeLabel,
                      style: FunText.body())),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: level == 0
                      ? Candy.cherry.light.withOpacity(0.55)
                      : candy.light.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Palette.ink, width: 2),
                ),
                child: Text(
                  '${level * 10}%',
                  style: FunText.title(size: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _VolumeStepButton(
                key: const ValueKey('volume-minus'),
                icon: Icons.remove_rounded,
                enabled: level > 0,
                onTap: () => _setLevel(level - 1),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (d) =>
                        _scrub(d.localPosition, constraints.maxWidth),
                    onHorizontalDragUpdate: (d) =>
                        _scrub(d.localPosition, constraints.maxWidth),
                    child: SizedBox(
                      height: 36,
                      child: Row(
                        children: [
                          for (var i = 0; i < _notches; i++) ...[
                            if (i > 0) const SizedBox(width: 4),
                            Expanded(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 140),
                                height: 22,
                                decoration: BoxDecoration(
                                  color: i < level
                                      ? candy.face
                                      : const Color(0xFFE9E1D2),
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: i < level
                                        ? Palette.ink
                                        : const Color(0xFFCFC5B1),
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _VolumeStepButton(
                key: const ValueKey('volume-plus'),
                icon: Icons.add_rounded,
                enabled: level < _notches,
                onTap: () => _setLevel(level + 1),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _VolumeStepButton extends StatelessWidget {
  const _VolumeStepButton({
    super.key,
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      sound: false,
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1.0 : 0.45,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Palette.ink, width: 2.5),
            boxShadow: const [
              BoxShadow(color: Palette.ink, offset: Offset(0, 3)),
            ],
          ),
          child: Icon(icon, color: Palette.ink, size: 22),
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Palette.ink),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: FunText.body())),
          CandySwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/// Chunky on/off switch with a springy knob.
class CandySwitch extends StatelessWidget {
  const CandySwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Fx.tap();
        onChanged(!value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 62,
        height: 36,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: value ? Candy.mint.face : const Color(0xFFDCD6E8),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: Palette.ink, width: 2.5),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 360),
          curve: Curves.elasticOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Palette.ink, width: 2),
            ),
          ),
        ),
      ),
    );
  }
}

class _LimitChip extends StatelessWidget {
  const _LimitChip(
      {required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Candy.sun.face : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Palette.ink, width: selected ? 3 : 2),
        ),
        child: Text(label, style: FunText.body(size: 15)),
      ),
    );
  }
}
