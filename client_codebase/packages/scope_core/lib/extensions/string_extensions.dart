extension StringX on String {
  List<int> toIntList({String delimiter = ','}) {
    return split(
      delimiter,
    ).map((part) => int.tryParse(part.trim())).whereType<int>().toList();
  }

  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String removeNewLines() {
    return replaceAll('\n', ' ').replaceAll('\r', ' ');
  }
}
