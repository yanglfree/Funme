import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/theme/palette.dart';
import '../../l10n/l10n.dart';
import 'danzhu_physics.dart';
import 'danzhu_rules.dart';
import 'danzhu_theme.dart';
import 'danzhu_view_model.dart';

/// Visual-only phase set for the playfield canvas.
enum MachinePlayfieldPhase {
  idle,
  armed,
  spinning,
  ready,
  flying,
  settle,
  win,
  lose,
  payout,
  complete,
}

@immutable
class MachinePlayfieldModel {
  const MachinePlayfieldModel({
    this.phase = MachinePlayfieldPhase.idle,
    this.multiplier = 1,
    this.landingGate,
    this.ball = const Offset(MachinePhysics.shooterX, MachinePhysics.cupRestY),
    this.leverStrength = 0,
    this.lampFlowIndex = 0,
    this.lampPulse = 0,
    this.gateOpenProgress = 0,
    this.pegs = const <PegGeometry>[],
    this.litGateIndices = const <int>[],
    this.winLabel = '',
  });

  final MachinePlayfieldPhase phase;
  final int multiplier;
  final int? landingGate;
  final Offset ball;
  final double leverStrength;
  final int lampFlowIndex;
  final double lampPulse;
  final double gateOpenProgress;
  final List<PegGeometry> pegs;
  final List<int> litGateIndices;

  /// Localized flash text drawn over a winning gate.
  final String winLabel;

  static final List<PegGeometry> _defaultPegs = List<PegGeometry>.unmodifiable(
    buildPegGeometry(const PegFieldMetrics(
      layoutLeft: DanzhuWorld.layoutLeft,
      leftWallX: DanzhuWorld.leftWallX,
      rightWallX: DanzhuWorld.rightWallX,
      ballRadius: DanzhuWorld.ballRadius,
      railPadding: DanzhuWorld.railPad,
    )),
  );

  List<PegGeometry> get effectivePegs => pegs.isEmpty ? _defaultPegs : pegs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MachinePlayfieldModel &&
          other.phase == phase &&
          other.multiplier == multiplier &&
          other.landingGate == landingGate &&
          other.ball == ball &&
          other.leverStrength == leverStrength &&
          other.lampFlowIndex == lampFlowIndex &&
          other.lampPulse == lampPulse &&
          other.gateOpenProgress == gateOpenProgress &&
          identical(other.pegs, pegs) &&
          other.winLabel == winLabel &&
          listEquals(other.litGateIndices, litGateIndices);

  @override
  int get hashCode => Object.hash(
        phase,
        multiplier,
        landingGate,
        ball,
        leverStrength,
        lampFlowIndex,
        lampPulse,
        gateOpenProgress,
        winLabel,
        Object.hashAll(litGateIndices),
      );
}

class MachinePlayfield extends StatelessWidget {
  const MachinePlayfield({
    super.key,
    this.model = const MachinePlayfieldModel(),
  });

  final MachinePlayfieldModel model;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : DanzhuCandyTokens.playfieldLogicalWidth;
          final height = math.min(
            width / DanzhuCandyTokens.playfieldAspectRatio,
            constraints.maxHeight.isFinite
                ? constraints.maxHeight
                : double.infinity,
          );
          return SizedBox(
            width: width,
            height: height.isFinite
                ? height
                : width / DanzhuCandyTokens.playfieldAspectRatio,
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(DanzhuCandyTokens.panelRadius - 3),
              child: CustomPaint(
                key: const ValueKey('machine-playfield-canvas'),
                painter: MachinePlayfieldPainter(model),
                child: const SizedBox.expand(),
              ),
            ),
          );
        },
      );
}

/// Projects [MachinePresentationSnapshot] into [MachinePlayfield].
class MachinePlayfieldView extends StatelessWidget {
  const MachinePlayfieldView({
    super.key,
    required this.snapshot,
    this.gateOpenProgress = 0,
  });

