import 'package:foxy_i18n/message.dart';

/// ArenaSlot indices used by `ItemExtendedCostEntry::reqarenaslot`.
abstract final class ItemExtendedCostConstants {
  static const arenaSlotOptions = {
    0: FoxyConstMessages.gameItemExtendedCostArenaSlotOptionsValue0,
    1: FoxyConstMessages.gameItemExtendedCostArenaSlotOptionsValue1,
    2: FoxyMessage.literal('2 - 5v5'),
  };
}
