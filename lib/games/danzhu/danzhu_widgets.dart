import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/palette.dart';
import '../../l10n/l10n.dart';
import 'danzhu_rules.dart';
import 'danzhu_theme.dart';
import 'danzhu_view_model.dart';

/// Candy-styled toy cabinet shell with chunky ink outline and bottom lip.
class MachineCabinetShell extends StatelessWidget {
  const MachineCabinetShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: DanzhuCandyTokens.machineMaxWidth,
          ),
          child: Container(
            key: const ValueKey<String>('machine-cabinet-shell'),
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  DanzhuCandyTokens.cabinetTop,
                  DanzhuCandyTokens.cabinetMid,
                  DanzhuCandyTokens.cabinetBottom,
                ],
              ),
              borderRadius:
                  BorderRadius.circular(DanzhuCandyTokens.cabinetRadius),
              border: Border.all(color: Palette.ink, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: DanzhuCandyTokens.cabinetLip,
                  offset: Offset(0, 6),
                ),
                BoxShadow(
                  color: Palette.ink,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: child,
          ),
        ),
      );
}

/// Slim top header inside the cabinet holding the reward-card badge (which
/// also serves as the flight target), chasing candy bulbs, and remaining beads.
class DanzhuCabinetHeader extends StatelessWidget {
  const DanzhuCabinetHeader({
    super.key,
    required this.cumulativeCards,
    required this.remainingBeads,
    required this.canFundRound,
    required this.lampFlowIndex,
    required this.cardCountKey,
    required this.remainingBeadsKey,
    this.compact = false,
  });

  final int cumulativeCards;
  final int remainingBeads;
  final bool canFundRound;
  final int lampFlowIndex;
  final Key cardCountKey;
  final Key remainingBeadsKey;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bulbCount = compact ? 7 : 9;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 5 : 6,
      ),
      decoration: BoxDecoration(
        color: Palette.cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Palette.ink, width: 2.5),
      ),
      child: Row(
        children: [
          KeyedSubtree(
            key: cardCountKey,
            child: _CounterPill(
              icon: Icons.star_rounded,
              label: l10n.gameDanzhuCardsPill(cumulativeCards),
              candy: Candy.sun,
              compact: compact,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (var i = 0; i < bulbCount; i++)
                    _HeaderBulb(
                      active: i == lampFlowIndex % bulbCount ||
                          i == (lampFlowIndex + 3) % bulbCount,
                      color: i.isEven ? Candy.sun.face : Candy.mint.face,
                      compact: compact,
                    ),
                ],
              ),
            ),
          ),
          _AnimatedBeadPill(
            key: remainingBeadsKey,
            value: remainingBeads,
            candy: canFundRound ? Candy.mint : Candy.cherry,
            compact: compact,
          ),
        ],
      ),
    );
  }
}

class _HeaderBulb extends StatelessWidget {
  const _HeaderBulb({
    required this.active,
    required this.color,
    required this.compact,
  });

  final bool active;
  final Color color;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 7.0 : 8.5;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 110),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? color : Palette.ink.withOpacity(0.18),
        border: Border.all(
          color: Palette.ink.withOpacity(active ? 0.85 : 0.3),
          width: 1.2,
        ),
        boxShadow: active
            ? [BoxShadow(color: color.withOpacity(0.7), blurRadius: 6)]
            : null,
      ),
    );
  }
}

class _CounterPill extends StatelessWidget {
  const _CounterPill({
    required this.icon,
    required this.label,
    required this.candy,
    required this.compact,
  });

