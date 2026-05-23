import 'package:injectable/injectable.dart';
import 'package:scope/features/profile/domain/usecases/crud/apply_avatar_stats_usecase.dart';
import 'package:scope/features/profile/domain/usecases/crud/select_avatar_class_usecase.dart';
import 'package:scope/features/profile/domain/usecases/get_user_level_stream_usecase.dart';
import 'package:scope_core/layers/domain/usecases/image_storage/upload_profile_image_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/get_current_user_data_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/update_current_user_usecase.dart';

@injectable
class ProfileFacade {
  ProfileFacade(
    this.uploadProfileImageUseCase,
    this.updateCurrentUserUsecase,
    this.getUserLevelStreamUseCase,
    this.getCurrentUserDataUseCase,
    this.applyAvatarStatsUseCase,
    this.selectAvatarClassUseCase,
  );
  final UploadProfileImageUseCase uploadProfileImageUseCase;
  final UpdateCurrentUserUsecase updateCurrentUserUsecase;
  final GetUserLevelStreamUseCase getUserLevelStreamUseCase;
  final GetCurrentUserDataUseCase getCurrentUserDataUseCase;
  final ApplyAvatarStatsUseCase applyAvatarStatsUseCase;
  final SelectAvatarClassUseCase selectAvatarClassUseCase;
}
