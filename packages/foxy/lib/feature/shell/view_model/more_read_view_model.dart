import 'dart:async';

import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:signals/signals.dart';

class MoreReadViewModel with FieldControllerMixin {
  final filteredModules = signal<List<FeatureEntity>>([]);
  final selectedCategory = signal<String?>(null);
  final loading = signal(false);
  final errorMessage = signal<String?>(null);

  late final searchController = registerController(StringFieldController());

  List<FeatureEntity> _source = const [];
  int _refreshToken = 0;
  bool _listenersWired = false;

  void dispose() {
    _refreshToken++;
    if (_listenersWired) {
      searchController.removeListener(search);
      _listenersWired = false;
    }
    disposeControllers();
  }

  Future<void> initSignals() async {
    if (!_listenersWired) {
      searchController.addListener(search);
      _listenersWired = true;
    }
    await _refresh();
  }

  Future<void> refresh() => _refresh();

  void reset() {
    searchController.init('');
    selectedCategory.value = null;
    unawaited(_refresh());
  }

  void search() {
    unawaited(_refresh());
  }

  void setCategory(String? category) {
    if (selectedCategory.value == category) return;
    selectedCategory.value = category;
    unawaited(_refresh());
  }

  void setFeatures(List<FeatureEntity> features) {
    _source = List.unmodifiable(features);
    unawaited(_refresh());
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    loading.value = true;
    errorMessage.value = null;
    final query = searchController.collect().trim().toLowerCase();
    final category = selectedCategory.value;
    try {
      final result = _source.where((module) {
        if (category != null && module.category != category) return false;
        if (query.isEmpty) return true;
        return module.name.toLowerCase().contains(query) ||
            module.description.toLowerCase().contains(query);
      }).toList();
      if (token != _refreshToken) return;
      filteredModules.value = result;
    } catch (error) {
      if (token == _refreshToken) {
        errorMessage.value = FoxyExceptions.message(error);
      }
      rethrow;
    } finally {
      if (token == _refreshToken) loading.value = false;
    }
  }
}
