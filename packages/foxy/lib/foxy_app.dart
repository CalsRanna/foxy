import 'package:flutter/material.dart';
import 'package:foxy/router/router.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyApp extends StatelessWidget {
  const FoxyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: FoxyRouter.router.config(),
      theme: FoxyTheme.light(),
      materialThemeBuilder: FoxyTheme.materialTheme,
    );
  }
}
