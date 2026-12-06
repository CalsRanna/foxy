import 'package:flutter/material.dart';
import 'package:foxy/model/theme/foxy_theme_preset.dart';
import 'package:foxy/router/router.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/view_model/foxy_state_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

class FoxyApp extends StatelessWidget {
  const FoxyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final stateViewModel = GetIt.instance.isRegistered<FoxyStateViewModel>()
        ? GetIt.instance.get<FoxyStateViewModel>()
        : null;
    if (stateViewModel == null) {
      return _buildApp(ThemeMode.system, FoxyThemePreset.foxy, null);
    }
    return SignalBuilder(
      builder: (_) => _buildApp(
        FoxyTheme.toThemeMode(stateViewModel.themeMode.value),
        stateViewModel.themePreset.value,
        stateViewModel.fontFamily.value,
      ),
    );
  }

  Widget _buildApp(
    ThemeMode themeMode,
    FoxyThemePreset themePreset,
    String? fontFamily,
  ) {
    return ShadApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: FoxyRouter.router.config(),
      theme: FoxyTheme.light(preset: themePreset, fontFamily: fontFamily),
      darkTheme: FoxyTheme.dark(preset: themePreset, fontFamily: fontFamily),
      themeMode: themeMode,
      scrollBehavior: const FoxyScrollBehavior(),
      materialThemeBuilder: (context, base) =>
          FoxyTheme.materialTheme(context, base, preset: themePreset),
    );
  }
}

/// App-wide scroll behavior that disables overscroll bounce and indicators
/// across all platforms while keeping desktop scrollbars from [ShadScrollBehavior].
class FoxyScrollBehavior extends ShadScrollBehavior {
  const FoxyScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const _FoxyScrollPhysics(parent: RangeMaintainingScrollPhysics());
  }
}

class _FoxyScrollPhysics extends ClampingScrollPhysics {
  const _FoxyScrollPhysics({super.parent});

  @override
  double adjustPositionForNewDimensions({
    required ScrollMetrics oldPosition,
    required ScrollMetrics newPosition,
    required bool isScrolling,
    required double velocity,
  }) {
    final adjusted = super.adjustPositionForNewDimensions(
      oldPosition: oldPosition,
      newPosition: newPosition,
      isScrolling: isScrolling,
      velocity: velocity,
    );
    if (newPosition.minScrollExtent > newPosition.maxScrollExtent) {
      return adjusted;
    }
    return adjusted.clamp(
      newPosition.minScrollExtent,
      newPosition.maxScrollExtent,
    );
  }

  @override
  _FoxyScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return _FoxyScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    if (position.outOfRange) {
      final target = position.pixels.clamp(
        position.minScrollExtent,
        position.maxScrollExtent,
      );
      return _InstantSnapSimulation(target);
    }
    return super.createBallisticSimulation(position, velocity);
  }
}

class _InstantSnapSimulation extends Simulation {
  final double _target;

  _InstantSnapSimulation(this._target);

  @override
  double dx(double time) => 0.0;

  @override
  bool isDone(double time) => true;

  @override
  double x(double time) => _target;
}
