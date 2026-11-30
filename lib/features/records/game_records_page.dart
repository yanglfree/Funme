import 'package:flutter/material.dart';

import '../../app/fun_route.dart';
import '../../core/art/mascot.dart';
import '../../core/art/shapes.dart';
import '../../core/game/game_info.dart';
import '../../core/storage/app_store.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/candy_button.dart';
import '../../core/widgets/candy_panel.dart';
import '../../core/widgets/game_scaffold.dart';
import '../../core/widgets/outlined_text.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/sky_background.dart';
import 'record_json_dialog.dart';
import '../../l10n/l10n.dart';

/// Opens the dedicated records page for [info].
Future<void> openGameRecords(BuildContext context, GameInfo info) {
  return Navigator.of(context).push(
    FunRoute(builder: (_) => GameRecordsPage(info: info)),
  );
}

/// Dedicated per-game records screen featuring:
/// - Summary ribbon (plays, wins, best stars, best metric)
/// - Top 10 best records with a gold/silver/bronze podium for #1–#3,
///   dedicated #1–#3 detail cards, and a #4–#10 list
/// - Chronological per-round history
/// - Local JSON export / import (native file + clipboard)
class GameRecordsPage extends StatefulWidget {
  const GameRecordsPage({super.key, required this.info});

  final GameInfo info;

  @override
  State<GameRecordsPage> createState() => _GameRecordsPageState();
}

enum _RecordsTab { best, history }

class _GameRecordsPageState extends State<GameRecordsPage> {
  _RecordsTab _tab = _RecordsTab.best;

  static const _goldCandy =
      Candy(Color(0xFFFFD24C), Color(0xFFD99B16), Color(0xFFFFF1B8));
  static const _silverCandy =
      Candy(Color(0xFFDCE6F2), Color(0xFF9EB1C9), Color(0xFFFFFFFF));
  static const _bronzeCandy =
      Candy(Color(0xFFF0B07B), Color(0xFFC27942), Color(0xFFFFDFC2));

  Scenery get _scenery => switch (widget.info.category) {
        GameCategory.board => Scenery.sky,
        GameCategory.puzzle => Scenery.sunset,
        GameCategory.arcade => Scenery.mint,
      };

  Future<void> _openExport() async {
    await showRecordExportDialog(context, game: widget.info);
  }

