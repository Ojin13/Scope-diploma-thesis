import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/text/app_font_family.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class AppText extends StatelessWidget {
  const AppText._(
    this.text, {
    required this.style,
    this.textAlign = TextAlign.start,
    this.softWrap = true,
    this.overflow,
    this.maxLines,
    this.colorType,
    this.boldText = false,
    this.strikeThrough = false,
    this.noPadding = false,
    this.uppercase = false,
    this.customFontWeight,
    this.fontFamily,
    this.textSpan,
    this.outlineColor,
    this.outlineWidth = 1.5,
    super.key,
  }) : assert(
         text != null || textSpan != null,
         'Either text or textSpan must be provided',
       );

  factory AppText.mini(
    String? text, {
    Key? key,
    InlineSpan? textSpan,
    TextAlign textAlign = TextAlign.start,
    bool softWrap = true,
    TextOverflow? overflow,
    int? maxLines,
    AppColorType? colorType,
    bool boldText = false,
    bool strikeThrough = false,
    bool noPadding = false,
    bool uppercase = false,
    FontWeight? fontWeight, // only for animations
    AppFontFamily? fontFamily,
  }) => AppText._(
    text,
    key: key,
    style: AppTextStyles.mini,
    textAlign: textAlign,
    softWrap: softWrap,
    overflow: overflow,
    maxLines: maxLines,
    colorType: colorType,
    boldText: boldText,
    strikeThrough: strikeThrough,
    noPadding: noPadding,
    uppercase: uppercase,
    customFontWeight: fontWeight,
    fontFamily: fontFamily,
    textSpan: textSpan,
  );

  factory AppText.small(
    String? text, {
    Key? key,
    InlineSpan? textSpan,
    TextAlign textAlign = TextAlign.start,
    bool softWrap = true,
    TextOverflow? overflow,
    int? maxLines,
    AppColorType? colorType,
    bool boldText = false,
    bool strikeThrough = false,
    bool noPadding = false,
    bool uppercase = false,
    FontWeight? fontWeight, // only for animations
    AppFontFamily? fontFamily,
  }) => AppText._(
    text,
    key: key,
    style: AppTextStyles.small,
    textAlign: textAlign,
    softWrap: softWrap,
    overflow: overflow,
    maxLines: maxLines,
    colorType: colorType,
    boldText: boldText,
    strikeThrough: strikeThrough,
    noPadding: noPadding,
    uppercase: uppercase,
    customFontWeight: fontWeight,
    fontFamily: fontFamily,
    textSpan: textSpan,
  );

  factory AppText.body(
    String? text, {
    Key? key,
    InlineSpan? textSpan,
    TextAlign textAlign = TextAlign.start,
    bool softWrap = true,
    TextOverflow? overflow,
    int? maxLines,
    AppColorType? colorType,
    bool boldText = false,
    bool strikeThrough = false,
    bool noPadding = false,
    bool uppercase = false,
    FontWeight? fontWeight, // only for animations
    AppFontFamily? fontFamily,
    bool bigBody = false,
    AppColorType? outlineColor,
    double outlineWidth = 1.5,
  }) => AppText._(
    text,
    key: key,
    style: bigBody ? AppTextStyles.bodyBig : AppTextStyles.body,
    textAlign: textAlign,
    softWrap: softWrap,
    overflow: overflow,
    maxLines: maxLines,
    colorType: colorType,
    boldText: boldText,
    strikeThrough: strikeThrough,
    noPadding: noPadding,
    uppercase: uppercase,
    customFontWeight: fontWeight,
    fontFamily: fontFamily,
    textSpan: textSpan,
    outlineColor: outlineColor,
    outlineWidth: outlineWidth,
  );

  factory AppText.medium(
    String? text, {
    Key? key,
    InlineSpan? textSpan,
    TextAlign textAlign = TextAlign.start,
    bool softWrap = true,
    TextOverflow? overflow,
    int? maxLines,
    AppColorType? colorType,
    bool boldText = false,
    bool strikeThrough = false,
    bool noPadding = false,
    bool uppercase = false,
    FontWeight? fontWeight, // only for animations
    AppFontFamily? fontFamily,
  }) => AppText._(
    text,
    key: key,
    style: AppTextStyles.medium,
    textAlign: textAlign,
    softWrap: softWrap,
    overflow: overflow,
    maxLines: maxLines,
    colorType: colorType,
    boldText: boldText,
    strikeThrough: strikeThrough,
    noPadding: noPadding,
    uppercase: uppercase,
    customFontWeight: fontWeight,
    fontFamily: fontFamily,
    textSpan: textSpan,
  );

  factory AppText.title(
    String? text, {
    Key? key,
    InlineSpan? textSpan,
    TextAlign textAlign = TextAlign.start,
    bool softWrap = true,
    TextOverflow? overflow,
    int? maxLines,
    AppColorType? colorType,
    bool boldText = false,
    bool strikeThrough = false,
    bool noPadding = false,
    bool uppercase = false,
    FontWeight? fontWeight, // only for animations
    AppFontFamily? fontFamily,
  }) => AppText._(
    text,
    key: key,
    style: AppTextStyles.title,
    textAlign: textAlign,
    softWrap: softWrap,
    overflow: overflow,
    maxLines: maxLines,
    colorType: colorType,
    boldText: boldText,
    strikeThrough: strikeThrough,
    noPadding: noPadding,
    uppercase: uppercase,
    customFontWeight: fontWeight,
    fontFamily: fontFamily,
    textSpan: textSpan,
  );

  factory AppText.heading(
    String? text, {
    Key? key,
    InlineSpan? textSpan,
    TextAlign textAlign = TextAlign.start,
    bool softWrap = true,
    TextOverflow? overflow,
    int? maxLines,
    AppColorType? color,
    bool boldText = false,
    bool strikeThrough = false,
    bool noPadding = false,
    bool uppercase = false,
    FontWeight? fontWeight, // only for animations
    AppFontFamily? fontFamily,
  }) => AppText._(
    text,
    key: key,
    style: AppTextStyles.heading,
    textAlign: textAlign,
    softWrap: softWrap,
    overflow: overflow,
    maxLines: maxLines,
    colorType: color,
    boldText: boldText,
    strikeThrough: strikeThrough,
    noPadding: noPadding,
    uppercase: uppercase,
    customFontWeight: fontWeight,
    fontFamily: fontFamily,
    textSpan: textSpan,
  );

  factory AppText.errorMessage(
    String? text, {
    Key? key,
    InlineSpan? textSpan,
    TextAlign textAlign = TextAlign.start,
    bool boldText = false,
    bool strikeThrough = false,
    bool noPadding = false,
    bool uppercase = false,
    FontWeight? fontWeight, // only for animations
    AppFontFamily? fontFamily,
  }) => AppText._(
    text,
    key: key,
    style: AppTextStyles.small,
    textAlign: textAlign,
    softWrap: false,
    overflow: TextOverflow.ellipsis,
    maxLines: 2,
    colorType: AppColorType.error,
    boldText: boldText,
    strikeThrough: strikeThrough,
    noPadding: noPadding,
    uppercase: uppercase,
    customFontWeight: fontWeight,
    fontFamily: fontFamily,
    textSpan: textSpan,
  );
  final String? text;
  final InlineSpan? textSpan;
  final TextStyle style;
  final TextAlign textAlign;
  final bool softWrap;
  final TextOverflow? overflow;
  final int? maxLines;
  final AppColorType? colorType;
  final bool boldText;
  final bool strikeThrough;
  final bool noPadding;
  final bool uppercase;

  // Only for animations where the weight changes on the fly.
  final FontWeight? customFontWeight;

  final AppFontFamily? fontFamily;

  // Fakes an outline by stacking offset copies under the fill. Helps text
  // stay readable over busy backgrounds.
  final AppColorType? outlineColor;
  final double outlineWidth;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();

    final textStyle = style.copyWith(
      color: colorType != null
          ? appColors!.getColor(colorType!)
          : appColors!.getColor(AppColorType.textPrimary),
      fontWeight:
          customFontWeight ?? (boldText ? FontWeight.bold : style.fontWeight),
      height: noPadding ? 1.0 : style.height,
      fontFamily: fontFamily?.fontFamily,
      decoration: strikeThrough ? TextDecoration.lineThrough : null,
    );

    final displayText = uppercase ? text?.toUpperCase() : text;
    final span = textSpan ?? TextSpan(text: displayText);

    final fillText = RichText(
      text: TextSpan(style: textStyle, children: [span]),
      textAlign: textAlign,
      softWrap: softWrap,
      overflow: overflow ?? TextOverflow.clip,
      maxLines: maxLines,
    );

    if (outlineColor == null) {
      return fillText;
    }

    final outlineStyle = textStyle.copyWith(
      color: appColors.getColor(outlineColor!),
    );
    final outlineSpan = textSpan ?? TextSpan(text: displayText);
    final w = outlineWidth;
    final offsets = <Offset>[
      Offset(-w, 0),
      Offset(w, 0),
      Offset(0, -w),
      Offset(0, w),
      Offset(-w, -w),
      Offset(w, -w),
      Offset(-w, w),
      Offset(w, w),
    ];

    RichText buildOutlineLayer() => RichText(
      text: TextSpan(style: outlineStyle, children: [outlineSpan]),
      textAlign: textAlign,
      softWrap: softWrap,
      overflow: overflow ?? TextOverflow.clip,
      maxLines: maxLines,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        for (final offset in offsets)
          Transform.translate(offset: offset, child: buildOutlineLayer()),
        fillText,
      ],
    );
  }
}
