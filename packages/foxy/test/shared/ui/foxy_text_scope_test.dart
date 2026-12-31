import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets(
    'rebuilding FoxyTextScope with the same texts does not rebuild UI label dependents',
    (tester) async {
      var labelBuilds = 0;
      String? lastSearch;
      String? lastResults;
      final textsNotifier = ValueNotifier<FoxyTexts>(FoxyTexts.chinese);
      final tickNotifier = ValueNotifier<int>(0);
      addTearDown(textsNotifier.dispose);
      addTearDown(tickNotifier.dispose);

      final spy = _LabelSpy(
        onBuild: (search, results) {
          labelBuilds++;
          lastSearch = search;
          lastResults = results;
        },
      );

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: ValueListenableBuilder<int>(
            valueListenable: tickNotifier,
            child: spy,
            builder: (_, _, child) => ValueListenableBuilder<FoxyTexts>(
              valueListenable: textsNotifier,
              child: child,
              builder: (_, texts, innerChild) =>
                  FoxyTextScope(texts: texts, child: innerChild!),
            ),
          ),
        ),
      );

      expect(labelBuilds, 1);
      expect(lastSearch, '查询');
      expect(lastResults, '共 2 条');

      // Rebuilding the host without changing the language must not trigger
      // unnecessary FoxyUiLabels notifications.
      tickNotifier.value++;
      await tester.pump();
      expect(labelBuilds, 1);

      // Switching the language must rebuild dependents with the new labels.
      textsNotifier.value = FoxyTexts.english;
      await tester.pump();
      expect(labelBuilds, 2);
      expect(lastSearch, 'Search');
      expect(lastResults, '2 results');
    },
  );

  testWidgets(
    'Chinese scope labels stay identical to the foxy_ui fallback strings',
    (tester) async {
      late FoxyUiStrings labels;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: FoxyTextScope(
            texts: FoxyTexts.chinese,
            child: Builder(
              builder: (context) {
                labels = FoxyUiLabels.of(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );

      const fallback = FoxyUiStrings.fallback;
      expect(
        {
          'back': labels.back,
          'copy': labels.copy,
          'create': labels.create,
          'delete': labels.delete,
          'edit': labels.edit,
          'forward': labels.forward,
          'jump': labels.jump,
          'newRecord': labels.newRecord,
          'next': labels.next,
          'noData': labels.noData,
          'page': labels.page,
          'previous': labels.previous,
          'reset': labels.reset,
          'search': labels.search,
        },
        {
          'back': fallback.back,
          'copy': fallback.copy,
          'create': fallback.create,
          'delete': fallback.delete,
          'edit': fallback.edit,
          'forward': fallback.forward,
          'jump': fallback.jump,
          'newRecord': fallback.newRecord,
          'next': fallback.next,
          'noData': fallback.noData,
          'page': fallback.page,
          'previous': fallback.previous,
          'reset': fallback.reset,
          'search': fallback.search,
        },
      );
      expect(
        [
          for (final count in [0, 1, 2]) labels.results(count),
        ],
        [
          for (final count in [0, 1, 2]) fallback.results(count),
        ],
      );
    },
  );
}

class _LabelSpy extends StatelessWidget {
  final void Function(String search, String results) onBuild;

  const _LabelSpy({required this.onBuild});

  @override
  Widget build(BuildContext context) {
    final labels = FoxyUiLabels.of(context);
    onBuild(labels.search, labels.results(2));
    return const SizedBox.shrink();
  }
}
