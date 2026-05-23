class TimelineEntry {
  const TimelineEntry({
    required this.id,
    required this.unitId,
  });

  // Stable identity for animation diffing. Format: "{unitId}:{occurrence}" where occurrence is
  // the nth time this unit appears in the preview (0-indexed). Allows the UI to track which
  // entries persist, enter, or exit across timeline updates.
  final String id;

  final String unitId;
}
