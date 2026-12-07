import 'package:foxy/feature/game_data/reference/repository/char_title_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/cinematic_sequence_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/light_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/liquid_type_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/lock_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/mail_template_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/map_info_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/point_of_interest_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/sound_ambience_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/sound_provider_preferences_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/taxi_path_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/vehicle_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/zone_intro_music_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/zone_music_repository.dart';
import 'package:get_it/get_it.dart';

abstract final class ReferenceDi {
  static void register(GetIt getIt) {
    getIt.registerLazySingleton(() => CharTitleRepository());
    getIt.registerLazySingleton(() => CinematicSequenceRepository());
    getIt.registerLazySingleton(() => LockRepository());
    getIt.registerLazySingleton(() => LightRepository());
    getIt.registerLazySingleton(() => LiquidTypeRepository());
    getIt.registerLazySingleton(() => MapInfoRepository());
    getIt.registerLazySingleton(() => MailTemplateRepository());
    getIt.registerLazySingleton(() => PointOfInterestRepository());
    getIt.registerLazySingleton(() => SoundAmbienceRepository());
    getIt.registerLazySingleton(() => SoundProviderPreferencesRepository());
    getIt.registerLazySingleton(() => TaxiPathRepository());
    getIt.registerLazySingleton(() => VehicleRepository());
    getIt.registerLazySingleton(() => ZoneIntroMusicRepository());
    getIt.registerLazySingleton(() => ZoneMusicRepository());
  }
}
