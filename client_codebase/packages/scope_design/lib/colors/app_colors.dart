import 'package:flutter/material.dart';

AppColors lightCustomColors = const AppColors(
  primary: Color(0xFF3D8B2E),
  primaryDeep: Color(0xFF2E6B22),
  primaryTransparent: Color(0x3B5EB54B),
  primaryDark: Color(0xFF1F4717),
  secondary: Color(0xFF1F6F8B),
  secondaryDeep: Color(0xFF3F4C6B),
  secondaryTransparent: Color(0x3B5890D9),
  ternary: Color(0xFFB38F00),
  ternaryDeep: Color(0xFF7A6F1F),
  ternaryTransparent: Color(0x3BFFF278),
  error: Color(0xFFC81E1E),
  errorTransparent: Color(0x5CFF2727),
  errorLight: Color(0xFFE53935),
  textPrimary: Color(0xFF111111),
  textLight: Color(0xFF606060),
  textDark: Color(0xFF2A2A2A),
  backgroundColor: Color(0xFFFFFFFF),
  container: Color(0xFFE2E5EA),
  containerDark: Color(0xFFCFD3DA),
  containerHeader: Color(0xFFD8DCE2),
  containerDecoration: Color(0xFFA8AEB8),
  inputColor: Color(0xFFEDEFF3),
  checkboxColor: Color(0xFFB4B9C2),
  transparent: Color(0x00000000),
  progressRed: Color(0xFFB81E1E),
  progressOrange: Color(0xFFD97700),
  progressYellow: Color(0xFFE5C400),
  progressGreen: Color(0xFF3D8B2E),
  legendaryItem: Color(0xFF6A1FCC),
  black: Color(0xFF000000),
  white: Color(0xFFFFFFFF),
);

AppColors darkCustomColors = const AppColors(
  primary: Color(0xFF5EB54B),
  primaryDeep: Color(0xFF418532),
  primaryTransparent: Color(0x3B5EB54B),
  primaryDark: Color(0xFF31522C),
  secondary: Color(0xFFB9F1FF),
  secondaryDeep: Color(0xFF576282),
  secondaryTransparent: Color(0x3B5890D9),
  ternary: Color(0xFFFFF278),
  ternaryDeep: Color(0xFFB5AC4B),
  ternaryTransparent: Color(0x3BFFF278),
  error: Color(0xFFCD2E2E),
  errorTransparent: Color(0x5CFF2727),
  errorLight: Color(0xFFFF3B3B),
  textPrimary: Color(0xFFFFFFFF),
  textLight: Color(0xFFAAAAAA),
  textDark: Color(0xFF696969),
  backgroundColor: Color(0xFF131419),
  container: Color(0xFF232323),
  containerDark: Color(0xFF212126),
  containerHeader: Color(0xFF1B1B20),
  containerDecoration: Color(0xFF484848),
  inputColor: Color(0xFF151515),
  checkboxColor: Color(0xFF323232),
  transparent: Color(0x00000000),
  progressRed: Color(0xFFCD2E2E),
  progressOrange: Color(0xFFFFA500),
  progressYellow: Color(0xFFFFF278),
  progressGreen: Color(0xFF5EB54B),
  legendaryItem: Color(0xFF892FFF),
  black: Color(0xFF090909),
  white: Color(0xFFFFFFFF),
);

// TODO(dev): Add disabled color

