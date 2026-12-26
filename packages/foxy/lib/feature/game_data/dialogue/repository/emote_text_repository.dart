import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'emote_text_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class EmoteTextRepository with RepositoryMixin, _EmoteTextRepositoryMixin {
  // The generated query layer inlines the table-name literal (mixins cannot
  // access class statics); this only serves as a contract check.
}
