import 'package:foxy/feature/game_data/creature/entity/creature_model_data_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_model_data_repository.g.dart';

@FoxyRepository()
class CreatureModelDataRepository
    with RepositoryMixin, _CreatureModelDataRepositoryMixin {}