enum AppColorType {
  primary,
  primaryDeep,
  primaryTransparent,
  primaryDark,
  secondary,
  secondaryDeep,
  secondaryTransparent,
  ternary,
  ternaryDeep,
  ternaryTransparent,
  error,
  errorTransparent,
  errorLight,
  textPrimary,
  textLight,
  textDark,
  backgroundColor,
  container,
  containerDark,
  containerHeader,
  containerDecoration,
  inputColor,
  checkboxColor,
  transparent,
  progressRed,
  progressOrange,
  progressYellow,
  progressGreen,
  legendaryItem,
  black,
  white,
}

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.primaryDeep,
    required this.primaryTransparent,
    required this.primaryDark,
    required this.secondary,
    required this.secondaryDeep,
    required this.secondaryTransparent,
    required this.ternary,
    required this.ternaryDeep,
    required this.ternaryTransparent,
    required this.error,
    required this.errorTransparent,
    required this.errorLight,
    required this.textPrimary,
    required this.textLight,
    required this.textDark,
    required this.backgroundColor,
    required this.container,
    required this.containerDark,
    required this.containerHeader,
    required this.containerDecoration,
    required this.inputColor,
    required this.checkboxColor,
    required this.transparent,
    required this.progressRed,
    required this.progressOrange,
    required this.progressYellow,
    required this.progressGreen,
    required this.legendaryItem,
    required this.black,
    required this.white,
  });

  final Color primary;
  final Color primaryDeep;
  final Color primaryTransparent;
  final Color primaryDark;

  final Color secondary;
  final Color secondaryDeep;
  final Color secondaryTransparent;

  final Color ternary;
  final Color ternaryDeep;
  final Color ternaryTransparent;

  final Color error;
  final Color errorTransparent;
  final Color errorLight;

  final Color textPrimary;
  final Color textLight;
  final Color textDark;

  final Color backgroundColor;
  final Color container;
  final Color containerDark;
  final Color containerHeader;
  final Color containerDecoration;

  final Color inputColor;
  final Color checkboxColor;

  final Color transparent;

  final Color progressRed;
  final Color progressOrange;
  final Color progressYellow;
  final Color progressGreen;

  final Color legendaryItem;

  final Color black;
  final Color white;

  Color getColor(AppColorType type) {
    switch (type) {
      case AppColorType.primary:
        return primary;
      case AppColorType.primaryDeep:
        return primaryDeep;
      case AppColorType.primaryTransparent:
        return primaryTransparent;
      case AppColorType.primaryDark:
        return primaryDark;
      case AppColorType.secondary:
        return secondary;
      case AppColorType.secondaryDeep:
        return secondaryDeep;
      case AppColorType.secondaryTransparent:
        return secondaryTransparent;
      case AppColorType.ternary:
        return ternary;
      case AppColorType.ternaryDeep:
        return ternaryDeep;
      case AppColorType.ternaryTransparent:
        return ternaryTransparent;
      case AppColorType.error:
        return error;
      case AppColorType.errorTransparent:
        return errorTransparent;
      case AppColorType.errorLight:
        return errorLight;
      case AppColorType.textPrimary:
        return textPrimary;
      case AppColorType.textLight:
        return textLight;
      case AppColorType.textDark:
        return textDark;
      case AppColorType.backgroundColor:
        return backgroundColor;
      case AppColorType.container:
        return container;
      case AppColorType.containerDark:
        return containerDark;
      case AppColorType.containerHeader:
        return containerHeader;
      case AppColorType.containerDecoration:
        return containerDecoration;
      case AppColorType.inputColor:
        return inputColor;
      case AppColorType.checkboxColor:
        return checkboxColor;
      case AppColorType.transparent:
        return transparent;
      case AppColorType.progressRed:
        return progressRed;
      case AppColorType.progressOrange:
        return progressOrange;
      case AppColorType.progressYellow:
        return progressYellow;
      case AppColorType.progressGreen:
        return progressGreen;
      case AppColorType.legendaryItem:
        return legendaryItem;
      case AppColorType.black:
        return black;
      case AppColorType.white:
        return white;
    }
  }

  @override
  AppColors copyWith({
    Color? primary,
    Color? primaryDeep,
    Color? primaryTransparent,
    Color? primaryDark,
    Color? secondary,
    Color? secondaryDeep,
    Color? secondaryTransparent,
    Color? ternary,
    Color? ternaryDeep,
    Color? ternaryTransparent,
    Color? error,
    Color? errorTransparent,
    Color? errorLight,
    Color? textPrimary,
    Color? textLight,
    Color? textDark,
    Color? backgroundColor,
    Color? container,
    Color? containerDark,
    Color? containerHeader,
    Color? containerDecoration,
    Color? inputColor,
    Color? checkboxColor,
    Color? transparent,
    Color? progressRed,
    Color? progressOrange,
    Color? progressYellow,
    Color? progressGreen,
    Color? legendaryItem,
    Color? black,
    Color? white,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      primaryDeep: primaryDeep ?? this.primaryDeep,
      primaryTransparent: primaryTransparent ?? this.primaryTransparent,
      primaryDark: primaryDark ?? this.primaryDark,
      secondary: secondary ?? this.secondary,
      secondaryDeep: secondaryDeep ?? this.secondaryDeep,
      secondaryTransparent: secondaryTransparent ?? this.secondaryTransparent,
      ternary: ternary ?? this.ternary,
      ternaryDeep: ternaryDeep ?? this.ternaryDeep,
      ternaryTransparent: ternaryTransparent ?? this.ternaryTransparent,
      error: error ?? this.error,
      errorTransparent: errorTransparent ?? this.errorTransparent,
      errorLight: errorLight ?? this.errorLight,
      textPrimary: textPrimary ?? this.textPrimary,
      textLight: textLight ?? this.textLight,
      textDark: textDark ?? this.textDark,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      container: container ?? this.container,
      containerDark: containerDark ?? this.containerDark,
      containerHeader: containerHeader ?? this.containerHeader,
      containerDecoration: containerDecoration ?? this.containerDecoration,
      inputColor: inputColor ?? this.inputColor,
      checkboxColor: checkboxColor ?? this.checkboxColor,
      transparent: transparent ?? this.transparent,
      progressRed: progressRed ?? this.progressRed,
      progressOrange: progressOrange ?? this.progressOrange,
      progressYellow: progressYellow ?? this.progressYellow,
      progressGreen: progressGreen ?? this.progressGreen,
      legendaryItem: legendaryItem ?? this.legendaryItem,
      black: black ?? this.black,
      white: white ?? this.white,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }

    return AppColors(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primaryDeep: Color.lerp(primaryDeep, other.primaryDeep, t) ?? primaryDeep,
      primaryTransparent:
          Color.lerp(primaryTransparent, other.primaryTransparent, t) ??
          primaryTransparent,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t) ?? primaryDark,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      secondaryDeep:
          Color.lerp(secondaryDeep, other.secondaryDeep, t) ?? secondaryDeep,
      secondaryTransparent:
          Color.lerp(secondaryTransparent, other.secondaryTransparent, t) ??
          secondaryTransparent,
      ternary: Color.lerp(ternary, other.ternary, t) ?? ternary,
      ternaryDeep: Color.lerp(ternaryDeep, other.ternaryDeep, t) ?? ternaryDeep,
      ternaryTransparent:
          Color.lerp(ternaryTransparent, other.ternaryTransparent, t) ??
          ternaryTransparent,
      error: Color.lerp(error, other.error, t) ?? error,
      errorTransparent:
          Color.lerp(errorTransparent, other.errorTransparent, t) ??
          errorTransparent,
      errorLight: Color.lerp(errorLight, other.errorLight, t) ?? errorLight,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textLight: Color.lerp(textLight, other.textLight, t) ?? textLight,
      textDark: Color.lerp(textDark, other.textDark, t) ?? textDark,
      backgroundColor:
          Color.lerp(backgroundColor, other.backgroundColor, t) ??
          backgroundColor,
      container: Color.lerp(container, other.container, t) ?? container,
      containerDark:
          Color.lerp(containerDark, other.containerDark, t) ?? containerDark,
      containerHeader:
          Color.lerp(containerHeader, other.containerHeader, t) ??
          containerHeader,
      containerDecoration:
          Color.lerp(containerDecoration, other.containerDecoration, t) ??
          containerDecoration,
      inputColor: Color.lerp(inputColor, other.inputColor, t) ?? inputColor,
      checkboxColor:
          Color.lerp(checkboxColor, other.checkboxColor, t) ?? checkboxColor,
      transparent: Color.lerp(transparent, other.transparent, t) ?? transparent,
      progressRed: Color.lerp(progressRed, other.progressRed, t) ?? progressRed,
      progressOrange:
          Color.lerp(progressOrange, other.progressOrange, t) ?? progressOrange,
      progressYellow:
          Color.lerp(progressYellow, other.progressYellow, t) ?? progressYellow,
      progressGreen:
          Color.lerp(progressGreen, other.progressGreen, t) ?? progressGreen,
      legendaryItem:
          Color.lerp(legendaryItem, other.legendaryItem, t) ?? legendaryItem,
      black: Color.lerp(black, other.black, t) ?? black,
      white: Color.lerp(white, other.white, t) ?? white,
    );
  }
}
