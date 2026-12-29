import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:signals/signals.dart';

class MoreReadViewModel {
  final ReadonlySignal<List<FeatureEntity>> _features;
  final _query = signal('');
  final selectedCategory = signal<String?>(null);
  final searchController = StringFieldController();

  late final filteredModules = computed(() => filtered(FoxyTexts.chinese));
  MoreReadViewModel(this._features);

  void dispose() {
    filteredModules.dispose();
    searchController.dispose();
  }

  List<FeatureEntity> filtered(FoxyTexts texts) {
    final features = _features.value;
    final query = _query.value;
    final category = selectedCategory.value;
    if (query.isEmpty && category == null) return features;
    return features.where((module) {
      if (category != null && module.category != category) return false;
      return query.isEmpty ||
          module.displayName(texts).toLowerCase().contains(query) ||
          module.displayDescription(texts).toLowerCase().contains(query);
    }).toList();
  }

  void reset() {
    searchController.init('');
    _query.value = '';
    selectedCategory.value = null;
  }

  void search() =>
      _query.value = searchController.collect().trim().toLowerCase();

  void setCategory(String? category) => selectedCategory.value = category;
}
