enum FormationPosition { front, middle, back }

extension FormationPositionX on FormationPosition {
  // Front↔Middle and Middle↔Back are adjacent. Front↔Back are NOT.
  bool isAdjacentTo(FormationPosition other) {
    return (index - other.index).abs() == 1;
  }
}
