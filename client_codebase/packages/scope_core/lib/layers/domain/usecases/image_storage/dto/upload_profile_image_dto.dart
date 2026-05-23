import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_profile_image_dto.freezed.dart';

@freezed
abstract class UploadProfileImageDto with _$UploadProfileImageDto {
  const factory UploadProfileImageDto({
    required Uint8List imageData,
    required String contentType,
  }) = _UploadProfileImageDto;
}
