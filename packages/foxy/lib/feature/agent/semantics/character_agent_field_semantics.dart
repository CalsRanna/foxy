import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// AzerothCore inventory relationships are logical links across schemas.
abstract final class CharacterAgentFieldSemantics {
  static Map<String, Map<String, ColumnSemantics>> forDatabase(
    String database,
  ) => {
    '$database.character_inventory': {
      'guid': ColumnSemantics.reference(
        label: FoxyConstMessages.metadataCharacterAgentFieldSemanticsRole,
        reference: ColumnReference(
          table: '$database.characters',
          column: 'guid',
        ),
      ),
      'bag': ColumnSemantics.reference(
        label: FoxyConstMessages
            .metadataCharacterAgentFieldSemanticsContainerItemInstance,
        reference: ColumnReference(
          table: '$database.item_instance',
          column: 'guid',
        ),
      ),
      'item': ColumnSemantics.reference(
        label:
            FoxyConstMessages.metadataCharacterAgentFieldSemanticsItemInstance,
        reference: ColumnReference(
          table: '$database.item_instance',
          column: 'guid',
        ),
      ),
    },
    '$database.item_instance': {
      'itemEntry': const ColumnSemantics.reference(
        label: FoxyConstMessages.metadataMenuItemTemplateTitle,
        reference: ColumnReference(table: 'item_template', column: 'entry'),
      ),
      'owner_guid': ColumnSemantics.reference(
        label: FoxyConstMessages.metadataCharacterAgentFieldSemanticsItemOwner,
        reference: ColumnReference(
          table: '$database.characters',
          column: 'guid',
        ),
      ),
    },
  };
}
