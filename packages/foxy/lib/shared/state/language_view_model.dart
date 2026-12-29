import 'dart:io';

import 'package:foxy/shared/l10n/language_pack.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:path/path.dart' as p;
import 'package:signals/signals.dart';

/// The preference stores an edition, not a locale. The system choice remains
/// unset so it can follow changes to the desktop language.
class LanguageViewModel {
  static const _key = 'interface_language';
  static const zh = 'official:zh-CN';
  static const en = 'official:en-US';

  final selected = signal<String?>(null);
  final installed = signal<Map<String, LanguagePack>>(const {});
  final saving = signal(false);

  FoxyTexts? get active {
    final id = selected.value;
    if (id == zh) return FoxyTexts.chinese;
    if (id == en) return FoxyTexts.english;
    return installed.value[id]?.texts;
  }

  FoxyTexts current(String systemLanguage) =>
      active ?? systemTexts(systemLanguage);

  Future<void> loadInstalled(ConfigUtil config) async {
    final packs = <String, LanguagePack>{};
    final dir = _directory(config);
    try {
      if (await dir.exists()) {
        await for (final entry in dir.list(followLinks: false)) {
          if (entry is! File || !entry.path.endsWith('.foxylang')) continue;
          try {
            final pack = await LanguagePack.read(entry);
            if (p.basename(entry.path) == 'pack-${pack.id}.foxylang') {
              packs[pack.id] = pack;
            }
          } on Object catch (error) {
            LoggerUtil.instance.w('Ignoring unreadable translation: $error');
          }
        }
      }
    } on FileSystemException catch (error) {
      LoggerUtil.instance.w('Cannot list language packs: $error');
    }
    installed.value = Map.unmodifiable(packs);
  }

  /// Removes an installed community edition from disk. The active selection
  /// falls back to the system choice when the removed pack was in use.
  Future<void> remove(ConfigUtil config, String id) async {
    if (saving.peek()) return;
    if (!installed.peek().containsKey(id)) throw ArgumentError.value(id);
    saving.value = true;
    try {
      final directory = _directory(config);
      final file = File(p.join(directory.path, 'pack-$id.foxylang'));
      if (await file.exists()) await file.delete();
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

  Future<void> select(
    ConfigUtil config,
    String? id, {
    LanguagePack? install,
  }) async {
    if (saving.peek()) return;
    if (install != null && install.id != id) throw ArgumentError.value(id);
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
        final directory = await _directory(config).create(recursive: true);
        final path = p.join(directory.path, 'pack-${install.id}.foxylang');
        final temp = File('$path.tmp');
        await temp.writeAsBytes(install.export(), flush: true);
        await temp.rename(path);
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

  static FoxyTexts systemTexts(String language) =>
      language == 'zh' ? FoxyTexts.chinese : FoxyTexts.english;
  static Directory _directory(ConfigUtil config) =>
      Directory(p.join(p.dirname(config.configPath), 'languages'));
}
