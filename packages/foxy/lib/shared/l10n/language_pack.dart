import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:yaml/yaml.dart';

/// A community edition is addressed by its own ID, independently of locale.
final class LanguagePack {
  static const maxBytes = 4 * 1024 * 1024;
  static const _manifest = 'manifest.yaml';
  static final _id = RegExp(r'^[a-z0-9][a-z0-9_-]{0,63}$');
  static final _locale = RegExp(r'^[a-z]{2,3}(-[A-Za-z0-9]{2,8}){0,2}$');
  static final _path = RegExp(r'^([a-z][a-z0-9_]*/)*([a-z][a-z0-9_]*\.yaml)?$');

  final String id;
  final String name;
  final FoxyTexts texts;
  final LanguageReport report;
  final Uint8List _bytes;

  LanguagePack._(this.id, this.name, LanguageEdition edition, this._bytes)
    : texts = edition.texts,
      report = edition.report;

  Uint8List export() => Uint8List.fromList(_bytes);

  static LanguagePack decode(Uint8List bytes) {
    if (bytes.length > maxBytes) throw const FormatException('Pack too large');
    try {
      final directory = ZipDirectory()..read(InputMemoryStream(bytes));
      if (directory.fileHeaders.length > 256) {
        throw const FormatException('Too many files');
      }
      final files = <String, String>{};
      var total = 0;
      for (final header in directory.fileHeaders) {
        final path = header.filename;
        total += header.uncompressedSize;
        if (total > maxBytes) {
          throw FormatException('Invalid pack entry: $path');
        }
        if (_isIgnoredEntry(path)) continue;
        final file = header.file!;
        if (path.isEmpty ||
            !_path.hasMatch(path) ||
            path != file.filename ||
            files.containsKey(path) ||
            (header.externalFileAttributes >> 16) & 0xf000 == 0xa000 ||
            header.generalPurposeBitFlag & 1 != 0 ||
            !{0, 8}.contains(header.compressionMethod)) {
          throw FormatException('Invalid pack entry: $path');
        }
        if (path.endsWith('/')) continue;
        final output = OutputMemoryStream();
        file.decompress(output);
        final content = output.getBytes();
        if (content.length != header.uncompressedSize ||
            getCrc32(content) != header.crc32) {
          throw FormatException('Corrupt pack entry: $path');
        }
        files[path] = utf8.decode(content);
      }
      final metadata = loadYaml(files.remove(_manifest) ?? '');
      if (metadata is! YamlMap || metadata['format'] != 1) {
        throw const FormatException('Invalid manifest');
      }
      final id = metadata['id'];
      final label = metadata['name'];
      final locale = metadata['locale'];
      final fallbackName = metadata['fallback'];
      if (id is! String ||
          !_id.hasMatch(id) ||
          label is! String ||
          label.trim().isEmpty ||
          label.length > 80 ||
          label.contains(RegExp(r'[\x00-\x1f]')) ||
          locale is! String ||
          !_locale.hasMatch(locale)) {
        throw const FormatException('Invalid pack identity');
      }
      final fallback = switch (fallbackName) {
        null || 'zh-CN' => FoxyTexts.chinese,
        'en-US' => FoxyTexts.english,
        _ => throw const FormatException('Invalid pack fallback'),
      };
      final edition = LanguageEdition.community(
        locale,
        files,
        fallback: fallback,
      );
      if (edition.report.translated == 0) {
        throw const FormatException('No usable translations');
      }
      return LanguagePack._(
        id,
        label.trim(),
        edition,
        Uint8List.fromList(bytes),
      );
    } on FormatException {
      rethrow;
    } on Object catch (error) {
      throw FormatException('Invalid language pack: $error');
    }
  }

  static bool isValidId(String id) => _id.hasMatch(id);

  static Future<LanguagePack> read(File file) async {
    if (await file.length() > maxBytes) {
      throw const FormatException('Pack too large');
    }
    return decode(await file.readAsBytes());
  }

  static Future<LanguagePack> readAsync(File file) async {
    if (await file.length() > maxBytes) {
      throw const FormatException('Pack too large');
    }
    final bytes = await file.readAsBytes();
    return Isolate.run(() => decode(bytes));
  }

  /// Emit translator-facing placeholders, never the typed base syntax.
  static Uint8List template({bool chinese = false}) {
    final archive = Archive();
    final locale = chinese ? 'zh-CN' : 'en-US';
    archive.add(
      ArchiveFile.string(
        _manifest,
        'format: 1\nid: my-translation\nlocale: $locale\nname: "My translation"\nfallback: zh-CN\n',
      ),
    );
    final template = chinese
        ? LanguageTemplate.chinese
        : LanguageTemplate.english;
    final files = template.catalogFiles();
    void emit(Map<Object?, Object?> map, String indent, StringBuffer out) {
      for (final e in map.entries) {
        final value = e.value;
        final key = int.tryParse('${e.key}') == null
            ? e.key
            : jsonEncode(e.key);
        if (value is Map) {
          out.writeln('$indent$key:');
          emit(value.cast<Object?, Object?>(), '$indent  ', out);
        } else {
          out.writeln('$indent$key: ${jsonEncode(value)}');
        }
      }
    }

    for (final file in files.entries) {
      final out = StringBuffer();
      emit(file.value, '', out);
      archive.add(ArchiveFile.string(file.key, out.toString()));
    }
    return ZipEncoder().encodeBytes(archive);
  }

  /// Archive metadata written by Finder and other desktop archivers.
  static bool _isIgnoredEntry(String path) {
    final segments = path.split('/');
    if (segments.first == '__MACOSX') return true;
    final name = segments.last;
    return name == '.DS_Store' ||
        name == 'Thumbs.db' ||
        name == 'desktop.ini' ||
        name.startsWith('._');
  }
}