  final MachinePresentationSnapshot snapshot;
  final double gateOpenProgress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final phase = switch (snapshot.hud.phase) {
      MachinePresentationPhase.inserting => MachinePlayfieldPhase.idle,
      MachinePresentationPhase.armed => MachinePlayfieldPhase.armed,
      MachinePresentationPhase.launching => MachinePlayfieldPhase.flying,
      MachinePresentationPhase.returning => MachinePlayfieldPhase.settle,
      MachinePresentationPhase.payout => MachinePlayfieldPhase.payout,
      MachinePresentationPhase.complete => MachinePlayfieldPhase.complete,
    };
    return MachinePlayfield(
      model: MachinePlayfieldModel(
        phase: phase,
        multiplier: snapshot.hud.multiplier ?? 1,
        landingGate: snapshot.visual.landingGate,
        ball: Offset(snapshot.visual.ballX, snapshot.visual.ballY),
        leverStrength: snapshot.controls.leverStrength,
        lampFlowIndex: snapshot.visual.tickerIndex,
        lampPulse: snapshot.visual.tickerPulse,
        gateOpenProgress: gateOpenProgress,
        litGateIndices: snapshot.visual.litGateIndices,
        winLabel: l10n.gameDanzhuWinFlash,
      ),
    );
  }
}

class MachinePlayfieldPainter extends CustomPainter {
  const MachinePlayfieldPainter(this.model);

  final MachinePlayfieldModel model;
  static const double _worldWidth = 9.7;
  static const double _worldHeight = 10.2;

  Offset _map(Offset point, Size size) => Offset(
        point.dx / _worldWidth * size.width,
        size.height - 10 - point.dy / _worldHeight * (size.height - 14),
      );

  double _slopeY(double x) =>
      0.55 -
      (x - resultBoardLeft) /
          (resultLauncherLeft - resultBoardLeft) *
          (0.55 - 0.22);

  static Size? _layerSize;
  static ui.Picture? _backdropLayer;
  static ui.Picture? _chromeLayer;
  static ui.Picture? _sheenLayer;

