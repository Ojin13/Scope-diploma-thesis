import 'package:scope/features/journal/domain/models/guided_content_segment.dart';

// guided content packs questions and answers into one field using a marker
class GuidedContentParser {
  GuidedContentParser._();

  static const String questionMarker = '###Question###';

  static bool isGuidedContent(String content) {
    return content.contains(questionMarker);
  }

  static List<GuidedContentSegment> parse(String content) {
    final segments = <GuidedContentSegment>[];
    final parts = content.split(questionMarker);

    for (final part in parts) {
      if (part.trim().isEmpty) continue;

      final lines = part.trim().split('\n');
      if (lines.isEmpty) continue;

      final question = lines.first.trim();
      final answer = lines.skip(1).join('\n').trim();

      segments.add(GuidedContentSegment(question: question, answer: answer));
    }

    return segments;
  }

  static String format(List<String> questions, List<String> answers) {
    final buffer = StringBuffer();

    for (var i = 0; i < questions.length; i++) {
      if (i > 0) buffer.writeln();
      buffer.writeln('$questionMarker ${questions[i]}');
      if (i < answers.length) {
        final trimmedAnswer = answers[i].trimRight();
        if (trimmedAnswer.isNotEmpty) {
          buffer.write(trimmedAnswer);
        }
      }
    }

    return buffer.toString();
  }
}
