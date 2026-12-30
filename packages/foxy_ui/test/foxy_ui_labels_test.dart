import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets('FoxyUiLabels.of falls back to Chinese defaults without scope', (
    tester,
  ) async {
    late FoxyUiStrings resolved;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Builder(
          builder: (context) {
            resolved = FoxyUiLabels.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(resolved, same(FoxyUiStrings.fallback));
    expect(resolved.search, '查询');
    expect(resolved.results(3), '共 3 条');
  });

  testWidgets('FoxyUiLabels notifies dependents only when data changes', (
    tester,
  ) async {
    const english = FoxyUiStrings(
      back: 'Back',
      copy: 'Copy',
      create: 'New',
      delete: 'Delete',
      edit: 'Edit',
      forward: 'Forward',
      jump: 'Go to',
      newRecord: 'New',
      next: 'Next',
      noData: 'No data',
      page: 'Page',
      previous: 'Previous',
      reset: 'Reset',
      results: _englishResults,
      search: 'Search',
    );
    var builds = 0;
    String? lastSearch;
    final dataNotifier = ValueNotifier<FoxyUiStrings>(FoxyUiStrings.fallback);
    final tickNotifier = ValueNotifier<int>(0);
    addTearDown(dataNotifier.dispose);
    addTearDown(tickNotifier.dispose);

    final spy = _FoxyUiLabelsSpy(
      onBuild: (search) {
        builds++;
        lastSearch = search;
      },
    );

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: ValueListenableBuilder<int>(
          valueListenable: tickNotifier,
          child: spy,
          builder: (_, _, child) => ValueListenableBuilder<FoxyUiStrings>(
            valueListenable: dataNotifier,
            child: child,
            builder: (_, data, innerChild) =>
                FoxyUiLabels(data: data, child: innerChild!),
          ),
        ),
      ),
    );

    expect(builds, 1);
    expect(lastSearch, '查询');

    tickNotifier.value++;
    await tester.pump();
    expect(builds, 1);

    dataNotifier.value = english;
    await tester.pump();
    expect(builds, 2);
    expect(lastSearch, 'Search');
  });
}

String _englishResults(int count) => count == 1 ? '1 result' : '$count results';

class _FoxyUiLabelsSpy extends StatelessWidget {
  final void Function(String search) onBuild;

  const _FoxyUiLabelsSpy({required this.onBuild});

  @override
  Widget build(BuildContext context) {
    onBuild(FoxyUiLabels.of(context).search);
    return const SizedBox.shrink();
  }
}
