import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_locale_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_locale_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/entity/broadcast_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/broadcast_text_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/broadcast_text_locale_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('BroadcastText and CreatureText database editing', () {
    test('BroadcastTextEntity serializes all AzerothCore table columns', () {
      expect(const BroadcastTextEntity().toJson().keys.toSet(), {
        'ID',
        'LanguageID',
        'MaleText',
        'FemaleText',
        'EmoteID1',
        'EmoteID2',
        'EmoteID3',
        'EmoteDelay1',
        'EmoteDelay2',
        'EmoteDelay3',
        'SoundEntriesId',
        'EmotesID',
        'Flags',
        'VerifiedBuild',
      });
      expect(const BroadcastTextLocaleEntity().toJson().keys.toSet(), {
        'ID',
        'locale',
        'MaleText',
        'FemaleText',
        'VerifiedBuild',
      });
      expect(
        BroadcastTextLocaleRepository().activityKey(
          const BroadcastTextLocaleKey(id: 1, locale: 'zhCN'),
        ),
        {'ID': 1, 'locale': 'zhCN'},
      );
    });

    test('BriefBroadcastTextEntity prefers localized text and falls back', () {
      const localized = BriefBroadcastTextEntity(
        id: 1,
        maleText: 'Hello',
        femaleText: 'Hi',
        localeMaleText: '你好',
        localeFemaleText: '您好',
      );
      expect(localized.displayMaleText, '你好');
      expect(localized.displayFemaleText, '您好');
      expect(localized.displayText, '你好');

      const femaleFallback = BriefBroadcastTextEntity(
        id: 2,
        maleText: '',
        femaleText: 'She says hi',
        localeMaleText: '',
        localeFemaleText: '',
      );
      expect(femaleFallback.displayText, 'She says hi');
    });

    test('CreatureTextEntity and CreatureTextLocaleEntity serialize columns and keys', () {
      const entity = CreatureTextEntity(
        creatureId: 6,
        groupId: 1,
        id: 2,
        text: 'You no take candle!',
      );
      expect(entity.toJson().keys.toSet(), {
        'CreatureID',
        'GroupID',
        'ID',
        'Text',
        'Type',
        'Language',
        'Probability',
        'Emote',
        'Duration',
        'Sound',
        'BroadcastTextId',
        'TextRange',
        'comment',
      });
      expect(const CreatureTextLocaleEntity().toJson().keys.toSet(), {
        'CreatureID',
        'GroupID',
        'ID',
        'Locale',
        'Text',
      });
      expect(
        CreatureTextRepository().activityKey(
          const CreatureTextKey(creatureId: 1, groupId: 2, id: 3),
        ),
        {'CreatureID': 1, 'GroupID': 2, 'ID': 3},
      );
      expect(
        CreatureTextLocaleRepository().activityKey(
          const CreatureTextLocaleKey(
            creatureId: 1,
            groupId: 2,
            id: 3,
            locale: 'zhCN',
          ),
        ),
        {'CreatureID': 1, 'GroupID': 2, 'ID': 3, 'Locale': 'zhCN'},
      );

      final key = CreatureTextKey.fromEntity(entity);
      const brief = BriefCreatureTextEntity(creatureId: 6, groupId: 1, id: 2);
      expect(brief.key, key);
      expect(key, CreatureTextKey.fromEntity(entity.copyWith(comment: 'note')));
      expect(key, isNot(CreatureTextKey.fromEntity(entity.copyWith(id: 3))));
    });

    test(
      'BriefCreatureTextEntity prefers localized text and creature name',
      () {
        const brief = BriefCreatureTextEntity(
          creatureId: 6,
          groupId: 0,
          id: 0,
          text: 'English text',
          localeText: '中文台词',
          creatureName: 'Kobold Vermin',
          creatureLocaleName: '狗头人害虫',
        );
        expect(brief.displayText, '中文台词');
        expect(brief.displayCreatureName, '狗头人害虫');

        const fallback = BriefCreatureTextEntity(
          creatureId: 6,
          text: 'English text',
          creatureName: 'Kobold Vermin',
        );
        expect(fallback.displayText, 'English text');
        expect(fallback.displayCreatureName, 'Kobold Vermin');
      },
    );

    test('CreatureTextRepository.nextAvailableId picks lowest free ID and guards 0..255', () {
      expect(CreatureTextRepository.nextAvailableId(const []), 0);
      expect(CreatureTextRepository.nextAvailableId({0, 1, 3}), 2);
      expect(
        () => CreatureTextRepository.nextAvailableId({
          for (var i = 0; i <= 255; i++) i,
        }),
        throwsA(isA<IdExhaustedException>()),
      );
    });

    test(
      'ActivityLogPresentation resolves Chinese table names for text modules',
      () {
        expect(
          ActivityLogPresentation.tableDisplayName(
            'broadcast_text',
            texts: FoxyTexts.chinese,
          ),
          '广播文本',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'broadcast_text_locale',
            texts: FoxyTexts.chinese,
          ),
          '广播文本本地化',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'creature_text',
            texts: FoxyTexts.chinese,
          ),
          '生物台词',
        );
        expect(
          ActivityLogPresentation.tableDisplayName(
            'creature_text_locale',
            texts: FoxyTexts.chinese,
          ),
          '生物台词本地化',
        );
      },
    );
  });
}
