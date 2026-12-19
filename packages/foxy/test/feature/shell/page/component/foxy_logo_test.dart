import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/page/component/foxy_logo.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'FoxyLogo keeps fox orange across themes and adapts to brightness',
    (tester) async {
      for (final brightness in Brightness.values) {
        await tester.pumpWidget(
          ShadApp(
            theme: FoxyTheme.light(preset: FoxyThemePreset.emerald),
            darkTheme: FoxyTheme.dark(preset: FoxyThemePreset.emerald),
            themeMode: brightness == Brightness.dark
                ? ThemeMode.dark
                : ThemeMode.light,
            materialThemeBuilder: FoxyTheme.materialTheme,
            home: const Row(
              children: [
                FoxyLogo(size: 30),
                FoxyLogo(size: 38),
                FoxyLogo(size: 40),
              ],
            ),
          ),
        );
        await tester.pumpAndSettle();

        final images = find.byType(Image);
        expect(images, findsNWidgets(3));
        final orange = FoxyTheme.colorsFor(
          FoxyThemePreset.foxy,
          brightness,
        ).primary;
        for (final (index, size) in [30.0, 38.0, 40.0].indexed) {
          final image = images.at(index);
          expect(tester.getSize(image), Size.square(size));
          expect(tester.widget<Image>(image).color, orange);
        }
      }
    },
  );
}
