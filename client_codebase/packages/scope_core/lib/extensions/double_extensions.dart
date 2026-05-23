import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

extension DoubleX on double {
  // Whole numbers come out as integer strings. Decimals get up to two
  // places with trailing zeros trimmed.
  String toDisplayString() {
    if (this % 1 == 0) {
      return toInt().toString();
    }

    final formatted = toStringAsFixed(2);
    return formatted.replaceAll(RegExp(r'\.?0+$'), '');
  }

  String toDisplayStringWithUnit(
    String unitName, {
    required bool showUnit,
    required String unitId,
  }) {
    final formattedValue = toDisplayString();

    if (showUnit) {
      return '$formattedValue ${unitId == DefaultDbData.unitTimesId ? 'completion${this > 1 ? 's' : ''}' : unitName}';
    } else {
      return formattedValue;
    }
  }

  // Treats this as a count of seconds and formats it like
  // "1 hour, 2 minutes, 3 seconds". Zero parts are dropped unless the total
  // is zero, in which case "0 seconds" is returned.
  String toReadableSecondsDuration() {
    final totalSeconds = round();
    if (totalSeconds <= 0) {
      return '0 seconds';
    }

    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    final parts = <String>[];
    if (hours > 0) {
      parts.add('$hours ${hours == 1 ? 'hour' : 'hours'}');
    }
    if (minutes > 0) {
      parts.add('$minutes ${minutes == 1 ? 'minute' : 'minutes'}');
    }
    if (seconds > 0) {
      parts.add('$seconds ${seconds == 1 ? 'second' : 'seconds'}');
    }
    return parts.join(', ');
  }
}
