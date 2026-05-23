import 'dart:typed_data';

import 'package:scope/features/habits/domain/models/habit.dart';

class PublishHabitDto {
  PublishHabitDto({
    required this.habit,
    required this.imageData,
    required this.contentType,
  });
  final Habit habit;
  final Uint8List imageData;
  final String contentType;
}
