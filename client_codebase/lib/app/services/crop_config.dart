import 'package:image_cropper/image_cropper.dart';

// When passed to ImagePickerService.pickAndProcessImage, cropping is
// mandatory.
class CropConfig {
  const CropConfig({
    required this.aspectRatioX,
    required this.aspectRatioY,
    this.cropStyle = CropStyle.rectangle,
  });

  static const CropConfig profilePicture = CropConfig(
    aspectRatioX: 1,
    aspectRatioY: 1,
  );

  static const CropConfig habitBanner = CropConfig(
    aspectRatioX: 16,
    aspectRatioY: 9,
  );

  final double aspectRatioX;
  final double aspectRatioY;
  final CropStyle cropStyle;
}
