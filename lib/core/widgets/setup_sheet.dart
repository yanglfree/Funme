import 'package:flutter/material.dart';

import '../art/mascot.dart';
import '../game/duel.dart';
import '../layout/side_panel_scope.dart';
import '../theme/palette.dart';
import 'candy_button.dart';
import 'candy_panel.dart';
import 'pressable.dart';
import '../../l10n/l10n.dart';

@immutable
class SetupChoice {
  const SetupChoice(this.value, this.label, {this.candy});

  final String value;
  final String label;
  final Candy? candy;
}

@immutable
class SetupGroup {
  const SetupGroup({
    required this.key,
    required this.title,
    required this.choices,
    this.visibleWhen,
  });

  final String key;
  final String title;
  final List<SetupChoice> choices;
  final bool Function(Map<String, String> values)? visibleWhen;
}

/// Standard groups for a two-sided match: mode, AI level and who starts.
List<SetupGroup> duelSetupGroups(
  AppLocalizations l10n, {
  String? humanFirstLabel,
  String? aiFirstLabel,
}) {
  bool vsAi(Map<String, String> v) => v['mode'] == PlayMode.vsAi.name;
  return [
    SetupGroup(
      key: 'mode',
      title: l10n.setupModeTitle,
      choices: [
        SetupChoice(PlayMode.vsAi.name, l10n.setupVsAi, candy: Candy.ocean),
        SetupChoice(PlayMode.duo.name, l10n.setupDuo, candy: Candy.berry),
      ],
    ),
    SetupGroup(
      key: 'level',
      title: l10n.setupLevelTitle,
      visibleWhen: vsAi,
      choices: [
        SetupChoice(AiLevel.easy.name, l10n.levelEasy, candy: Candy.mint),
        SetupChoice(AiLevel.normal.name, l10n.levelNormal, candy: Candy.sun),
        SetupChoice(AiLevel.hard.name, l10n.levelHard, candy: Candy.cherry),
      ],
    ),
    SetupGroup(
      key: 'first',
      title: l10n.setupFirstTitle,
      visibleWhen: vsAi,
      choices: [
        SetupChoice('human', humanFirstLabel ?? l10n.setupHumanFirst,
            candy: Candy.sun),
        SetupChoice('ai', aiFirstLabel ?? l10n.setupAiFirst,
            candy: Candy.grape),
      ],
    ),
  ];
}

Future<Map<String, String>?> showSetupSheet(
  BuildContext context, {
  required String title,
  required List<SetupGroup> groups,
  required Map<String, String> initial,
  String? startLabel,
}) {
  return showModalBottomSheet<Map<String, String>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Palette.ink.withOpacity(0.35),
    builder: (context) => _SetupSheet(
      title: title,
      groups: groups,
      initial: initial,
      startLabel: startLabel,
    ),
  );
}

class _SetupSheet extends StatefulWidget {
  const _SetupSheet({
    required this.title,
    required this.groups,
    required this.initial,
    required this.startLabel,
  });

  final String title;
  final List<SetupGroup> groups;
  final Map<String, String> initial;
  final String? startLabel;

  @override
  State<_SetupSheet> createState() => _SetupSheetState();
}

class _SetupSheetState extends State<_SetupSheet> {
  late final Map<String, String> _values = {
    for (final g in widget.groups)
      g.key: g.choices.any((c) => c.value == widget.initial[g.key])
          ? widget.initial[g.key]!
          : g.choices.first.value,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final visible = widget.groups
        .where((g) => g.visibleWhen?.call(_values) ?? true)
        .toList();
    final wide = isWideLandscape(MediaQuery.sizeOf(context));
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: wide ? 760 : 560,
            maxHeight: MediaQuery.sizeOf(context).height * 0.86,
          ),
          child: CandyPanel(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Mascot(mood: MascotMood.happy, size: 56),
                    const SizedBox(width: 8),
                    Expanded(child: Text(widget.title, style: FunText.title())),
                  ],
                ),
                Flexible(
                  child: SingleChildScrollView(
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: LayoutBuilder(
                        builder: (context, box) {
                          // Wide screens: two groups side by side so the
                          // start button stays visible without scrolling.
                          final colWidth =
                              wide ? (box.maxWidth - 24) / 2 : box.maxWidth;
                          return Wrap(
                            spacing: 24,
                            children: [
                              for (final group in visible)
                                SizedBox(
                                  width: colWidth,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      const SizedBox(height: 12),
                                      Text(group.title,
                                          style: FunText.body(
                                              color: Palette.inkSoft,
                                              size: 14)),
                                      const SizedBox(height: 6),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        children: [
                                          for (final choice in group.choices)
                                            _ChoiceChip(
                                              choice: choice,
                                              selected: _values[group.key] ==
                                                  choice.value,
                                              onTap: () => setState(() =>
                                                  _values[group.key] =
                                                      choice.value),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: wide ? 12 : 18),
                CandyButton(
                  label: widget.startLabel ?? l10n.commonStart,
                  icon: Icons.play_arrow_rounded,
                  candy: Candy.mint,
                  height: 60,
                  fontSize: 22,
                  onTap: () => Navigator.of(context)
                      .pop(Map<String, String>.of(_values)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  const _ChoiceChip(
      {required this.choice, required this.selected, required this.onTap});

  final SetupChoice choice;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final candy = choice.candy ?? Candy.sun;
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? candy.face : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: selected ? Palette.ink : candy.shade.withOpacity(0.5),
              width: selected ? 3 : 2),
          boxShadow: selected
              ? [BoxShadow(color: candy.shade, offset: const Offset(0, 4))]
              : const [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: selected ? 1 : 0,
              duration: const Duration(milliseconds: 240),
              curve: Curves.elasticOut,
              child: const Padding(
                padding: EdgeInsets.only(right: 4),
                child: Icon(Icons.check_circle_rounded,
                    color: Palette.ink, size: 18),
              ),
            ),
            Text(choice.label, style: FunText.body(size: 16)),
          ],
        ),
      ),
    );
  }
}
