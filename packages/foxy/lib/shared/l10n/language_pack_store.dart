import 'dart:async';
import 'dart:io';

import 'package:foxy/shared/l10n/language_pack.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:path/path.dart' as p;

/// Installed editions live next to the app configuration. The cache belongs
/// to a single language manager and is keyed by the full file path.
final class LanguagePackStore {
  final _cache = <String, ({FileStat stat, LanguagePack pack})>{};

  Future<void> install(String configPath, LanguagePack pack) async {
    final file = _file(configPath, pack.id);
    await file.parent.create(recursive: true);
    final temp = File('${file.path}.tmp');
    await temp.writeAsBytes(pack.export(), flush: true);
    await temp.rename(file.path);
    _cache[file.path] = (stat: await file.stat(), pack: pack);
  }

  /// Startup reads only the selected edition, without listing the directory.
  Future<LanguagePack?> read(String configPath, String id) async {
    if (!LanguagePack.isValidId(id)) return null;
    final file = _file(configPath, id);
    try {
      if (!await file.exists()) return null;
      final stat = await file.stat();
      return _cached(file, stat) ?? await _decode(file, id, stat);
    } on FileSystemException catch (error) {
      LoggerUtil.instance.w('Ignoring unreadable translation: $error');
      return null;
    }
  }

  Future<void> remove(String configPath, String id) async {
    final file = _file(configPath, id);
    if (await file.exists()) await file.delete();
    _cache.remove(file.path);
  }

  /// A cache-only scan completes synchronously. Only changed archives need
  /// asynchronous decoding, so opening an unchanged list needs no loading UI.
  FutureOr<Map<String, LanguagePack>> scan(String configPath) {
    final directory = _directory(configPath);
    final unchanged = <String>{};
    final pending = <(File, String, FileStat)>[];
    try {
      if (directory.existsSync()) {
        for (final entry in directory.listSync(followLinks: false)) {
          if (entry is! File) continue;
          final name = p.basename(entry.path);
          if (!name.startsWith('pack-') || !name.endsWith('.foxylang')) {
            continue;
          }
          final id = p.basenameWithoutExtension(name).substring('pack-'.length);
          if (!LanguagePack.isValidId(id)) continue;
          try {
            final stat = entry.statSync();
            if (_cached(entry, stat) == null) {
              pending.add((entry, id, stat));
            } else {
              unchanged.add(entry.path);
            }
          } on FileSystemException catch (error) {
            LoggerUtil.instance.w('Ignoring unreadable translation: $error');
          }
        }
      }
    } on FileSystemException catch (error) {
      LoggerUtil.instance.w('Cannot list language packs: $error');
    }
    _cache.removeWhere((path, _) => !unchanged.contains(path));
    return pending.isEmpty ? _snapshot() : _readChanged(pending);
  }

  LanguagePack? _cached(File file, FileStat stat) {
    final cached = _cache[file.path];
    if (cached == null ||
        cached.stat.modified != stat.modified ||
        cached.stat.size != stat.size) {
      return null;
    }
    return cached.pack;
  }

  Future<LanguagePack?> _decode(File file, String id, FileStat stat) async {
    try {
      final pack = await LanguagePack.readAsync(file);
      if (pack.id != id) {
        LoggerUtil.instance.w(
          'Ignoring mismatched translation pack id: ${pack.id}',
        );
        return null;
      }
      _cache[file.path] = (stat: stat, pack: pack);
      return pack;
    } on Object catch (error) {
      LoggerUtil.instance.w('Ignoring unreadable translation: $error');
      return null;
    }
  }

  Future<Map<String, LanguagePack>> _readChanged(
    List<(File, String, FileStat)> pending,
  ) async {
    for (final (file, id, stat) in pending) {
      await _decode(file, id, stat);
    }
    return _snapshot();
  }

  Map<String, LanguagePack> _snapshot() => Map.unmodifiable({
    for (final entry in _cache.values) entry.pack.id: entry.pack,
  });

  static Directory _directory(String configPath) =>
      Directory(p.join(p.dirname(configPath), 'languages'));

  static File _file(String configPath, String id) {
    if (!LanguagePack.isValidId(id)) throw ArgumentError.value(id);
    return File(p.join(_directory(configPath).path, 'pack-$id.foxylang'));
  }
}
