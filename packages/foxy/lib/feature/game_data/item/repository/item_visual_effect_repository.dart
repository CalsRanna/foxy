import 'package:foxy/feature/game_data/item/entity/item_visual_effect_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_visual_effect_repository.g.dart';

@FoxyRepository()
class ItemVisualEffectRepository
    with RepositoryMixin, _ItemVisualEffectRepositoryMixin {}
