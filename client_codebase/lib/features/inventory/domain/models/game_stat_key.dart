enum GameStatKey {
  attackPower,
  magicPower,
  armorPoints,
  magicDefensePoints,
  maxHp,
  speedPoints,
  luckPoints,
}

extension GameStatKeyX on GameStatKey {
  static GameStatKey? fromName(String name) {
    switch (name) {
      case 'attackPower':
        return GameStatKey.attackPower;
      case 'magicPower':
        return GameStatKey.magicPower;
      case 'armorPoints':
        return GameStatKey.armorPoints;
      case 'magicDefensePoints':
        return GameStatKey.magicDefensePoints;
      case 'maxHp':
        return GameStatKey.maxHp;
      case 'speedPoints':
        return GameStatKey.speedPoints;
      case 'luckPoints':
        return GameStatKey.luckPoints;
      default:
        return null;
    }
  }
}
