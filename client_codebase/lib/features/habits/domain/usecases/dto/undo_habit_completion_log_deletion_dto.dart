class UndoHabitCompletionLogDeletionDto {
  const UndoHabitCompletionLogDeletionDto({
    required this.logId,
    required this.isBadHabit,
  });

  final String logId;
  final bool isBadHabit;
}
