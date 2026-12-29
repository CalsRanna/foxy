import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_item_enchantment_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'spell_item_enchantment_detail_view_model.g.dart';

@FoxyDetailViewModel(
  enums: {'effect0', 'effect1', 'effect2'},
  flags: {'flags'},
  groups: {'effectArg0', 'effectArg1', 'effectArg2'},
  // Other locales are kept in entity and edited through the locale dialog.
  exclude: {
    'nameLangEnUS',
    'nameLangKoKR',
    'nameLangFrFR',
    'nameLangDeDE',
    'nameLangZhTW',
    'nameLangEsES',
    'nameLangEsMX',
    'nameLangRuRU',
    'nameLangJaJP',
    'nameLangPtPT',
    'nameLangPtBR',
    'nameLangItIT',
    'nameLangUnk1',
    'nameLangUnk2',
    'nameLangUnk3',
  },
)
class SpellItemEnchantmentDetailViewModel
    with FieldControllerMixin, _SpellItemEnchantmentDetailViewModelMixin {
  SpellItemEnchantmentDetailViewModel() {
    effect0Controller.addListener(_configureEffectArguments);
    effect1Controller.addListener(_configureEffectArguments);
    effect2Controller.addListener(_configureEffectArguments);
  }

  StringFieldController get nameController => nameLangZhCNController;

  void applyNameLocales(List<DbcLocaleFieldValue> values) {
    entity.value = entity.value!.copyWith(
      nameLangEnUS: values.valueOf('enUS'),
      nameLangKoKR: values.valueOf('koKR'),
      nameLangFrFR: values.valueOf('frFR'),
      nameLangDeDE: values.valueOf('deDE'),
      nameLangZhCN: values.valueOf('zhCN'),
      nameLangZhTW: values.valueOf('zhTW'),
      nameLangEsES: values.valueOf('esES'),
      nameLangEsMX: values.valueOf('esMX'),
      nameLangRuRU: values.valueOf('ruRU'),
      nameLangJaJP: values.valueOf('jaJP'),
      nameLangPtPT: values.valueOf('ptPT'),
      nameLangPtBR: values.valueOf('ptBR'),
      nameLangItIT: values.valueOf('itIT'),
      nameLangUnk1: values.valueOf('unk1'),
      nameLangUnk2: values.valueOf('unk2'),
      nameLangUnk3: values.valueOf('unk3'),
    );
    nameController.init(values.zhCN);
    syncCleanSnapshot(nameController);
  }

  @override
  void _afterApplyCandidate(SpellItemEnchantmentEntity spellItemEnchantment) {
    _configureEffectArguments();
  }

  @override
  SpellItemEnchantmentEntity _collectCandidate() {
    // Overlay UI fields from the loaded entity, so hidden columns such as
    // multi-language ones are never cleared.
    return (entity.value ?? const SpellItemEnchantmentEntity()).copyWith(
      id: idController.collect(),
      nameLangZhCN: nameController.collect(),
      charges: chargesController.collect(),
      effect0: effect0Controller.collect(),
      effect1: effect1Controller.collect(),
      effect2: effect2Controller.collect(),
      effectPointsMin0: effectPointsMin0Controller.collect(),
      effectPointsMin1: effectPointsMin1Controller.collect(),
      effectPointsMin2: effectPointsMin2Controller.collect(),
      effectPointsMax0: effectPointsMax0Controller.collect(),
      effectPointsMax1: effectPointsMax1Controller.collect(),
      effectPointsMax2: effectPointsMax2Controller.collect(),
      effectArg0: effectArg0Controller.collect(),
      effectArg1: effectArg1Controller.collect(),
      effectArg2: effectArg2Controller.collect(),
      itemVisual: itemVisualController.collect(),
      nameLangFlags: nameLangFlagsController.collect(),
      flags: flagsController.collect(),
      srcItemId: srcItemIdController.collect(),
      conditionId: conditionIdController.collect(),
      requiredSkillId: requiredSkillIdController.collect(),
      requiredSkillRank: requiredSkillRankController.collect(),
      minLevel: minLevelController.collect(),
    );
  }

  void _configureEffectArguments() {
    effectArg0Controller.configure(
      SpellItemEnchantmentConstants.effectArgEditor(
        effect0Controller.collect(),
      ),
    );
    effectArg1Controller.configure(
      SpellItemEnchantmentConstants.effectArgEditor(
        effect1Controller.collect(),
      ),
    );
    effectArg2Controller.configure(
      SpellItemEnchantmentConstants.effectArgEditor(
        effect2Controller.collect(),
      ),
    );
  }

  @override
  void _logActivity(
    ActivityActionType action,
    SpellItemEnchantmentEntity spellItemEnchantment,
  ) {
    final log = ActivityLogEntity(
      module: 'dbc_spell_item_enchantment',
      actionType: action,
      entityName: spellItemEnchantment.nameLangZhCN,
      createdAt: DateTime.now(),
    );
    EntityWrittenEvent.publish(GetIt.instance.get<EventBus>(), log);
  }
}
