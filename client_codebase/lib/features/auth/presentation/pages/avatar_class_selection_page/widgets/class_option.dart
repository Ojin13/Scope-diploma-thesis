import 'package:flutter/widgets.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_design/colors/app_colors.dart';

class ClassPerk {
  const ClassPerk({required this.icon, required this.text});

  final IconData icon;
  final String text;
}

class ClassOption {
  const ClassOption({
    required this.avatarClass,
    required this.label,
    required this.archetype,
    required this.color,
    required this.imagePath,
    required this.perks,
    required this.irlTagline,
    required this.irlDescription,
  });

  final AvatarClass avatarClass;
  final String label;
  final String archetype;
  final AppColorType color;
  final String imagePath;
  final List<ClassPerk> perks;
  final String irlTagline;
  final String irlDescription;
}
