import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_view.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_cast_time_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() async => GetIt.instance.reset());

  test('The duration picker has its own title', () {
    expect(
      FoxyTexts.chinese.resolve(SpellEntityPickerDelegates.spellDuration.title),
      '持续时间',
    );
  });

  testWidgets('Picking a cast time saves its ID independently of duration', (
    tester,
  ) async {
    final spells = _SpellRepository();
    final driver = _CastTimeDriver();
    GetIt.instance.registerSingleton<SpellCastTimeRepository>(
      _CastTimeRepository(Laconic(driver)),
    );
    GetIt.instance.registerSingleton<SpellRepository>(spells);
    GetIt.instance.registerSingleton<EventBus>(
      EventBus(),
      dispose: (bus) => bus.destroy(),
    );
    final vm = SpellDetailViewModel();
    await tester.binding.setSurfaceSize(const Size(1440, 1000));
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
      await tester.binding.setSurfaceSize(null);
    });
    await vm.initSignals(key: 133);
    await tester.pumpWidget(ShadApp(home: SpellView(viewModel: vm)));
    final search = find.descendant(
      of: find.widgetWithText(FoxyFormItem, '施法时间'),
      matching: find.byIcon(HugeIcons.strokeRoundedSearch01),
    );
    expect(search, findsOneWidget);
    await tester.ensureVisible(search);
    await tester.tap(search);
    await tester.pumpAndSettle();
    expect(tester.widget<FoxyDialog>(find.byType(FoxyDialog)).title, '施法时间选择器');
    expect(driver.filters, [3, 3]);
    await tester.tap(find.text('重置'));
    await tester.pumpAndSettle();
    expect(driver.filters, [3, 3, null, null]);
    expect(find.text('-50'), findsOneWidget);
    expect(find.text('1000'), findsOneWidget);
    await tester.tap(find.text('1500'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    await vm.persist();
    expect(spells.saved.castingTimeIndex, 16);
    expect(spells.saved.durationIndex, 7);
  });
}

class _CastTimeDriver extends Fake implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();
  final filters = <Object?>[];

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    expect(sql, contains('dbc_spell_cast_times'));
    final id = sql.toLowerCase().contains(' where ') ? params.first : null;
    filters.add(id);
    final rows = [
      {'ID': 3, 'Base': 500, 'PerLevel': 0, 'Minimum': 0},
      {'ID': 16, 'Base': 1500, 'PerLevel': -50, 'Minimum': 1000},
    ].where((row) => id == null || row['ID'] == id);
    if (sql.contains('COUNT(*)')) {
      return [
        LaconicResult.fromMap({'aggregate': rows.length}),
      ];
    }
    return rows.map(LaconicResult.fromMap).toList();
  }
}

class _CastTimeRepository extends SpellCastTimeRepository {
  @override
  final Laconic laconic;

  _CastTimeRepository(this.laconic);
}

class _SpellRepository extends SpellRepository {
  late SpellEntity saved;

  @override
  Future<SpellEntity?> getSpell(int key) async =>
      SpellEntity(id: key, castingTimeIndex: 3, durationIndex: 7);

  @override
  Future<void> updateSpell(int originalKey, SpellEntity spell) async {
    saved = spell;
  }
}
