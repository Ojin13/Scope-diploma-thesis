enum AvatarClass {
  knight,
  wizard,
  archer,
  rogue;

  String get defaultProfileAssetPath {
    final imageName = switch (this) {
      AvatarClass.knight => 'knight_profile.png',
      AvatarClass.wizard => 'wizard_profile.png',
      AvatarClass.archer => 'archer_profile.png',
      AvatarClass.rogue => 'rogue_profile.png',
    };
    return 'lib/app/assets/images/avatar_classes/$imageName';
  }
}
