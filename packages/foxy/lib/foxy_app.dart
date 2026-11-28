import 'package:flutter/material.dart';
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
      return _buildApp(ThemeMode.system);
    }
    return SignalBuilder(
      builder: (_) =>
          _buildApp(FoxyTheme.toThemeMode(stateViewModel.themeMode.value)),
    );
  }

  Widget _buildApp(ThemeMode themeMode) {
    return ShadApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: FoxyRouter.router.config(),
      theme: FoxyTheme.light(),
      darkTheme: FoxyTheme.dark(),
      themeMode: themeMode,
      materialThemeBuilder: FoxyTheme.materialTheme,
    );
  }
}
