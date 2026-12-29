import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class FeatureStateViewModel {
  final FeatureRepository _repository;

  final initialized = signal(false);
  final loading = signal(false);
  final errorMessage = signal<FoxyMessage?>(null);
  final allFeatures = signal<List<FeatureEntity>>([]);

  late final pinnedFeatures = computed(
    () => allFeatures.value.where((feature) => feature.isPinned).toList(),
  );

  late final favoriteFeatures = computed(
    () => allFeatures.value.where((feature) => feature.isFavorite).toList(),
  );

  FeatureStateViewModel({FeatureRepository? repository})
    : _repository = repository ?? GetIt.instance.get<FeatureRepository>();

  Future<void> initSignals() async {
    if (initialized.value) return;
    await refresh();
    initialized.value = true;
  }

  Future<void> refresh() async {
    if (loading.value) return;
    loading.value = true;
    errorMessage.value = null;
    try {
      allFeatures.value = await _repository.getFeatures();
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  void replaceFeatures(List<FeatureEntity> features) {
    allFeatures.value = List.unmodifiable(features);
    initialized.value = true;
    errorMessage.value = null;
  }

  void resetSession() {
    allFeatures.value = const [];
    initialized.value = false;
    loading.value = false;
    errorMessage.value = null;
  }

  Future<void> toggleFavorite(RouterMenu menu) async {
    final features = allFeatures.value;
    final index = features.indexWhere((feature) => feature.menu == menu);
    if (index == -1) {
      throw RecordNotFoundException('feature module not found: ${menu.name}');
    }

    final nextValue = !features[index].isFavorite;
    errorMessage.value = null;
    try {
      await _repository.updateFavorite(menu, nextValue);
      // Re-read the latest snapshot before writing back: with concurrent
      // toggles, rebuilding from a pre-await snapshot would let the later
      // write overwrite the earlier one's local flip (UI vs DB mismatch).
      final latest = allFeatures.value;
      final latestIndex = latest.indexWhere((feature) => feature.menu == menu);
      if (latestIndex == -1) return;
      final nextFeatures = [...latest];
      nextFeatures[latestIndex] = latest[latestIndex].copyWith(
        isFavorite: nextValue,
      );
      allFeatures.value = nextFeatures;
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    }
  }

  Future<void> togglePinned(RouterMenu menu) async {
    final features = allFeatures.value;
    final index = features.indexWhere((feature) => feature.menu == menu);
    if (index == -1) {
      throw RecordNotFoundException('feature module not found: ${menu.name}');
    }

    final nextValue = !features[index].isPinned;
    errorMessage.value = null;
    try {
      await _repository.updatePinned(menu, nextValue);
      // Same as toggleFavorite: re-read the latest snapshot before writing
      // back to avoid concurrent overwrites of the local flip.
      final latest = allFeatures.value;
      final latestIndex = latest.indexWhere((feature) => feature.menu == menu);
      if (latestIndex == -1) return;
      final nextFeatures = [...latest];
      nextFeatures[latestIndex] = latest[latestIndex].copyWith(
        isPinned: nextValue,
      );
      allFeatures.value = nextFeatures;
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    }
  }
}