  void _ensureLayers(Size size) {
    if (_layerSize == size && _backdropLayer != null) return;
    _backdropLayer?.dispose();
    _chromeLayer?.dispose();
    _sheenLayer?.dispose();
    _backdropLayer = _record(size, (canvas) {
      final field = Offset.zero & size;
      canvas.drawRect(
        field,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              DanzhuCandyTokens.glassTop,
              DanzhuCandyTokens.glassMid,
              DanzhuCandyTokens.glassBottom,
            ],
          ).createShader(field),
      );
      _paintStars(canvas, size);
      _paintWatermark(canvas, size);
      _paintLane(canvas, size);
      _paintFrameRails(canvas, size);
      _paintGateCavities(canvas, size);
    });
    _chromeLayer = _record(size, (canvas) {
      _paintDividerPosts(canvas, size);
      _paintPegs(canvas, size);
    });
    _sheenLayer = _record(
      size,
      (canvas) => _paintGlassReflection(canvas, Offset.zero & size),
    );
    _layerSize = size;
  }

  static ui.Picture _record(Size size, void Function(Canvas) draw) {
    final recorder = ui.PictureRecorder();
    draw(Canvas(recorder, Offset.zero & size));
    return recorder.endRecording();
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    _ensureLayers(size);
    canvas.drawPicture(_backdropLayer!);
    _paintGateLamps(canvas, size);
    canvas.drawPicture(_chromeLayer!);
    _paintLauncher(canvas, size);
    _paintBall(canvas, size);
    canvas.drawPicture(_sheenLayer!);
  }

  void _paintGlassReflection(Canvas canvas, Rect field) {
    final sheen = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withOpacity(0.12),
          Colors.transparent,
          Colors.white.withOpacity(0.03),
        ],
        stops: const [0.0, 0.32, 1.0],
      ).createShader(field);
    canvas.drawRect(field, sheen);
  }

  void _paintStars(Canvas canvas, Size size) {
    final star = Paint()..color = Candy.sun.light.withOpacity(0.32);
    final sparkle = Paint()..color = Colors.white.withOpacity(0.28);
    for (var i = 0; i < 34; i++) {
      final x = size.width * (0.06 + ((i * 37) % 83) / 100);
      final y = size.height * (0.06 + ((i * 53) % 72) / 100);
      canvas.drawCircle(
        Offset(x, y),
        i % 7 == 0 ? 2.0 : 1.1,
        i.isEven ? star : sparkle,
      );
    }
  }

  void _paintWatermark(Canvas canvas, Size size) {
    final painter = TextPainter(
      text: TextSpan(
        text: 'LUCKY',
        style: FunText.display(
          color: Candy.sun.light.withOpacity(0.18),
          size: math.max(26, size.width * 0.11),
        ).copyWith(letterSpacing: 3),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final center = _map(const Offset(4.7, 7.0), size);
    painter.paint(
      canvas,
      Offset(center.dx - painter.width / 2, center.dy - painter.height / 2),
    );
  }

  void _paintLane(Canvas canvas, Size size) {
    final laneTopLeft = _map(const Offset(8.85, 9.0), size);
    final laneBottomRight = _map(const Offset(9.7, 0.18), size);
    canvas.drawRect(
      Rect.fromPoints(laneTopLeft, laneBottomRight),
      Paint()..color = DanzhuCandyTokens.laneFill,
    );

    final wallTop = _map(const Offset(8.85, 8.35), size);
    final wallBottom = _map(const Offset(8.85, 1.05), size);
    canvas.drawLine(
      wallTop,
      wallBottom,
      Paint()
        ..color = Palette.ink
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      wallTop,
      wallBottom,
      Paint()
        ..color = Candy.ocean.light
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    final padLeft = _map(const Offset(8.9, 0.5), size);
    final padRight = _map(const Offset(9.7, 0.18), size);
    canvas.drawRect(
      Rect.fromPoints(padLeft, padRight),
      Paint()..color = DanzhuCandyTokens.lanePad,
    );
  }

  void _paintFrameRails(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = Palette.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8.5
      ..strokeCap = StrokeCap.round;
    final rail = Paint()
      ..color = Candy.ocean.light
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;
    final glint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    const coverPoints = [
      Offset(0.58, 9.58),
      Offset(8.72, 9.58),
      Offset(8.93, 9.58),
      Offset(9.14, 9.52),
      Offset(9.31, 9.39),
      Offset(9.44, 9.22),
      Offset(9.52, 9.01),
      Offset(9.55, 8.8),
    ];
    final cover = Path()
      ..moveTo(
        _map(coverPoints.first, size).dx,
        _map(coverPoints.first, size).dy,
      );
    for (final point in coverPoints.skip(1)) {
      final mapped = _map(point, size);
      cover.lineTo(mapped.dx, mapped.dy);
    }
    canvas.drawPath(cover, outline);
    canvas.drawPath(cover, rail);
    canvas.drawLine(
      _map(const Offset(0.7, 9.54), size),
      _map(const Offset(8.6, 9.54), size),
      glint,
    );

    canvas.drawLine(
      _map(const Offset(0.55, 0.55), size),
      _map(const Offset(0.55, 9.58), size),
      outline,
    );
    canvas.drawLine(
      _map(const Offset(0.55, 0.55), size),
      _map(const Offset(0.55, 9.58), size),
      rail,
    );

    final guide = Path()
      ..moveTo(
        _map(const Offset(8.72, 8.95), size).dx,
        _map(const Offset(8.72, 8.95), size).dy,
      )
      ..cubicTo(
        _map(const Offset(8.6, 8.82), size).dx,
        _map(const Offset(8.6, 8.82), size).dy,
        _map(const Offset(8.25, 8.55), size).dx,
        _map(const Offset(8.25, 8.55), size).dy,
        _map(const Offset(7.77, 8.35), size).dx,
        _map(const Offset(7.77, 8.35), size).dy,
      );
    canvas.drawPath(guide, outline);
    canvas.drawPath(guide, rail);

    // Sunny-gold collection slope carrying settled balls back to the cup.
    final slopeShadow = Paint()
      ..color = Palette.ink
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    final slope = Paint()
      ..color = Candy.sun.face
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      _map(const Offset(0.62, 0.55), size),
      _map(const Offset(8.63, 0.22), size),
      slopeShadow,
    );
    canvas.drawLine(
      _map(const Offset(0.62, 0.55), size),
      _map(const Offset(8.63, 0.22), size),
      slope,
    );
    canvas.drawLine(
      _map(const Offset(8.63, 0.18), size),
      _map(const Offset(9.6, 0.18), size),
      slopeShadow,
    );
    canvas.drawLine(
      _map(const Offset(8.63, 0.18), size),
      _map(const Offset(9.6, 0.18), size),
      slope,
    );
  }

  static const _slotWidth =
      (resultLauncherLeft - resultBoardLeft) / resultSlotCount;

  void _paintGateCavities(Canvas canvas, Size size) {
    const slotWidth = _slotWidth;
    for (var i = 0; i < resultSlotCount; i++) {
      final left = resultBoardLeft + i * slotWidth;
      final right = left + slotWidth;
      final cavity = Path()
        ..moveTo(
          _map(Offset(left + 0.05, 2.45), size).dx,
          _map(Offset(left + 0.05, 2.45), size).dy,
        )
        ..lineTo(
          _map(Offset(right - 0.05, 2.45), size).dx,
          _map(Offset(right - 0.05, 2.45), size).dy,
        )
        ..lineTo(
          _map(Offset(right - 0.05, _slopeY(right)), size).dx,
          _map(Offset(right - 0.05, _slopeY(right)), size).dy,
        )
        ..lineTo(
          _map(Offset(left + 0.05, _slopeY(left)), size).dx,
          _map(Offset(left + 0.05, _slopeY(left)), size).dy,
        )
        ..close();
      final cavityRect = cavity.getBounds();
      canvas.drawPath(
        cavity,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              DanzhuCandyTokens.cavityTop,
              DanzhuCandyTokens.cavityBottom,
            ],
          ).createShader(cavityRect),
      );
    }
  }

  void _paintGateLamps(Canvas canvas, Size size) {
    for (var i = 0; i < resultSlotCount; i++) {
      final on = model.litGateIndices.contains(i);
      final center = _map(Offset(gateCenterX(i), 1.78), size);
      final mult = resultMultipliers[i];
      final color = DanzhuCandyTokens.multiplierColor(mult);
      if (model.landingGate == i &&
          on &&
          (model.phase == MachinePlayfieldPhase.win ||
              model.phase == MachinePlayfieldPhase.payout ||
              model.phase == MachinePlayfieldPhase.complete)) {
        _paintGlow(canvas, center, 18, color.withOpacity(0.65));
        if (model.winLabel.isNotEmpty) {
          _paintText(
            canvas,
            model.winLabel,
            _map(Offset(gateCenterX(i), 2.9), size),
            fontSize: math.max(11, size.width * 0.028),
            color: Candy.sun.light,
          );
        }
      }
      final r = on ? 8.0 : 6.0;
      canvas.drawCircle(
        center,
        r + 1.5,
        Paint()..color = Palette.ink.withOpacity(0.75),
      );
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..color = on
              ? color.withOpacity(0.7 + model.lampPulse.clamp(0, 1) * 0.3)
              : color.withOpacity(0.24),
      );
      if (on) {
        canvas.drawCircle(center, 4.5, Paint()..color = Colors.white.withOpacity(0.75));
        _paintGlow(canvas, center, 12, color.withOpacity(0.45));
      }
    }
  }

  void _paintGlow(Canvas canvas, Offset center, double radius, Color color) {
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [color, color.withOpacity(0)],
          stops: const [0.25, 1],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
  }

  void _paintDividerPosts(Canvas canvas, Size size) {
    const slotWidth = _slotWidth;
    for (var i = 0; i <= resultSlotCount; i++) {
      final x = resultBoardLeft + i * slotWidth;
      final top = _map(Offset(x, 2.37), size);
      final bottom = _map(Offset(x, _slopeY(x) + 0.58), size);
      canvas.drawLine(
        top,
        bottom,
        Paint()
          ..color = Palette.ink
          ..strokeWidth = 6.2
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawLine(
        top,
        bottom,
        Paint()
          ..color = Candy.ocean.light
          ..strokeWidth = 3.4
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(top, 4.2, Paint()..color = Palette.ink);
      canvas.drawCircle(top, 2.8, Paint()..color = Candy.sun.light);
    }
  }

  void _paintText(
    Canvas canvas,
    String text,
    Offset center, {
    required double fontSize,
    required Color color,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: FunText.title(color: color, size: fontSize).copyWith(
          shadows: const [Shadow(color: Palette.ink, blurRadius: 4)],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      Offset(center.dx - painter.width / 2, center.dy - painter.height / 2),
    );
  }

  void _paintPegs(Canvas canvas, Size size) {
    for (final peg in model.effectivePegs) {
      final center = _map(Offset(peg.x, peg.y), size);
      final isRubber = peg.material == PegMaterial.rubber;
      if (isRubber) {
        // Sunny yellow/orange bouncy bumper ring.
        canvas.drawCircle(
          center.translate(0, 1.4),
          8.2,
          Paint()..color = Palette.ink.withOpacity(0.45),
        );
        canvas.drawCircle(
          center,
          8.2,
          Paint()..color = Palette.ink,
        );
        canvas.drawCircle(
          center,
          6.8,
          Paint()..color = Candy.sun.face,
        );
        canvas.drawCircle(
          center,
          4.4,
          Paint()..color = Candy.orange.face,
        );
        canvas.drawCircle(
          center.translate(-1.8, -1.8),
          1.5,
          Paint()..color = Colors.white.withOpacity(0.9),
        );
        continue;
      }

      const radius = 4.6;
      canvas.drawCircle(
        center.translate(0, 1.3),
        radius + 1.0,
        Paint()..color = Palette.ink.withOpacity(0.45),
      );
      canvas.drawCircle(
        center,
        radius + 1.1,
        Paint()..color = Palette.ink,
      );
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.35, -0.35),
            colors: [
              Colors.white,
              Candy.ocean.light,
              Candy.ocean.shade,
            ],
          ).createShader(Rect.fromCircle(center: center, radius: radius)),
      );
    }
  }

  void _paintBall(Canvas canvas, Size size) {
    if (model.phase == MachinePlayfieldPhase.payout ||
        (model.phase == MachinePlayfieldPhase.complete &&
            model.ball == Offset.zero)) {
      return;
    }
    final center = _map(model.ball, size);
    if (!center.dx.isFinite || !center.dy.isFinite) return;
    canvas.drawCircle(
      center.translate(0, 2.2),
      8.6,
      Paint()..color = Palette.ink.withOpacity(0.42),
    );
    canvas.drawCircle(
      center,
      8.8,
      Paint()..color = Palette.ink,
    );
    canvas.drawCircle(
      center,
      7.4,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.4, -0.4),
          colors: [
            Colors.white,
            Candy.cream.light,
            Candy.ocean.light,
            Candy.ocean.shade,
          ],
          stops: const [0, 0.32, 0.72, 1],
        ).createShader(Rect.fromCircle(center: center, radius: 7.4)),
    );
    canvas.drawCircle(
      center.translate(-2.4, -2.8),
      1.8,
      Paint()..color = Colors.white.withOpacity(0.92),
    );
  }

  void _paintLauncher(Canvas canvas, Size size) {
    final strength = model.leverStrength.clamp(0, 1).toDouble();
    final anchor = _map(const Offset(9.22, 0.44), size);
    final spring = Paint()
      ..color = Candy.cream.face
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;
    final width = size.width * (0.055 - strength * 0.022);
    final path = Path()..moveTo(anchor.dx - width, anchor.dy);
    for (var i = 1; i <= 8; i++) {
      path.lineTo(
        anchor.dx - width + width * 2 * (i % 2),
        anchor.dy - i * 3.0,
      );
    }
    canvas.drawPath(path, spring);
    canvas.drawCircle(
      anchor,
      10.5 + strength * 3,
      Paint()..color = Palette.ink,
    );
    canvas.drawCircle(
      anchor,
      8.5 + strength * 3,
      Paint()..color = Candy.cherry.face,
    );

    final gateProgress = model.gateOpenProgress.clamp(0, 1).toDouble();
    final gateTop = _map(const Offset(8.63, 0.22), size);
    final gateBottom = _map(Offset(8.63, 0.78 - 0.44 * gateProgress), size);
    canvas.drawLine(
      gateTop,
      gateBottom,
      Paint()
        ..color = Palette.ink
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      gateTop,
      gateBottom,
      Paint()
        ..color = Candy.grape.face
        ..strokeWidth = 4.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(gateTop, 5.5, Paint()..color = Palette.ink);
    canvas.drawCircle(gateTop, 4.0, Paint()..color = Candy.sun.face);
  }

  @override
  bool shouldRepaint(covariant MachinePlayfieldPainter oldDelegate) =>
      oldDelegate.model != model;
}