  final IconData icon;
  final String label;
  final Candy candy;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 7 : 9,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: candy.face,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Palette.ink, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Palette.ink, size: compact ? 13 : 15),
          const SizedBox(width: 3),
          Text(
            label,
            style: FunText.caption(
              color: Palette.ink,
              size: compact ? 11 : 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedBeadPill extends StatelessWidget {
  const _AnimatedBeadPill({
    super.key,
    required this.value,
    required this.candy,
    required this.compact,
  });

  final int value;
  final Candy candy;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final digits = '$value'.split('');
    final textStyle = FunText.caption(
      color: Palette.ink,
      size: compact ? 11 : 12,
    );
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 7 : 9,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: candy.face,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Palette.ink, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, color: Palette.ink, size: compact ? 8 : 9),
          const SizedBox(width: 4),
          Text('${l10n.gameDanzhuLabelRemaining} ', style: textStyle),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var index = 0; index < digits.length; index++)
                    _RollingDigit(
                      key: ValueKey(index),
                      value: digits[index],
                      style: textStyle,
                    ),
                ],
              ),
              if (digits.length > 1)
                Positioned(
                  left: 0,
                  top: 0,
                  child: Opacity(
                    opacity: 0,
                    child: Text('$value', style: textStyle),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RollingDigit extends StatelessWidget {
  const _RollingDigit({
    super.key,
    required this.value,
    required this.style,
  });

  final String value;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: SizedBox(
        width: 8,
        height: 15,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) => SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
          child: Text(
            value,
            key: ValueKey(value),
            textAlign: TextAlign.center,
            style: style,
          ),
        ),
      ),
    );
  }
}

/// Kid-friendly status ticker bar.
class MachineTicker extends StatelessWidget {
  const MachineTicker({
    super.key,
    required this.snapshot,
    this.message,
  });

  final MachinePresentationSnapshot snapshot;
  final String? message;

  String get text => message ?? snapshot.labels.phaseLabel;

  @override
  Widget build(BuildContext context) => Semantics(
        container: true,
        liveRegion: true,
        label: text,
        child: Container(
          key: const ValueKey<String>('machine-ticker'),
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: DanzhuCandyTokens.tickerBg,
            border: Border.all(color: Palette.ink, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: FunText.caption(
              color: Candy.sun.face,
              size: 12.5,
            ),
          ),
        ),
      );
}

/// Candy-styled multiplier indicator rail.
class MultiplierRail extends StatelessWidget {
  const MultiplierRail({
    super.key,
    this.selectedMultiplier,
    this.litGateIndices = const <int>{},
    this.enabled = true,
    this.isSpinning = false,
    this.onGateTap,
  });

  final int? selectedMultiplier;
  final Set<int> litGateIndices;
  final bool enabled;
  final bool isSpinning;
  final ValueChanged<int>? onGateTap;

  static Key gateKey(int index) => ValueKey<String>('multiplier-gate-$index');

  @override
  Widget build(BuildContext context) {
    final selected = selectedMultiplier;
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 330;
        final phone = constraints.maxWidth < 460;
        final titleSize = phone ? 11.0 : 12.5;
        const odds = <int>[2, 4, 6, 8, 10];
        final litMultipliers = <int>{
          for (final index in litGateIndices)
            if (index >= 0 && index < resultGateMultipliers.length)
              resultGateMultipliers[index],
        };
        final rail = Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final multiplier in odds)
              MultiplierGate(
                key: gateKey(multiplier),
                index: multiplier,
                multiplier: multiplier,
                isLit: litMultipliers.contains(multiplier),
                isSelected: selected == multiplier,
                enabled: enabled,
                titleSize: titleSize,
                onTap: onGateTap,
              ),
          ],
        );
        final legacy = <Widget>[
          for (final index in const <int>[0, 1, 3, 5, 6, 7])
            Positioned(
              left: -1000,
              top: 0,
              child: Opacity(
                opacity: 0,
                child: MultiplierGate(
                  key: gateKey(index),
                  index: index,
                  multiplier: resultGateMultipliers[index],
                  isLit: litGateIndices.contains(index),
                  isSelected: selected == resultGateMultipliers[index],
                  enabled: enabled,
                  titleSize: titleSize,
                  onTap: onGateTap,
                ),
              ),
            ),
        ];
        final display = _MultiplierDisplay(
          value: selected,
          spinning: isSpinning,
          width: compact || phone ? 78 : 96,
          height: compact || phone ? 48 : 56,
        );
        final content = compact
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [display, const SizedBox(height: 6), rail],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  display,
                  const SizedBox(width: 10),
                  Expanded(child: rail),
                ],
              );
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 8 : 8,
            vertical: compact ? 6 : 7,
          ),
          decoration: BoxDecoration(
            color: Palette.cream,
            border: Border.all(color: Palette.ink, width: 2.5),
            borderRadius: BorderRadius.circular(DanzhuCandyTokens.panelRadius),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [content, ...legacy],
          ),
        );
      },
    );
  }
}

class _MultiplierDisplay extends StatelessWidget {
  const _MultiplierDisplay({
    this.value,
    required this.spinning,
    required this.width,
    required this.height,
  });

