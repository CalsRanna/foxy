import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/loot/entity/spell_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/spell_loot_template_repository.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_area_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_linked_spell_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_rank_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_area_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_bonus_data_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_custom_attr_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_rank_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('Related table defaults match AzerothCore base SQL', () {
    const area = SpellAreaEntity();
    expect(area.gender, 2);
    expect(area.questStartStatus, 64);
    expect(area.questEndStatus, 11);

    const loot = SpellLootTemplateEntity();
    expect(loot.chance, 100);
    expect(loot.lootMode, 1);
    expect(loot.minCount, 1);
    expect(loot.maxCount, 1);
  });

  test(
    'Copy prevents MAX + 1 from creating an invalid parent reference',
    () async {
      await expectLater(
        SpellBonusDataRepository().copySpellBonusData(1),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        SpellCustomAttrRepository().copySpellCustomAttr(1),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        SpellAreaRepository().copySpellArea(
          const SpellAreaKey(
            spell: 1,
            area: 1,
            questStart: 0,
            auraSpell: 0,
            racemask: 0,
            gender: 2,
          ),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        SpellRankRepository().copySpellRank(
          const SpellRankKey(firstSpellId: 1, rank: 1),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
      await expectLater(
        SpellLootTemplateRepository().copySpellLootTemplate(
          const SpellLootTemplateKey(entry: 1, item: 1),
        ),
        throwsA(isA<CopyNotSupportedException>()),
      );
    },
  );

  test(
    'spell_linked_spell types map to labels and unknown values fall back',
    () {
      const linked = BriefSpellLinkedSpellEntity(type: 1);
      expect(FoxyTexts.chinese.resolve(linked.typeLabel), '命中');
      expect(
        FoxyTexts.chinese.resolve(
          const BriefSpellLinkedSpellEntity(type: 9).typeLabel,
        ),
        '9',
      );
    },
  );

  test('spell_area quest status masks expand to labels and unmatched values fall back', () {
    const area = BriefSpellAreaEntity(
      questStartStatus: 0x01 | 0x08,
      questEndStatus: 0,
    );
    expect(area.questStartStatusText(FoxyTexts.chinese), '未接取, 进行中');
    expect(area.questEndStatusText(FoxyTexts.chinese), '0');
  });
}
