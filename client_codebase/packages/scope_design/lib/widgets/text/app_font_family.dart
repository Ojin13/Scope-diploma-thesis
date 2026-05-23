// Font family options for AppText. Add entries here when you register
// a new custom font in pubspec.yaml. A null fontFamily means the theme default.
enum AppFontFamily {
  defaultFont,

  // Pixel-art display font.
  eightBitDragon;

  String? get fontFamily => switch (this) {
    AppFontFamily.defaultFont => null,
    AppFontFamily.eightBitDragon => 'EightBitDragon',
  };
}
