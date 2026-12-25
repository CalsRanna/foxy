import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:signals/signals.dart';

class MoreReadViewModel {
  final ReadonlySignal<List<FeatureEntity>> _features;
  final _query = signal('');
  final selectedCategory = signal<String?>(null);
  final searchController = StringFieldController();

  late final filteredModules = computed(() {
    final features = _features.value;
    final query = _query.value;
    final category = selectedCategory.value;
    if (query.isEmpty && category == null) return features;
    return features.where((module) {
      if (category != null && module.category != category) return false;
      return query.isEmpty ||
          module.name.toLowerCase().contains(query) ||
          module.description.toLowerCase().contains(query);
    }).toList();
  });

  MoreReadViewModel(this._features);

  void dispose() {
    filteredModules.dispose();
    searchController.dispose();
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
