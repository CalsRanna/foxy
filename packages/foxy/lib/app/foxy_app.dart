import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/shared/state/foxy_language_mode.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

class FoxyApp extends StatelessWidget {
  static final _routerConfig = FoxyRouter.router.config(
    placeholder: _buildRouterPlaceholder,
  );

  static const supportedLocales = [Locale('en'), Locale('zh')];

  const FoxyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final stateViewModel = GetIt.instance.isRegistered<FoxyStateViewModel>()
        ? GetIt.instance.get<FoxyStateViewModel>()
        : null;
    if (stateViewModel == null) {
      return _buildApp(context, ThemeMode.system, FoxyThemePreset.foxy, null);
    }
    return SignalBuilder(
      builder: (_) => _buildApp(
        context,
        FoxyTheme.toThemeMode(stateViewModel.themeMode.value),
        stateViewModel.themePreset.value,
        stateViewModel.fontFamily.value,
        languageMode: stateViewModel.interfaceLanguage.value,
      ),
    );
  }

  Widget _buildApp(
    BuildContext context,
    ThemeMode themeMode,
    FoxyThemePreset themePreset,
    String? fontFamily, {
    FoxyLanguageMode languageMode = FoxyLanguageMode.system,
  }) {
    final lightTheme = FoxyTheme.light(
      preset: themePreset,
      fontFamily: fontFamily,
    );
    final darkTheme = FoxyTheme.dark(
      preset: themePreset,
      fontFamily: fontFamily,
    );
    final initialBrightness =
        MediaQuery.maybePlatformBrightnessOf(context) ??
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final initialDark = _isDark(themeMode, initialBrightness);
    final initialColors = FoxyTheme.colorsFor(
      themePreset,
      initialDark ? Brightness.dark : Brightness.light,
    );

    return ShadApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _routerConfig,
      locale: localeOf(languageMode),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: supportedLocales,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      themeCurve: const Threshold(0),
      backgroundColor: initialColors.background,
      scrollBehavior: const FoxyScrollBehavior(),
      materialThemeBuilder: (context, base) =>
          FoxyTheme.materialTheme(context, base, preset: themePreset),
      // Apply the target Shad and Material themes synchronously so light/dark
      // switches happen atomically in one frame without mid-gray text fade or
      // brightness-snap flashes from stacked AnimatedTheme transitions.
      builder: (context, child) {
        final useDark = _isDark(
          themeMode,
          MediaQuery.platformBrightnessOf(context),
        );
        final activeShadTheme = useDark ? darkTheme : lightTheme;
        final activeColors = FoxyTheme.colorsFor(
          themePreset,
          useDark ? Brightness.dark : Brightness.light,
        );
        final activeMaterialTheme = FoxyTheme.buildMaterialTheme(
          activeShadTheme,
          preset: themePreset,
        );
        return FoxyThemeTransition(
          themeKey: (useDark, themePreset),
          child: ShadTheme(
            data: activeShadTheme,
            child: Theme(
              data: activeMaterialTheme,
              child: ColoredBox(
                color: activeColors.background,
                child: FoxyTextScope(
                  texts: languageMode.resolve(
                    Localizations.localeOf(context).languageCode,
                  ),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @visibleForTesting
  static Locale? localeOf(FoxyLanguageMode mode) => switch (mode) {
    FoxyLanguageMode.system => null,
    FoxyLanguageMode.zh => const Locale('zh', 'CN'),
    FoxyLanguageMode.en => const Locale('en', 'US'),
  };

  static Widget _buildRouterPlaceholder(BuildContext context) {
    return ColoredBox(color: FoxyTheme.colorsOf(context).background);
  }

  static bool _isDark(ThemeMode mode, Brightness platformBrightness) {
    return switch (mode) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => platformBrightness == Brightness.dark,
    };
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
