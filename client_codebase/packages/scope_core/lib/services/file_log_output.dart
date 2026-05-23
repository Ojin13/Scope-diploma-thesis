import 'dart:async';
import 'dart:io';

import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart';

// Writes log entries to scope_YYYY-MM-DD.log in the Application Support
// logs folder. Buffers writes, flushes periodically or immediately on
// errors. Files older than 3 days get cleaned up on init.
class FileLogOutput extends LogOutput {
  FileLogOutput._();

  Directory? _logDirectory;
  final List<String> _buffer = [];
  Timer? _flushTimer;
  bool _isFlushing = false;

  static const _maxBufferSize = 100;
  static const _flushInterval = Duration(seconds: 5);
  static const _maxLogAgeDays = 3;

  // 500KB max returned by readRecentLogs.
  static const int _maxReadBytes = 500 * 1024;

  // 5MB per day cap. Writes are dropped once reached.
  static const int _maxFileSizeBytes = 5 * 1024 * 1024;

  static Future<FileLogOutput> create() async {
    final instance = FileLogOutput._();
    await instance._init();
    return instance;
  }

  Future<void> _init() async {
    final appSupportDir = await getApplicationSupportDirectory();
    _logDirectory = Directory('${appSupportDir.path}/logs');
    await _logDirectory!.create(recursive: true);
    await _deleteOldFiles();
  }

  @override
  void output(OutputEvent event) {
    if (_logDirectory == null) return;

    for (final line in event.lines) {
      if (line.isEmpty) continue;
      _buffer.add(line);
    }

    if (event.level.index >= Level.error.index ||
        _buffer.length >= _maxBufferSize) {
      _scheduleFlush(immediate: true);
    } else {
      _scheduleFlush();
    }
  }

  void _scheduleFlush({bool immediate = false}) {
    if (immediate) {
      _flushTimer?.cancel();
      unawaited(_flush());
    } else {
      _flushTimer?.cancel();
      _flushTimer = Timer(_flushInterval, () => unawaited(_flush()));
    }
  }

  Future<void> _flush() async {
    if (_buffer.isEmpty || _isFlushing || _logDirectory == null) return;

    _isFlushing = true;
    try {
      final today = DateTime.now().toIso8601String().substring(0, 10);
      final file = File('${_logDirectory!.path}/scope_$today.log');

      if (file.existsSync() && file.lengthSync() >= _maxFileSizeBytes) {
        // Drop the buffer so memory does not grow unbounded.
        _buffer.clear();
        return;
      }

      final lines = List<String>.from(_buffer);
      _buffer.clear();

      await file.writeAsString(
        '${lines.join('\n')}\n',
        mode: FileMode.append,
      );
    } on Exception catch (_) {
      // Swallow: logging must never crash the app.
    } finally {
      _isFlushing = false;
    }
  }

  // Concatenates the last 3 days of logs, capped at 500KB.
  Future<String> readRecentLogs() async {
    if (_logDirectory == null) return '';

    await _flush();

    try {
      final cutoff = DateTime.now().subtract(
        const Duration(days: _maxLogAgeDays),
      );
      final logFiles =
          _logDirectory!
              .listSync()
              .whereType<File>()
              .where((f) => f.path.endsWith('.log'))
              .toList()
            // Newest first so the byte budget is spent on recent logs.
            ..sort((a, b) => b.path.compareTo(a.path));

      final chunks = <String>[];
      var totalBytes = 0;

      for (final file in logFiles) {
        final dateStr = _extractDateFromFilename(file);
        if (dateStr == null) continue;

        final fileDate = DateTime.tryParse(dateStr);
        if (fileDate == null || fileDate.isBefore(cutoff)) continue;

        final content = await file.readAsString();
        final header = '\n=== $dateStr ===\n';
        final contentBytes = content.length + header.length;

        if (totalBytes + contentBytes > _maxReadBytes) {
          // Take only the tail of this older file.
          final remaining = _maxReadBytes - totalBytes - header.length;
          if (remaining > 0) {
            chunks.add(
              '$header${content.substring(content.length - remaining)}',
            );
          }
          break;
        }

        chunks.add('$header$content');
        totalBytes += contentBytes;
      }

      // Reverse so output is oldest to newest.
      return chunks.reversed.join().trimLeft();
    } on Exception catch (_) {
      return '';
    }
  }

  Future<void> _deleteOldFiles() async {
    if (_logDirectory == null) return;

    try {
      final cutoff = DateTime.now().subtract(
        const Duration(days: _maxLogAgeDays),
      );

      final files = _logDirectory!.listSync().whereType<File>();
      for (final file in files) {
        if (!file.path.endsWith('.log')) continue;

        final dateStr = _extractDateFromFilename(file);
        if (dateStr == null) continue;

        final fileDate = DateTime.tryParse(dateStr);
        if (fileDate != null && fileDate.isBefore(cutoff)) {
          await file.delete();
        }
      }
    } on Exception catch (_) {
      // Cleanup is best-effort.
    }
  }

  String? _extractDateFromFilename(File file) {
    final name = file.uri.pathSegments.last;
    final match = RegExp(r'scope_(\d{4}-\d{2}-\d{2})\.log').firstMatch(name);
    return match?.group(1);
  }

  @override
  Future<void> destroy() async {
    _flushTimer?.cancel();
    await _flush();
    await super.destroy();
  }
}