  final int? value;
  final bool spinning;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final activeColor = value == null
        ? Candy.cream.face.withOpacity(0.35)
        : DanzhuCandyTokens.multiplierColor(value!);
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Palette.ink,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Palette.ink, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            key: const ValueKey<String>('multiplier-display'),
            spinning
                ? '…'
                : value == null
                    ? '--'
                    : '$value',
            semanticsLabel: value == null
                ? l10n.gameDanzhuMultiplierUndecided
                : l10n.gameDanzhuMultiplierValue(value!),
            style: FunText.display(
              color: activeColor,
              size: value != null && value! >= 10
                  ? (width < 88 ? 24 : 28)
                  : (width < 88 ? 28 : 32),
            ).copyWith(height: 1),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 1, bottom: 2),
            child: Text(
              '×',
              style: FunText.title(
                color: value == null
                    ? Candy.cream.face.withOpacity(0.35)
                    : Candy.sun.face,
                size: width < 88 ? 13 : 15,
              ).copyWith(height: 1),
            ),
          ),
        ],
      ),
    );
  }
}

class MultiplierGate extends StatelessWidget {
  const MultiplierGate({
    super.key,
    required this.index,
    required this.multiplier,
    required this.isLit,
    required this.isSelected,
    required this.enabled,
    required this.titleSize,
    this.onTap,
  });

