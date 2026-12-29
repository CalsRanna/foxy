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
  final loading = signal(false);
  final saving = signal(false);

  final _fingerprints = <String, (int, int)>{};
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
      final directory = _directory(config);
      final file = File(p.join(directory.path, 'pack-$id.foxylang'));
      if (await file.exists()) await file.delete();
      _fingerprints.remove(id);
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
    if (preference is! String) {
      selected.value = null;
      return;
    }
    if (preference == zh || preference == en) {
      selected.value = preference;
      return;
    }
    if (!LanguagePack.isValidId(preference)) {
      selected.value = null;
      return;
    }
    if (installed.peek().containsKey(preference)) {
      selected.value = preference;
      return;
    }
    final file = File(
      p.join(_directory(config).path, 'pack-$preference.foxylang'),
    );
    try {
      if (!await file.exists()) {
        selected.value = null;
        return;
      }
      final stat = await file.stat();
      final pack = await LanguagePack.readAsync(file);
      if (pack.id != preference) {
        LoggerUtil.instance.w(
          'Ignoring mismatched translation pack id: ${pack.id}',
        );
        selected.value = null;
        return;
      }
      _fingerprints[pack.id] = (
        stat.modified.millisecondsSinceEpoch,
        stat.size,
      );
      installed.value = Map.unmodifiable({...installed.peek(), pack.id: pack});
      selected.value = preference;
    } on Object catch (error) {
      LoggerUtil.instance.w('Ignoring unreadable translation: $error');
      selected.value = null;
    }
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
        final directory = await _directory(config).create(recursive: true);
        final path = p.join(directory.path, 'pack-${install.id}.foxylang');
        final temp = File('$path.tmp');
        await temp.writeAsBytes(install.export(), flush: true);
        await temp.rename(path);
        final stat = await File(path).stat();
        _fingerprints[install.id] = (
          stat.modified.millisecondsSinceEpoch,
          stat.size,
        );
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
    final previous = installed.peek();
    final packs = <String, LanguagePack>{};
    final nextFingerprints = <String, (int, int)>{};
    final pending = <(File, String, (int, int))>[];
    final dir = _directory(config);
    try {
      if (dir.existsSync()) {
        for (final entry in dir.listSync(followLinks: false)) {
          if (entry is! File || !entry.path.endsWith('.foxylang')) continue;
          final name = p.basename(entry.path);
          if (!name.startsWith('pack-')) continue;
          final expectedId = name.substring(5, name.length - 9);
          if (!LanguagePack.isValidId(expectedId)) continue;
          try {
            final stat = entry.statSync();
            final fingerprint = (
              stat.modified.millisecondsSinceEpoch,
              stat.size,
            );
            final cached = previous[expectedId];
            if (cached != null && _fingerprints[expectedId] == fingerprint) {
              packs[expectedId] = cached;
              nextFingerprints[expectedId] = fingerprint;
            } else {
              pending.add((entry, expectedId, fingerprint));
            }
          } on FileSystemException catch (error) {
            LoggerUtil.instance.w('Ignoring unreadable translation: $error');
          }
        }
      }
    } on FileSystemException catch (error) {
      LoggerUtil.instance.w('Cannot list language packs: $error');
    }

    if (pending.isNotEmpty) {
      loading.value = true;
      try {
        for (final (entry, expectedId, fingerprint) in pending) {
          try {
            final pack = await LanguagePack.readAsync(entry);
            if (pack.id == expectedId) {
              packs[pack.id] = pack;
              nextFingerprints[pack.id] = fingerprint;
            }
          } on Object catch (error) {
            LoggerUtil.instance.w('Ignoring unreadable translation: $error');
          }
        }
      } finally {
        loading.value = false;
      }
    }

    _fingerprints
      ..clear()
      ..addAll(nextFingerprints);
    if (packs.isNotEmpty || previous.isNotEmpty) {
      installed.value = Map.unmodifiable(packs);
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
  static Directory _directory(ConfigUtil config) =>
      Directory(p.join(p.dirname(config.configPath), 'languages'));
}
