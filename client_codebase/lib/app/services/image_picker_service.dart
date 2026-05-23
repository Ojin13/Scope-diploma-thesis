import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/services/crop_config.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/content_type_extractor.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_design/scope_design.dart';

class PickedImageResult {
  const PickedImageResult({required this.imageData, required this.contentType});
  final Uint8List imageData;
  final String contentType;
}

@lazySingleton
class ImagePickerService {
  final ImagePicker _picker = ImagePicker();

  final int imageQuality = 85;
  final int targetWidth = 1920;
  final int targetHeight = 1080;

  static const String canceledErrorCode = 'image_picker_canceled';

  // When cropConfig is provided, shows a crop screen after picking.
  // Otherwise goes directly to compression.
  Future<Result<PickedImageResult>> pickAndProcessImage(
    BuildContext context, {
    CropConfig? cropConfig,
  }) async {
    try {
      // Show image source picker using BottomSheetService
      final source = await BottomSheetService.showBottomSheet<ImageSource>(
        customContext: context,
        sheetExtend: 0.2,
        usePadding: false,
        child: Builder(
          builder: (sheetContext) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TODO(dev): Convert to AppListTile when available
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: AppText.body('Gallery'),
                onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: AppText.body('Camera'),
                onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
              ),
            ],
          ),
        ),
      );

      if (source == null) {
        return const Failure(canceledErrorCode);
      }

      // Pick image from selected source
      final pickedFile = await _picker.pickImage(source: source);

      if (pickedFile == null) {
        return const Failure(canceledErrorCode);
      }

      // Crop if config provided
      var imagePathForCompression = pickedFile.path;
      if (cropConfig != null && context.mounted) {
        final croppedPath = await _cropImage(
          pickedFile.path,
          cropConfig,
          context,
        );

        if (croppedPath == null) {
          return const Failure(canceledErrorCode);
        }

        imagePathForCompression = croppedPath;
      }

      // Compress and process image
      final compressedBytes = await _compressImage(
        imagePathForCompression,
        pickedFile.name,
      );

      if (compressedBytes == null) {
        return const Failure('Failed to process image');
      }

      // Extract and validate content type
      final contentType = ContentTypeExtractor.getContentType(pickedFile.name);
      if (contentType == null) {
        return const Failure(
          'Unsupported file type. Please use JPG, PNG, WebP, or HEIC.',
        );
      }

      return Success(
        PickedImageResult(imageData: compressedBytes, contentType: contentType),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to pick image';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // Returns the cropped file path, or null on cancel/error.
  Future<String?> _cropImage(
    String sourcePath,
    CropConfig config,
    BuildContext context,
  ) async {
    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: sourcePath,
        compressQuality: 100,
        aspectRatio: CropAspectRatio(
          ratioX: config.aspectRatioX,
          ratioY: config.aspectRatioY,
        ),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            cropStyle: config.cropStyle,
          ),
          IOSUiSettings(
            title: 'Crop Image',
            cropStyle: config.cropStyle,
          ),
        ],
      );

      return croppedFile?.path;
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to crop image', e, stackTrace);
      return null;
    }
  }

  // Preserves original format. Min dimensions are 1920x1080 - smaller
  // images aren't upscaled, larger ones scale down keeping aspect ratio.
  Future<Uint8List?> _compressImage(String filePath, String fileName) async {
    try {
      final extension = fileName.split('.').last.toLowerCase();
      final CompressFormat format;

      switch (extension) {
        case 'jpg':
        case 'jpeg':
          format = CompressFormat.jpeg;
        case 'png':
          format = CompressFormat.png;
        case 'webp':
          format = CompressFormat.webp;
        case 'heic':
        case 'heif':
          format = CompressFormat.heic;
        default:
          // Fallback to JPEG for unknown formats
          format = CompressFormat.jpeg;
      }

      final result = await FlutterImageCompress.compressWithFile(
        filePath,
        quality: imageQuality,
        minWidth: targetWidth,
        minHeight: targetHeight,
        format: format,
      );

      return result;
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to compress image', e, stackTrace);
      return null;
    }
  }
}
