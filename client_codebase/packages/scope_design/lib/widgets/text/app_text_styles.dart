import 'package:flutter/material.dart';

class FontSizes {
  static const double mini = 10;
  static const double small = 12;
  static const double medium = 14;
  static const double normal = 16;
  static const double normalBig = 18;
  static const double title = 24;
  static const double heading = 32;
}

class AppTextStyles {
  static TextStyle mini = const TextStyle(
    fontSize: FontSizes.mini,
    fontWeight: FontWeight.normal,
  );

  static TextStyle small = const TextStyle(
    fontSize: FontSizes.small,
    fontWeight: FontWeight.normal,
  );

  static TextStyle body = const TextStyle(
    fontSize: FontSizes.normal,
    fontWeight: FontWeight.normal,
  );

  static TextStyle bodyBig = const TextStyle(
    fontSize: FontSizes.normalBig,
    fontWeight: FontWeight.normal,
  );

  static TextStyle medium = const TextStyle(
    fontSize: FontSizes.medium,
    fontWeight: FontWeight.normal,
  );

  static TextStyle title = const TextStyle(
    fontSize: FontSizes.title,
    fontWeight: FontWeight.bold,
  );

  static TextStyle heading = const TextStyle(
    fontSize: FontSizes.heading,
    fontWeight: FontWeight.bold,
  );
}