  final int index;
  final int multiplier;
  final bool isLit;
  final bool isSelected;
  final bool enabled;
  final double titleSize;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final active = isLit || isSelected;
    final color = DanzhuCandyTokens.multiplierColor(multiplier);
    final label = isLit
        ? l10n.gameDanzhuGateLit(multiplier)
        : isSelected
            ? l10n.gameDanzhuGateSelected(multiplier)
            : l10n.gameDanzhuGateLabel(multiplier);
    return Semantics(
      button: onTap != null,
      enabled: enabled,
      label: label,
      child: SizedBox(
        width: 42,
        height: 46,
        child: InkWell(
          onTap: enabled && onTap != null ? () => onTap!(index) : null,
          splashFactory: InkRipple.splashFactory,
          borderRadius: BorderRadius.circular(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: const Alignment(-0.35, -0.4),
                    colors: [
                      Colors.white.withOpacity(active ? 0.75 : 0.25),
                      active ? color : color.withOpacity(0.28),
                    ],
                    stops: const [0.05, 0.58],
                  ),
                  border: Border.all(color: Palette.ink, width: 2),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: color.withOpacity(0.7),
                            blurRadius: isSelected ? 12 : 7,
                          ),
                        ]
                      : null,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.gameDanzhuMultiplierValue(multiplier),
                style: FunText.caption(
                  color: Palette.ink,
                  size: titleSize,
                ).copyWith(height: 1.1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Candy coin feeder: dark-ink stake display + +1/+5/+10/退珠 candy chips.
class MachineBeadFeeder extends StatelessWidget {
  const MachineBeadFeeder({
    super.key,
    required this.stake,
    required this.remaining,
    required this.enabled,
    required this.onInsert,
    this.canRefund = false,
    this.onRefund,
    this.compact = false,
  });

  final int stake;
  final int remaining;
  final bool enabled;
  final ValueChanged<int> onInsert;
  final bool canRefund;
  final VoidCallback? onRefund;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canInsert = enabled && remaining > 0;
    return Row(
      children: [
        Container(
          width: compact ? 62 : 78,
          height: compact ? 38 : 42,
          decoration: BoxDecoration(
            color: Palette.ink,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Palette.ink, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '$stake',
                style: FunText.title(
                  color: Candy.mint.face,
                  size: compact ? 20 : 24,
                ).copyWith(height: 1),
              ),
              const SizedBox(width: 2),
              Text(
                l10n.gameDanzhuBeadUnit,
                style: FunText.caption(
                  color: Candy.mint.light,
                  size: compact ? 10 : 11,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: compact ? 5 : 7),
        Expanded(
          child: Row(
            children: [
              _chip(
                '+1',
                const ValueKey('danzhu-insert-1'),
                Candy.sun,
                canInsert,
                () => onInsert(1),
              ),
              const SizedBox(width: 4),
              _chip(
                '+5',
                const ValueKey('danzhu-insert-5'),
                Candy.orange,
                canInsert,
                () => onInsert(5),
              ),
              const SizedBox(width: 4),
              _chip(
                '+10',
                const ValueKey('danzhu-insert-10'),
                Candy.berry,
                canInsert,
                () => onInsert(10),
              ),
              const SizedBox(width: 4),
              _chip(
                l10n.gameDanzhuButtonRefund,
                const ValueKey('danzhu-refund'),
                Candy.cream,
                canRefund && onRefund != null,
                () => onRefund?.call(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _chip(
    String label,
    Key key,
    Candy candy,
    bool chipEnabled,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: SizedBox(
        height: compact ? 36 : 40,
        child: ElevatedButton(
          key: key,
          onPressed: chipEnabled ? onTap : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: candy.face,
            foregroundColor: Palette.ink,
            disabledBackgroundColor: candy.face.withOpacity(0.35),
            disabledForegroundColor: Palette.ink.withOpacity(0.45),
            minimumSize: Size.zero,
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(
                color: chipEnabled
                    ? Palette.ink
                    : Palette.ink.withOpacity(0.35),
                width: 2,
              ),
            ),
            elevation: chipEnabled ? 2 : 0,
            shadowColor: candy.shade,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: FunText.caption(
              color: chipEnabled
                  ? Palette.ink
                  : Palette.ink.withOpacity(0.45),
              size: compact ? 11 : 12.5,
            ),
          ),
        ),
      ),
    );
  }
}

/// Candy-styled spring plunger control. Gesture contract and thresholds match
/// the verified Danzhu plunger behavior.
class MachinePlungerControl extends StatefulWidget {
  const MachinePlungerControl({
    super.key,
    required this.onLaunch,
    this.onStrengthChanged,
    this.onWeakPull,
    this.enabled = true,
    this.reducedMotion = false,
    this.defaultTapStrength = 0.72,
    this.launchThreshold = 0.08,
    this.maxPullDistance = 94,
    this.compact = false,
  });

  static const controlKey = ValueKey<String>('danzhu-plunger-control');
  static const gestureKey = ValueKey<String>('danzhu-plunger-gesture');

  final ValueChanged<double> onLaunch;
  final ValueChanged<double>? onStrengthChanged;
  final VoidCallback? onWeakPull;
  final bool enabled;
  final bool reducedMotion;
  final double defaultTapStrength;
  final double launchThreshold;
  final double maxPullDistance;
  final bool compact;

  @override
  State<MachinePlungerControl> createState() => MachinePlungerControlState();
}

class MachinePlungerControlState extends State<MachinePlungerControl> {
  double _strength = 0;
  double _pullDistance = 0;
  double? _pointerDownY;
  bool _dragging = false;

  double get strength => _strength;

  @visibleForTesting
  void debugSetStrength(double value) => setState(() {
        _strength = value.isFinite ? value.clamp(0, 1).toDouble() : 0;
      });

  @visibleForTesting
  void debugCancelDrag() {
    _dragging = true;
    _dragCancel();
  }

  void _setStrength(double value) {
    final next = value.isFinite ? value.clamp(0, 1).toDouble() : 0.0;
    if ((next - _strength).abs() < 0.001) return;
    setState(() => _strength = next);
    widget.onStrengthChanged?.call(next);
  }

  void _reset() {
    _pullDistance = 0;
    _pointerDownY = null;
    _dragging = false;
    if (_strength != 0) setState(() => _strength = 0);
  }

  void _tap() {
    if (!widget.enabled) return;
    _pointerDownY = null;
    final value = widget.defaultTapStrength.isFinite
        ? widget.defaultTapStrength.clamp(0, 1).toDouble()
        : 0.72;
    widget.onLaunch(value);
  }

  void _dragStart(DragStartDetails details) {
    if (!widget.enabled) return;
    _dragging = true;
    _pullDistance = 0;
    _pointerDownY ??= details.globalPosition.dy;
  }

  void _dragUpdate(DragUpdateDetails details) {
    if (!_dragging || !widget.enabled) return;
    final distance = _pointerDownY == null
        ? _pullDistance + details.delta.dy
        : details.globalPosition.dy - _pointerDownY!;
    _pullDistance = distance;
    final maxDistance =
        widget.maxPullDistance.isFinite && widget.maxPullDistance > 0
            ? widget.maxPullDistance
            : 94.0;
    _setStrength(_pullDistance.clamp(0, maxDistance) / maxDistance);
  }

  void _dragEnd([DragEndDetails? _]) {
    if (!_dragging) return;
    final value = _strength;
    _reset();
    if (!widget.enabled) return;
    final threshold = widget.launchThreshold.isFinite
        ? widget.launchThreshold.clamp(0, 1).toDouble()
        : 0.08;
    if (value < threshold) {
      widget.onWeakPull?.call();
    } else {
      widget.onLaunch(value);
    }
  }

  void _dragCancel() {
    if (!_dragging) return;
    _reset();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final height = widget.compact ? 114.0 : 146.0;
    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.enabled
          ? l10n.gameDanzhuPlungerSemantics
          : l10n.gameDanzhuPlungerDisabled,
      hint: widget.enabled ? l10n.gameDanzhuPlungerHint : null,
      child: GestureDetector(
        key: MachinePlungerControl.gestureKey,
        behavior: HitTestBehavior.opaque,
        onTap: widget.enabled ? _tap : null,
        onTapDown: widget.enabled
            ? (details) => _pointerDownY = details.globalPosition.dy
            : null,
        onPanStart: widget.enabled ? _dragStart : null,
        onPanUpdate: widget.enabled ? _dragUpdate : null,
        onPanEnd: widget.enabled ? _dragEnd : null,
        onPanCancel: widget.enabled ? _dragCancel : null,
        child: SizedBox(
          width: widget.compact ? 62 : 70,
          height: height,
          child: CustomPaint(
            painter: _MachinePlungerPainter(
              strength: _strength,
              enabled: widget.enabled,
              reducedMotion: widget.reducedMotion,
              pullLabel: l10n.gameDanzhuLeverPullMe,
            ),
            child: widget.enabled
                ? null
                : Align(
                    alignment: const Alignment(0, -0.5),
                    child: Text(
                      l10n.gameDanzhuLeverLocked,
                      style: FunText.caption(
                        color: Colors.white,
                        size: 11,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _MachinePlungerPainter extends CustomPainter {
  const _MachinePlungerPainter({
    required this.strength,
    required this.enabled,
    required this.reducedMotion,
    required this.pullLabel,
  });

  final double strength;
  final bool enabled;
  final bool reducedMotion;
  final String pullLabel;

  @override
  void paint(Canvas canvas, Size size) {
    final safeStrength =
        strength.isFinite ? strength.clamp(0, 1).toDouble() : 0.0;
    final centerX = size.width / 2;
    const barHeight = 8.0;
    final railBottom = size.height - barHeight - 8;

    final rail = RRect.fromRectAndRadius(
      Rect.fromLTWH(centerX - 15, 2, 30, railBottom - 2),
      const Radius.circular(15),
    );
    canvas.drawRRect(
      rail,
      Paint()
        ..color = enabled ? Candy.ocean.light.withOpacity(0.5) : const Color(0xFFDDE3EC),
    );
    canvas.drawRRect(
      rail,
      Paint()
        ..color = Palette.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    final knobRadius = size.width * 0.36;
    final knobRest = knobRadius + 6;
    final knobY = knobRest + safeStrength * (railBottom - knobRest * 2 + 4);

    // Striped spring above the knob.
    final springBottom = (knobY - knobRadius + 5).clamp(10.0, railBottom);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(
      Rect.fromLTRB(centerX - 8, 8, centerX + 8, springBottom),
      const Radius.circular(7),
    ));
    for (var y = 8.0; y < springBottom; y += 6) {
      canvas.drawRect(
        Rect.fromLTWH(centerX - 8, y, 16, 3),
        Paint()..color = enabled ? Colors.white : Candy.slate.light,
      );
      canvas.drawRect(
        Rect.fromLTWH(centerX - 8, y + 3, 16, 3),
        Paint()..color = enabled ? Candy.ocean.face : Candy.slate.face,
      );
    }
    canvas.restore();

    final knobCenter = Offset(centerX, knobY);
    canvas.drawCircle(
      knobCenter.translate(0, 2.5),
      knobRadius,
      Paint()..color = Palette.ink.withOpacity(0.32),
    );
    canvas.drawCircle(
      knobCenter,
      knobRadius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.4),
          colors: enabled
              ? [Candy.cherry.light, Candy.cherry.face, Candy.cherry.shade]
              : [Candy.slate.light, Candy.slate.face, Candy.slate.shade],
          stops: const [0, 0.55, 1],
        ).createShader(Rect.fromCircle(center: knobCenter, radius: knobRadius)),
    );
    canvas.drawCircle(
      knobCenter,
      knobRadius,
      Paint()
        ..color = Palette.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    if (enabled) {
      final label = TextPainter(
        text: TextSpan(
          text: pullLabel,
          style: FunText.caption(color: Colors.white, size: 11),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      label.paint(
        canvas,
        knobCenter - Offset(label.width / 2, label.height / 2),
      );
    }
    if (!reducedMotion && enabled && safeStrength > 0) {
      canvas.drawCircle(
        knobCenter,
        knobRadius + 4,
        Paint()
          ..color = Candy.sun.face.withOpacity(0.65)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
    }

    // Power meter bar under the rail.
    final track = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.06,
        size.height - barHeight - 2,
        size.width * 0.88,
        barHeight,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(track, Paint()..color = Palette.ink);
    if (safeStrength > 0) {
      canvas.save();
      canvas.clipRRect(track);
      canvas.drawRect(
        Rect.fromLTWH(
          track.left,
          track.top,
          track.width * safeStrength,
          barHeight,
        ),
        Paint()
          ..shader = LinearGradient(
            colors: [Candy.mint.face, Candy.sun.face, Candy.cherry.face],
          ).createShader(track.outerRect),
      );
      canvas.restore();
    }
    canvas.drawRRect(
      track,
      Paint()
        ..color = Palette.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant _MachinePlungerPainter oldDelegate) =>
      oldDelegate.strength != strength ||
      oldDelegate.enabled != enabled ||
      oldDelegate.reducedMotion != reducedMotion ||
      oldDelegate.pullLabel != pullLabel;
}

/// Candy-styled output row: 出珠口 bead tray on the left + 出卡口 card slot.
class MachineOutputTray extends StatelessWidget {
  const MachineOutputTray({
    super.key,
    required this.beads,
    required this.cards,
    this.compact = false,
  });

  final int beads;
  final int cards;
  final bool compact;

  static const cardSlotWidth = 114.0;
  static const cardSlotWidthCompact = 98.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final safeBeads = math.max(0, beads);
    final safeCards = math.max(0, cards);
    final height = compact ? 62.0 : 74.0;
    final labelStyle = FunText.caption(
      color: Candy.cream.face,
      size: compact ? 10 : 11,
    );
    return TweenAnimationBuilder<double>(
      key: ValueKey('machine-output-tray-$safeBeads-$safeCards'),
      tween: Tween(begin: 0.96, end: 1),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: Semantics(
        container: true,
        label: l10n.gameDanzhuTraySemantics(safeBeads, safeCards),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: height,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      DanzhuCandyTokens.trayWellTop,
                      DanzhuCandyTokens.trayWellBottom,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  border: Border.all(color: Palette.ink, width: 2.5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      top: compact ? 18 : 20,
                      child: CustomPaint(
                        painter: _OutputContentsPainter(beads: safeBeads),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      left: 10,
                      child: Text(l10n.gameDanzhuTrayBeadsLabel,
                          style: labelStyle),
                    ),
                    Positioned(
                      top: 3,
                      right: 10,
                      child: Text(
                        l10n.gameDanzhuTrayBeadsCount(safeBeads),
                        style: FunText.caption(
                          color: Candy.sun.face,
                          size: compact ? 11.5 : 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: compact ? 8 : 10),
            Container(
              width: compact ? cardSlotWidthCompact : cardSlotWidth,
              height: height,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color: Palette.cream,
                border: Border.all(color: Palette.ink, width: 2.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 4,
                    left: 10,
                    child: Text(
                      l10n.gameDanzhuTrayCardsLabel,
                      style: FunText.caption(
                        color: Palette.ink,
                        size: compact ? 10 : 11,
                      ),
                    ),
                  ),
                  Positioned(
                    top: compact ? 24 : 27,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: compact ? 70 : 86,
                        height: 7,
                        decoration: BoxDecoration(
                          color: Palette.ink,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  for (var i = 0; i < math.min(5, safeCards); i++)
                    Positioned(
                      top: (compact ? 27.0 : 32.0) + i * 2.5,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Transform.rotate(
                          angle: (i.isEven ? -1 : 1) * (2 + i) * math.pi / 180,
                          child: Container(
                            width: compact ? 58 : 72,
                            height: compact ? 24 : 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Candy.sun.light,
                                  Candy.sun.face,
                                  Candy.orange.face,
                                ],
                              ),
                              border: Border.all(color: Palette.ink, width: 1.8),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              l10n.gameDanzhuCardFace,
                              style: FunText.caption(
                                color: Palette.ink,
                                size: compact ? 8.5 : 9.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MachineRewardCard extends StatelessWidget {
  const MachineRewardCard({
    super.key,
    required this.index,
    required this.onTap,
  });

  final int index;
  final ValueChanged<BuildContext> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final endTop = -48.0 - index * 6.0;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 28.0, end: endTop),
      duration: Duration(milliseconds: 1000 + index * 120),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Positioned(
        top: value,
        left: 0,
        right: 0,
        child: Transform.rotate(
          angle: _tilts[index % _tilts.length] * math.pi / 180,
          child: Align(
            alignment: Alignment(
              (index.isEven ? -1 : 1) * (0.08 + index * 0.05),
              0,
            ),
            child: Builder(
              builder: (cardContext) => GestureDetector(
                onTap: () => onTap(cardContext),
                child: Semantics(
                  button: true,
                  label: l10n.gameDanzhuCardCollectSemantics,
                  child: _OutputCardFace(index: index),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MachineRewardCardFlight extends StatefulWidget {
  const MachineRewardCardFlight({
    super.key,
    required this.startRect,
    required this.targetRect,
    required this.index,
    this.duration = const Duration(milliseconds: 720),
    this.onComplete,
  });

  final Rect startRect;
  final Rect targetRect;
  final int index;
  final Duration duration;
  final VoidCallback? onComplete;

  @override
  State<MachineRewardCardFlight> createState() =>
      _MachineRewardCardFlightState();
}

class _MachineRewardCardFlightState extends State<MachineRewardCardFlight>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  bool _completed = false;

  bool get _validGeometry =>
      widget.startRect.isFinite &&
      widget.targetRect.isFinite &&
      widget.startRect.width > 0 &&
      widget.startRect.height > 0 &&
      widget.targetRect.width > 0 &&
      widget.targetRect.height > 0;

  @override
  void initState() {
    super.initState();
    if (_validGeometry) {
      _controller = AnimationController(vsync: this, duration: widget.duration)
        ..addStatusListener((status) {
          if (status == AnimationStatus.completed && !_completed) {
            _completed = true;
            widget.onComplete?.call();
          }
        })
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_validGeometry) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: _controller ?? const AlwaysStoppedAnimation<double>(0),
      builder: (context, child) {
        final t = Curves.easeInOut.transform((_controller?.value ?? 0).clamp(0, 1));
        final start = widget.startRect.center;
        final end = widget.targetRect.center;
        final control = Offset(
          (start.dx + end.dx) / 2,
          math.min(start.dy, end.dy) - 90,
        );
        final u = 1 - t;
        final position = Offset(
          u * u * start.dx + 2 * u * t * control.dx + t * t * end.dx,
          u * u * start.dy + 2 * u * t * control.dy + t * t * end.dy,
        );
        return Positioned(
          left: position.dx - 29,
          top: position.dy - 40,
          child: Transform.rotate(
            angle: (1 - t) *
                _tilts[widget.index % _tilts.length] *
                math.pi /
                180,
            child: Transform.scale(scale: 1 - 0.62 * t, child: child),
          ),
        );
      },
      child: RepaintBoundary(child: _OutputCardFace(index: widget.index)),
    );
  }
}

class _OutputCardFace extends StatelessWidget {
  const _OutputCardFace({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 80,
      decoration: BoxDecoration(
        border: Border.all(color: Palette.ink, width: 2.2),
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          colors: [
            Candy.sun.light,
            Candy.sun.face,
            Candy.orange.face,
          ],
        ),
        boxShadow: [
          BoxShadow(color: Palette.ink.withOpacity(0.35), blurRadius: 8),
        ],
      ),
      child: Center(
        child: Text(
          '★',
          style: TextStyle(
            fontSize: 24 + index * 1.5,
            color: Palette.ink,
          ),
        ),
      ),
    );
  }
}

class PayoutMouth extends StatelessWidget {
  const PayoutMouth({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).gameDanzhuPayoutMouth,
      child: Container(
        width: compact ? 68 : 88,
        height: compact ? 10 : 12,
        decoration: const BoxDecoration(
          color: Palette.ink,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
        ),
      ),
    );
  }
}

class PayoutBeadFlight extends StatefulWidget {
  const PayoutBeadFlight({
    super.key,
    required this.start,
    required this.end,
    required this.lane,
    required this.onComplete,
  });

  final Offset start;
  final Offset end;
  final int lane;
  final VoidCallback onComplete;

  @override
  State<PayoutBeadFlight> createState() => _PayoutBeadFlightState();
}

class _PayoutBeadFlightState extends State<PayoutBeadFlight>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 560),
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) widget.onComplete();
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        final t = progress.value;
        final spread = (widget.lane - 1) * 14.0;
        final control = Offset(
          widget.start.dx + spread,
          widget.start.dy + (widget.end.dy - widget.start.dy) * 0.42,
        );
        final u = 1 - t;
        final position = Offset(
          u * u * widget.start.dx +
              2 * u * t * control.dx +
              t * t * widget.end.dx,
          u * u * widget.start.dy +
              2 * u * t * control.dy +
              t * t * widget.end.dy,
        );
        return Positioned(
          left: position.dx - 7,
          top: position.dy - 7,
          child: Transform.scale(
            scale: 0.86 + math.sin(t * math.pi) * 0.34,
            child: child,
          ),
        );
      },
      child: RepaintBoundary(
        child: SizedBox(
          width: 14,
          height: 14,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Palette.ink, width: 1.5),
              gradient: RadialGradient(
                colors: [
                  Colors.white,
                  Candy.ocean.light,
                  Candy.ocean.shade,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OutputContentsPainter extends CustomPainter {
  const _OutputContentsPainter({required this.beads});

  final int beads;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final count = beads.clamp(0, 42);
    const beadRadius = 5.0;
    const spacing = 10.0;
    const rowHeight = 8.66;
    final centerX = size.width / 2;

    final occupied = <String>{};
    final positions = <Offset>[];

    double getX(int r, int c) {
      final offset = r.isOdd ? spacing / 2 : 0.0;
      return centerX + c * spacing + offset;
    }

    bool isSupported(int r, int c) {
      if (r == 0) return true;
      if (r.isOdd) {
        return occupied.contains('${r - 1},$c') &&
            occupied.contains('${r - 1},${c + 1}');
      }
      return occupied.contains('${r - 1},${c - 1}') &&
          occupied.contains('${r - 1},$c');
    }

    bool inBounds(double x) => x >= 12.0 && x <= size.width - 12.0;

    for (var i = 0; i < count; i++) {
      String? bestKey;
      var bestScore = double.infinity;
      var bestOffset = Offset.zero;

      for (var r = 0; r < 10; r++) {
        for (var c = -15; c <= 15; c++) {
          final key = '$r,$c';
          if (occupied.contains(key)) continue;

          final x = getX(r, c);
          if (!inBounds(x)) continue;

          if (isSupported(r, c)) {
            final dx = (x - centerX).abs();
            final score = r * 1000.0 + dx;
            if (score < bestScore) {
              bestScore = score;
              bestKey = key;
              bestOffset = Offset(x, size.height - 7.0 - r * rowHeight);
            }
          }
        }
      }

      if (bestKey != null) {
        occupied.add(bestKey);
        final noiseRand = math.Random(i + 100);
        final noiseX = (noiseRand.nextDouble() - 0.5) * 2.5;
        final noiseY = (noiseRand.nextDouble() - 0.5) * 1.5;
        positions.add(bestOffset.translate(noiseX, noiseY));
      }
    }

    for (final center in positions) {
      canvas.drawCircle(
        center,
        beadRadius + 1,
        Paint()..color = Palette.ink,
      );
      canvas.drawCircle(
        center,
        beadRadius,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.35, -0.4),
            colors: [
              Colors.white,
              Candy.ocean.light,
              Candy.ocean.shade,
            ],
          ).createShader(Rect.fromCircle(center: center, radius: beadRadius)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _OutputContentsPainter oldDelegate) =>
      oldDelegate.beads != beads;
}

const _tilts = [-6.0, 4.0, -3.0, 6.0, -2.0];
