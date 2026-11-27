import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Phones stay portrait (every board is designed tall); tablets, unfolded
/// foldables and desktop windows may rotate freely.
///
/// Re-evaluated whenever the display metrics change, so folding or
/// unfolding a device switches policy without a restart.
class OrientationPolicy with WidgetsBindingObserver {
  OrientationPolicy._();

  static final OrientationPolicy instance = OrientationPolicy._();

  /// Material's compact/medium breakpoint on the shortest side.
  static const double tabletShortestSide = 600;

  bool? _phone;

  void install() {
    WidgetsBinding.instance.addObserver(this);
    _apply();
  }

  @override
  void didChangeMetrics() => _apply();

  void _apply() {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    if (views.isEmpty) return;
    final view = views.first;
    final size = view.physicalSize / view.devicePixelRatio;
    // Some embedders (Flutter-OH before its surface attaches) report an empty
    // size at launch; wait for the first real metrics.
    if (size.isEmpty) return;
    final phone = size.shortestSide < tabletShortestSide;
    if (phone == _phone) return;
    _phone = phone;
    SystemChrome.setPreferredOrientations(
      phone
          ? const [DeviceOrientation.portraitUp]
          : const [
              DeviceOrientation.portraitUp,
              DeviceOrientation.portraitDown,
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ],
    );
  }
}
