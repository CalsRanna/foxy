import 'package:flutter/widgets.dart';
import 'package:foxy_ui/foxy_ui.dart';

class FoxyLogo extends StatelessWidget {
  final double size;

  const FoxyLogo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    final brightness = FoxyTheme.colorsOf(context).brightness;
    return Image.asset(
      'asset/image/logo.png',
      width: size,
      height: size,
      color: FoxyTheme.colorsFor(FoxyThemePreset.foxy, brightness).primary,
    );
  }
}
