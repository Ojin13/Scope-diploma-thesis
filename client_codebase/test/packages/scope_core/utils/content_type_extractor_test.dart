import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/utils/content_type_extractor.dart';

void main() {
  group('ContentTypeExtractor.getContentType', () {
    test('jpg returns image/jpeg', () {
      expect(ContentTypeExtractor.getContentType('photo.jpg'), 'image/jpeg');
    });

    test('jpeg returns image/jpeg', () {
      expect(ContentTypeExtractor.getContentType('photo.jpeg'), 'image/jpeg');
    });

    test('png returns image/png', () {
      expect(ContentTypeExtractor.getContentType('image.png'), 'image/png');
    });

    test('webp returns image/webp', () {
      expect(ContentTypeExtractor.getContentType('image.webp'), 'image/webp');
    });

    test('heic returns image/heic', () {
      expect(ContentTypeExtractor.getContentType('image.heic'), 'image/heic');
    });

    test('heif returns image/heic', () {
      expect(ContentTypeExtractor.getContentType('image.heif'), 'image/heic');
    });

    test('uppercase extension is handled via lowercase conversion', () {
      expect(ContentTypeExtractor.getContentType('photo.JPG'), 'image/jpeg');
    });

    test('mixed case extension', () {
      expect(ContentTypeExtractor.getContentType('photo.Png'), 'image/png');
    });

    test('unsupported extension returns null', () {
      expect(ContentTypeExtractor.getContentType('file.gif'), isNull);
    });

    test('pdf returns null', () {
      expect(ContentTypeExtractor.getContentType('document.pdf'), isNull);
    });

    test('file with dots in path uses last extension', () {
      expect(
        ContentTypeExtractor.getContentType('my.file.name.png'),
        'image/png',
      );
    });
  });
}
