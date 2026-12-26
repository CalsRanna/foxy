import 'package:foxy/feature/game_data/world/entity/holiday_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'holiday_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('textureFileName', column: 'TextureFileName')
class HolidayRepository with RepositoryMixin, _HolidayRepositoryMixin {}
