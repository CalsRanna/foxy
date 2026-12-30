import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/mail_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/fishing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/mail_loot_template_repository.dart';
import 'package:foxy/feature/game_data/rule/entity/disable_entity.dart';
import 'package:foxy/feature/game_data/rule/repository/disable_repository.dart';
import 'package:foxy/feature/game_data/world/entity/game_tele_entity.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('Disables, GameTele, FishingLoot, and MailLoot modules', () {
    test('DisableEntity serializes target SQL columns and composite key', () {
      const entity = DisableEntity(sourceType: 0, entry: 698, flags: 17);
      expect(entity.toJson().keys.toSet(), {
        'sourceType',
        'entry',
        'flags',
        'params_0',
        'params_1',
        'comment',
      });
      expect(
        DisableRepository().activityKey(
          const DisableKey(sourceType: 1, entry: 2),
        ),
        {'sourceType': 1, 'entry': 2},
      );

      final key = DisableKey.fromEntity(entity);
      const brief = BriefDisableEntity(sourceType: 0, entry: 698);
      expect(brief.key, key);
      expect(key, DisableKey.fromEntity(entity.copyWith(comment: 'updated')));
      expect(key, isNot(DisableKey.fromEntity(entity.copyWith(entry: 699))));
    });

    test('GameTeleEntity serializes all game_tele columns', () {
      expect(const GameTeleEntity().toJson().keys.toSet(), {
        'id',
        'position_x',
        'position_y',
        'position_z',
        'orientation',
        'map',
        'name',
      });
    });

    test('FishingLootTemplateEntity and MailLootTemplateEntity serialize loot columns and displayName', () {
      const expectedColumns = {
        'Entry',
        'Item',
        'Reference',
        'Chance',
        'QuestRequired',
        'LootMode',
        'GroupId',
        'MinCount',
        'MaxCount',
        'Comment',
      };
      expect(
        const FishingLootTemplateEntity().toJson().keys.toSet(),
        expectedColumns,
      );
      expect(
        const MailLootTemplateEntity().toJson().keys.toSet(),
        expectedColumns,
      );
      expect(
        FishingLootTemplateRepository().activityKey(
          const FishingLootTemplateKey(entry: 1, item: 2),
        ),
        {'Entry': 1, 'Item': 2},
      );
      expect(
        MailLootTemplateRepository().activityKey(
          const MailLootTemplateKey(entry: 1, item: 2),
        ),
        {'Entry': 1, 'Item': 2},
      );

      const fishingBrief = BriefFishingLootTemplateEntity(
        entry: 1,
        item: 100,
        itemName: 'Fish',
        itemLocaleName: '烤鱼',
      );
      expect(fishingBrief.displayName, '烤鱼');

      const mailBrief = BriefMailLootTemplateEntity(
        entry: 84,
        item: 21746,
        itemName: 'Lucky Red Envelope',
      );
      expect(mailBrief.displayName, 'Lucky Red Envelope');
    });

    test(
      'ActivityLogPresentation and RouterMenu resolve all step 3 modules',
      () {
        expect(
          ActivityLogPresentation.tableDisplayName(
            'disables',
            texts: FoxyTexts.chinese,
          ),
          '全局禁用',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'game_tele',
            texts: FoxyTexts.chinese,
          ),
          '传送点',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'fishing_loot_template',
            texts: FoxyTexts.chinese,
          ),
          '钓鱼掉落',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'mail_loot_template',
            texts: FoxyTexts.chinese,
          ),
          '邮件掉落',
        );
        expect(FoxyTexts.chinese.resolve(RouterMenu.disable.title), '全局禁用');
        expect(FoxyTexts.chinese.resolve(RouterMenu.gameTele.title), '传送点');
        expect(
          FoxyTexts.chinese.resolve(RouterMenu.fishingLootTemplate.title),
          '钓鱼掉落',
        );
        expect(
          FoxyTexts.chinese.resolve(RouterMenu.mailLootTemplate.title),
          '邮件掉落',
        );
      },
    );
  });
}
