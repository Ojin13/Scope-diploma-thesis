import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/arena/arena_charges_dto.dart';

part 'get_arena_charges_response_dto.freezed.dart';
part 'get_arena_charges_response_dto.g.dart';

@freezed
abstract class GetArenaChargesResponseDto with _$GetArenaChargesResponseDto {
  const factory GetArenaChargesResponseDto({required ArenaChargesDto charges}) =
      _GetArenaChargesResponseDto;

  factory GetArenaChargesResponseDto.fromJson(Map<String, Object?> json) =>
      _$GetArenaChargesResponseDtoFromJson(json);
}
