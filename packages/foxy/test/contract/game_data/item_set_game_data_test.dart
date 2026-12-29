import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/game_data/item/entity/item_set_entity.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('all slots round-trip but the core only indexes the first ten', () {
    const set = ItemSetEntity(itemId9: 109, itemId10: 110, itemId16: 116);
    final restored = ItemSetEntity.fromJson(set.toJson());
    expect(
      [restored.itemId9, restored.itemId10, restored.itemId16],
      [109, 110, 116],
    );
    const name = 'foxy.dbc_item_set';
    final graph = ReferenceGraph.fromSemantics(GameDataFieldSemantics.values);
    expect(
      graph
          .outgoingEdges(name)
          .where((e) => e.targetTable == 'item_template')
          .map((e) => e.sourceColumn),
      unorderedEquals(List.generate(10, (i) => 'ItemID$i')),
    );
    for (var i = 10; i < 17; i++) {
      expect(
        FoxyTexts.chinese.resolve(
          GameDataFieldSemantics.values[name]!['ItemID$i']!.label,
        ),
        contains('客户端'),
      );
    }
  });

  test('The DBC definitions match the exact 3.3.5.12340 physical formats', () {
    final itemSet = DbcDefinitions.byTable['dbc_item_set']!;
    expect(itemSet.fileName, 'ItemSet.dbc');
    expect(
      itemSet.schema.format,
      'nssssssssssssssssiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii',
    );
    expect(itemSet.schema.fields, hasLength(53));

    final skillLine = DbcDefinitions.byTable['dbc_skill_line']!;
    expect(skillLine.fileName, 'SkillLine.dbc');
    expect(skillLine.schema.fields, hasLength(56));
  });
}