  Future<void> _openImport() async {
    final result = await showRecordImportDialog(context, game: widget.info);
    if (result == null || !mounted) return;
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

  Future<void> _confirmClearGame() async {
    final l10n = AppLocalizations.of(context);
    final gameName = widget.info.copy(l10n).name;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Palette.cream,
        title:
            Text(l10n.recordsClearGameTitle(gameName), style: FunText.title()),
        content: Text(
          l10n.recordsClearGameMessage,
          style: FunText.body(size: 15),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel,
                style: FunText.body(color: Palette.inkSoft)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.recordsClearConfirm,
                style: FunText.body(color: Candy.cherry.shade)),
          ),
        ],
      ),
    );
    if (ok == true) {
      await AppStore.instance.clearGameRecords(widget.info.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStore.instance;
    final l10n = AppLocalizations.of(context);
    final policy = GameRecordPolicy.forGame(widget.info.id);
    return GameScaffold(
      title: l10n.recordsTitle(widget.info.copy(l10n).name),
      scenery: _scenery,
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final summary = store.record(widget.info.id);
          final best = store.bestRecords(widget.info.id);
          final history = store.roundHistory(widget.info.id);
          final bestRankById = <String, int>{
            for (var i = 0; i < best.length; i++) best[i].id: i + 1,
          };

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: ListView(
                padding: const EdgeInsets.only(bottom: 28),
                children: [
                  _SummaryRibbon(
                    info: widget.info,
                    summary: summary,
                    best: best,
                    policy: policy,
                  ),
                  const SizedBox(height: 12),
                  _JsonActionRow(
                    onExport: _openExport,
                    onImport: _openImport,
                    onClear: (history.isNotEmpty ||
                            best.isNotEmpty ||
                            summary.plays > 0)
                        ? _confirmClearGame
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _TabSwitcher(
                    tab: _tab,
                    bestCount: best.length,
                    historyCount: history.length,
                    onChanged: (next) => setState(() => _tab = next),
                  ),
                  const SizedBox(height: 14),
                  if (_tab == _RecordsTab.best)
                    _BestLeaderboardView(
                      info: widget.info,
                      best: best,
                      policy: policy,
                      goldCandy: _goldCandy,
                      silverCandy: _silverCandy,
                      bronzeCandy: _bronzeCandy,
                    )
                  else
                    _RoundHistoryView(
                      history: history,
                      policy: policy,
                      bestRankById: bestRankById,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SummaryRibbon extends StatelessWidget {
  const _SummaryRibbon({
    required this.info,
    required this.summary,
    required this.best,
    required this.policy,
  });

  final GameInfo info;
  final GameRecord summary;
  final List<RoundRecord> best;
  final GameRecordPolicy policy;

  String _bestDisplay(AppLocalizations l10n) {
    if (best.isNotEmpty) return policy.formatPrimary(l10n, best.first);
    if (summary.bestScore != null) {
      if (policy.kind == RecordMetricKind.sudokuTime) {
        return formatClockDuration(summary.bestScore!);
      }
      return '${summary.bestScore} ${policy.unitLabel(l10n)}';
    }
    return '—';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final winLabel = policy.kind == RecordMetricKind.higherScore
        ? l10n.recordsSummaryReached
        : l10n.recordsSummaryWins;
    return CandyPanel(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          _SummaryCell(
              label: l10n.recordsSummaryPlays, value: '${summary.plays}'),
          _SummaryDivider(),
          _SummaryCell(label: winLabel, value: '${summary.wins}'),
          _SummaryDivider(),
          _SummaryCell(
              label: l10n.recordsSummaryBestStars,
              value: '${summary.stars} ★'),
          _SummaryDivider(),
          _SummaryCell(
              label: l10n.recordsSummaryBest,
              value: _bestDisplay(l10n),
              highlight: true),
        ],
      ),
    );
  }
}

class _SummaryCell extends StatelessWidget {
  const _SummaryCell({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: FunText.title(
                size: 18,
                color: highlight ? Candy.orange.shade : Palette.ink,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: FunText.caption(size: 12)),
        ],
      ),
    );
  }
}

class _SummaryDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.5,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: Palette.ink.withOpacity(0.12),
    );
  }
}

class _JsonActionRow extends StatelessWidget {
  const _JsonActionRow({
    required this.onExport,
    required this.onImport,
    this.onClear,
  });

  final VoidCallback onExport;
  final VoidCallback onImport;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: CandyButton(
            key: const ValueKey('records-export-json'),
            label: l10n.parentsExportJson,
            icon: Icons.upload_file_rounded,
            candy: Candy.sun,
            height: 44,
            lip: 4,
            fontSize: 14,
            horizontalPadding: 10,
            onTap: onExport,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: CandyButton(
            key: const ValueKey('records-import-json'),
            label: l10n.parentsImportJson,
            icon: Icons.download_rounded,
            candy: Candy.ocean,
            foreground: Colors.white,
            height: 44,
            lip: 4,
            fontSize: 14,
            horizontalPadding: 10,
            onTap: onImport,
          ),
        ),
        if (onClear != null) ...[
          const SizedBox(width: 8),
          CandyIconButton(
            key: const ValueKey('records-clear-game'),
            icon: Icons.delete_outline_rounded,
            candy: Candy.cream,
            size: 44,
            iconColor: Candy.cherry.shade,
            onTap: onClear,
          ),
        ],
      ],
    );
  }
}

class _TabSwitcher extends StatelessWidget {
  const _TabSwitcher({
    required this.tab,
    required this.bestCount,
    required this.historyCount,
    required this.onChanged,
  });

