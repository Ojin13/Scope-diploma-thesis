import 'dart:typed_data';

class BugReportScreenshot {
  const BugReportScreenshot({
    required this.imageData,
    required this.contentType,
  });

  final Uint8List imageData;
  final String contentType;
}
