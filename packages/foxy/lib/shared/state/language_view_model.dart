import 'package:foxy/shared/l10n/language_pack.dart';
import 'package:foxy/shared/l10n/language_pack_store.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:signals/signals.dart';

/// The preference stores an edition, not a locale. The system choice remains
/// unset so it can follow changes to the desktop language.
class LanguageViewModel {
  static const _key = 'interface_language';
  static const zh = 'official:zh-CN';
  static const en = 'official:en-US';

  final selected = signal<String?>(null);
  final installed = signal<Map<String, LanguagePack>>(const {});
  final loading = signal(false);
  final saving = signal(false);

  final _store = LanguagePackStore();
  Future<void>? _loadingFuture;

  FoxyTexts? get active {
    final id = selected.value;
    if (id == zh) return FoxyTexts.chinese;
    if (id == en) return FoxyTexts.english;
    return installed.value[id]?.texts;
  }

  FoxyTexts current(String systemLanguage) =>
      active ?? systemTexts(systemLanguage);

  Future<void> loadInstalled(ConfigUtil config) {
    final pending = _loadingFuture;
    if (pending != null) return pending;
    final future = _scanInstalled(config);
    _loadingFuture = future;
    return future.whenComplete(() {
      if (identical(_loadingFuture, future)) _loadingFuture = null;
    });
  }

  /// Removes an installed community edition from disk. The active selection
  /// falls back to the system choice when the removed pack was in use.
  Future<void> remove(ConfigUtil config, String id) async {
    if (saving.peek()) return;
    await _loadingFuture;
    if (!installed.peek().containsKey(id)) throw ArgumentError.value(id);
    saving.value = true;
    try {
      await _store.remove(config.configPath, id);
      final remaining = Map<String, LanguagePack>.of(installed.peek())
        ..remove(id);
      installed.value = Map.unmodifiable(remaining);
      if (selected.peek() == id) {
        await config.update({_key: null});
        selected.value = null;
      }
    } finally {
      saving.value = false;
    }
  }

  void restore(Map<String, dynamic> values) {
    final preference = values[_key];
    selected.value =
        preference is String &&
            (preference == zh ||
                preference == en ||
                installed.peek().containsKey(preference))
        ? preference
        : null;
  }

  /// Restores the saved preference at startup without scanning unrelated packs.
  Future<void> restoreActive(
    ConfigUtil config,
    Map<String, dynamic> values,
  ) async {
    final preference = values[_key];
    if (preference is String &&
        preference != zh &&
        preference != en &&
        !installed.peek().containsKey(preference)) {
      final pack = await _store.read(config.configPath, preference);
      if (pack != null) {
        installed.value = Map.unmodifiable({
          ...installed.peek(),
          pack.id: pack,
        });
      }
    }
    restore(values);
  }

  Future<void> select(
    ConfigUtil config,
    String? id, {
    LanguagePack? install,
  }) async {
    if (saving.peek()) return;
    if (install != null && install.id != id) throw ArgumentError.value(id);
    if (install != null) await _loadingFuture;
    if (install == null &&
        id != null &&
        id != zh &&
        id != en &&
        !installed.peek().containsKey(id)) {
      throw ArgumentError.value(id);
    }
    saving.value = true;
    try {
      if (install != null) {
        await _store.install(config.configPath, install);
        installed.value = Map.unmodifiable({
          ...installed.peek(),
          install.id: install,
        });
      }
      if (id != selected.peek()) {
        await config.update({_key: id});
        selected.value = id;
      }
    } finally {
      saving.value = false;
    }
  }

  Future<void> _scanInstalled(ConfigUtil config) async {
    final scan = _store.scan(config.configPath);
    final Map<String, LanguagePack> packs;
    if (scan is Future<Map<String, LanguagePack>>) {
      loading.value = true;
      try {
        packs = await scan;
      } finally {
        loading.value = false;
      }
    } else {
      packs = scan;
    }
    if (packs.isNotEmpty || installed.peek().isNotEmpty) {
      installed.value = packs;
    }
    final currentId = selected.peek();
    if (currentId != null &&
        currentId != zh &&
        currentId != en &&
        !packs.containsKey(currentId)) {
      selected.value = null;
    }
  }

  static FoxyTexts systemTexts(String language) =>
      language == 'zh' ? FoxyTexts.chinese : FoxyTexts.english;
}