  final _RecordsTab tab;
  final int bestCount;
  final int historyCount;
  final ValueChanged<_RecordsTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: _TabPill(
            key: const ValueKey('records-tab-best'),
            label: l10n.recordsTabBest(bestCount),
            icon: Icons.emoji_events_rounded,
            selected: tab == _RecordsTab.best,
            candy: Candy.sun,
            onTap: () => onChanged(_RecordsTab.best),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _TabPill(
            key: const ValueKey('records-tab-history'),
            label: l10n.recordsTabHistory(historyCount),
            icon: Icons.history_rounded,
            selected: tab == _RecordsTab.history,
            candy: Candy.mint,
            onTap: () => onChanged(_RecordsTab.history),
          ),
        ),
      ],
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.candy,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Candy candy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? candy.face : Colors.white.withOpacity(0.88),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Palette.ink, width: selected ? 3 : 2),
          boxShadow: selected
              ? [BoxShadow(color: candy.shade, offset: const Offset(0, 4))]
              : const [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: Palette.ink),
            const SizedBox(width: 6),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(label, style: FunText.title(size: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BestLeaderboardView extends StatelessWidget {
  const _BestLeaderboardView({
    required this.info,
    required this.best,
    required this.policy,
    required this.goldCandy,
    required this.silverCandy,
    required this.bronzeCandy,
  });

  final GameInfo info;
  final List<RoundRecord> best;
  final GameRecordPolicy policy;
  final Candy goldCandy;
  final Candy silverCandy;
  final Candy bronzeCandy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (best.isEmpty) {
      final gameName = info.copy(l10n).name;
      return _EmptyRecordsCard(
        title: l10n.recordsEmptyBestTitle,
        subtitle: policy.kind == RecordMetricKind.higherScore
            ? l10n.recordsEmptyBestSubtitleScore(gameName)
            : l10n.recordsEmptyBestSubtitleWin(gameName),
      );
    }

    final first = best[0];
    final second = best.length > 1 ? best[1] : null;
    final third = best.length > 2 ? best[2] : null;
    final topThree = best.take(3).toList();
    final rest = best.length > 3 ? best.sublist(3) : const <RoundRecord>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Gold / Silver / Bronze Podium Stage
        CandyPanel(
          key: const ValueKey('records-podium'),
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.emoji_events_rounded,
                      color: goldCandy.shade, size: 22),
                  const SizedBox(width: 6),
                  Text(l10n.recordsPodiumTitle, style: FunText.title(size: 19)),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: _PodiumColumn(
                      rank: 2,
                      title: l10n.commonRunnerUp,
                      record: second,
                      policy: policy,
                      candy: silverCandy,
                      pillarHeight: 74,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _PodiumColumn(
                      rank: 1,
                      title: l10n.commonChampion,
                      record: first,
                      policy: policy,
                      candy: goldCandy,
                      pillarHeight: 102,
                      isChampion: true,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _PodiumColumn(
                      rank: 3,
                      title: l10n.commonThirdPlace,
                      record: third,
                      policy: policy,
                      candy: bronzeCandy,
                      pillarHeight: 58,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // 2. Top 3 Dedicated Breakdown Section
        CandyPanel(
          key: const ValueKey('records-top3-list'),
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.recordsTop3Title, style: FunText.title(size: 17)),
              const SizedBox(height: 10),
              for (var i = 0; i < topThree.length; i++) ...[
                if (i > 0) const SizedBox(height: 8),
                _BestRankTile(
                  rank: i + 1,
                  record: topThree[i],
                  policy: policy,
                  medalCandy: switch (i) {
                    0 => goldCandy,
                    1 => silverCandy,
                    _ => bronzeCandy,
                  },
                  medalLabel: switch (i) {
                    0 => l10n.commonChampion,
                    1 => l10n.commonRunnerUp,
                    _ => l10n.commonThirdPlace,
                  },
                ),
              ],
            ],
          ),
        ),
        if (rest.isNotEmpty) ...[
          const SizedBox(height: 14),
          // 3. Ranks #4 - #10 Section
          CandyPanel(
            key: const ValueKey('records-top4to10-list'),
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.recordsRanksFromFourth(best.length),
                    style: FunText.title(size: 17)),
                const SizedBox(height: 10),
                for (var i = 0; i < rest.length; i++) ...[
                  if (i > 0) const SizedBox(height: 8),
                  _BestRankTile(
                    rank: i + 4,
                    record: rest[i],
                    policy: policy,
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  const _PodiumColumn({
    required this.rank,
    required this.title,
    required this.record,
    required this.policy,
    required this.candy,
    required this.pillarHeight,
    this.isChampion = false,
  });

  final int rank;
  final String title;
  final RoundRecord? record;
  final GameRecordPolicy policy;
  final Candy candy;
  final double pillarHeight;
  final bool isChampion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rec = record;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Crown / Medal Crest
        Container(
          width: isChampion ? 46 : 38,
          height: isChampion ? 46 : 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: rec != null
                  ? [candy.light, candy.face]
                  : [
                      Colors.white.withOpacity(0.8),
                      const Color(0xFFE7DFD0),
                    ],
            ),
            border: Border.all(
              color: rec != null ? Palette.ink : Palette.ink.withOpacity(0.3),
              width: isChampion ? 3 : 2.5,
            ),
            boxShadow: rec != null
                ? [BoxShadow(color: candy.shade, offset: const Offset(0, 3))]
                : const [],
          ),
          child: Icon(
            isChampion
                ? Icons.workspace_premium_rounded
                : Icons.military_tech_rounded,
            color: rec != null ? Palette.ink : Palette.ink.withOpacity(0.35),
            size: isChampion ? 26 : 21,
          ),
        ),
        const SizedBox(height: 6),
        if (rec != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Palette.ink, width: 2),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                policy.formatPrimary(l10n, rec),
                style: FunText.title(size: isChampion ? 16 : 14),
              ),
            ),
          ),
          const SizedBox(height: 4),
          if (rec.stars > 0)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < rec.stars; i++)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 1),
                    child: StarIcon(size: 13, filled: true),
                  ),
              ],
            )
          else if (rec.mode != null)
            Text(
              rec.mode!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FunText.caption(size: 11),
            ),
        ] else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              l10n.recordsPodiumVacant,
              style: FunText.caption(
                size: 12,
                color: Palette.ink.withOpacity(0.45),
              ),
            ),
          ),
        const SizedBox(height: 6),
        // 3D Candy Podium Pillar
        Container(
          height: pillarHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(18),
              bottom: Radius.circular(10),
            ),
            border: Border.all(
              color: rec != null ? Palette.ink : Palette.ink.withOpacity(0.3),
              width: 2.5,
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: rec != null
                  ? [candy.light, candy.face]
                  : [
                      const Color(0xFFF5EFE4),
                      const Color(0xFFE7DEC9),
                    ],
            ),
            boxShadow: [
              BoxShadow(
                color:
                    rec != null ? candy.shade : Palette.ink.withOpacity(0.15),
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedText(
                '$rank',
                size: isChampion ? 28 : 22,
                strokeWidth: 4,
                color:
                    rec != null ? Colors.white : Colors.white.withOpacity(0.8),
              ),
              Text(
                title,
                style: FunText.caption(
                  size: 12,
                  color:
                      rec != null ? Palette.ink : Palette.ink.withOpacity(0.45),
                ),
              ),
              if (rec != null)
                Text(
                  _formatShortDate(rec.playedAt),
                  style: FunText.caption(
                    size: 10,
                    color: Palette.ink.withOpacity(0.65),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BestRankTile extends StatelessWidget {
  const _BestRankTile({
    required this.rank,
    required this.record,
    required this.policy,
    this.medalCandy,
    this.medalLabel,
  });

  final int rank;
  final RoundRecord record;
  final GameRecordPolicy policy;
  final Candy? medalCandy;
  final String? medalLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isTop3 = medalCandy != null;
    final bgColor = isTop3 ? medalCandy!.light.withOpacity(0.45) : Colors.white;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isTop3 ? Palette.ink : Palette.ink.withOpacity(0.28),
          width: isTop3 ? 2.2 : 1.8,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: isTop3 ? 46 : 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isTop3
                  ? medalCandy!.face
                  : Candy.cream.shade.withOpacity(0.65),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Palette.ink, width: 2),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  medalLabel ?? '#$rank',
                  style: FunText.title(size: isTop3 ? 13 : 14),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      policy.formatPrimary(l10n, record),
                      style: FunText.title(size: 17),
                    ),
                    if (record.mode != null)
                      CandyChip(
                        label: record.mode!,
                        candy: Candy.cream,
                        fontSize: 11,
                      ),
                    if (record.stars > 0)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var i = 0; i < record.stars; i++)
                            const Padding(
                              padding: EdgeInsets.only(right: 1),
                              child: StarIcon(size: 14, filled: true),
                            ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  _buildMetaLine(l10n, record),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: FunText.caption(size: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundHistoryView extends StatelessWidget {
  const _RoundHistoryView({
    required this.history,
    required this.policy,
    required this.bestRankById,
  });

  final List<RoundRecord> history;
  final GameRecordPolicy policy;
  final Map<String, int> bestRankById;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (history.isEmpty) {
      return _EmptyRecordsCard(
        title: l10n.recordsEmptyHistoryTitle,
        subtitle: l10n.recordsEmptyHistorySubtitle,
      );
    }

    return CandyPanel(
      key: const ValueKey('records-history-list'),
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(l10n.recordsHistoryTitle, style: FunText.title(size: 17)),
              const Spacer(),
              Text(l10n.recordsHistoryCount(history.length),
                  style: FunText.caption(size: 12)),
            ],
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < history.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _HistoryTile(
              record: history[i],
              policy: policy,
              bestRank: bestRankById[history[i].id],
            ),
          ],
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({
    required this.record,
    required this.policy,
    this.bestRank,
  });

  final RoundRecord record;
  final GameRecordPolicy policy;
  final int? bestRank;

  Candy get _outcomeCandy => switch (record.outcome) {
        RoundOutcome.win => Candy.mint,
        RoundOutcome.draw => Candy.sun,
        RoundOutcome.lose => Candy.slate,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Palette.ink.withOpacity(0.28), width: 1.8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _outcomeCandy.face,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Palette.ink, width: 2),
            ),
            child: Text(
              policy.outcomeLabel(l10n, record),
              style: FunText.title(
                size: 13,
                color: record.outcome == RoundOutcome.lose
                    ? Colors.white
                    : Palette.ink,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      policy.formatPrimary(l10n, record),
                      style: FunText.title(size: 16),
                    ),
                    if (bestRank != null && bestRank! <= 3)
                      CandyChip(
                        label: switch (bestRank!) {
                          1 => l10n.commonChampion,
                          2 => l10n.commonRunnerUp,
                          _ => l10n.commonThirdPlace,
                        },
                        candy: Candy.sun,
                        fontSize: 11,
                      )
                    else if (bestRank != null)
                      CandyChip(
                        label: l10n.recordsTopRank(bestRank!),
                        candy: Candy.berry,
                        fontSize: 11,
                      ),
                    if (record.mode != null)
                      CandyChip(
                        label: record.mode!,
                        candy: Candy.cream,
                        fontSize: 11,
                      ),
                    if (record.stars > 0)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var i = 0; i < record.stars; i++)
                            const Padding(
                              padding: EdgeInsets.only(right: 1),
                              child: StarIcon(size: 13, filled: true),
                            ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  _buildMetaLine(l10n, record),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: FunText.caption(size: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyRecordsCard extends StatelessWidget {
  const _EmptyRecordsCard({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return CandyPanel(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Mascot(mood: MascotMood.happy, size: 84),
          const SizedBox(height: 10),
          Text(title, style: FunText.title(size: 19)),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: FunText.body(color: Palette.inkSoft, size: 14),
          ),
        ],
      ),
    );
  }
}

String _buildMetaLine(AppLocalizations l10n, RoundRecord record) {
  final parts = <String>[];
  if (record.summary != null && record.summary!.isNotEmpty) {
    parts.add(record.summary!);
  }
  if (record.durationSeconds != null && record.durationSeconds! > 0) {
    final formatted = formatClockDuration(record.durationSeconds!);
    if (record.summary == null || !record.summary!.contains(formatted)) {
      parts.add(l10n.recordsMetaTime(formatted));
    }
  }
  parts.add(_formatDateTime(record.playedAt));
  return parts.join(' · ');
}

String _formatShortDate(DateTime t) =>
    '${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';

String _formatDateTime(DateTime t) =>
    '${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')} '
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
