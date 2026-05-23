class IdentityAttributeDerivedPreview {
  const IdentityAttributeDerivedPreview({
    required this.primaryCurrent,
    required this.primaryProjected,
    this.secondaryCurrent,
    this.secondaryProjected,
    this.note,
  });

  final String primaryCurrent;
  final String primaryProjected;
  final String? secondaryCurrent;
  final String? secondaryProjected;
  final String? note;
}
