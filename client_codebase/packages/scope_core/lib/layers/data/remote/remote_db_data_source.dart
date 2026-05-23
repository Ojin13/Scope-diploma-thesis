import 'package:injectable/injectable.dart';
import 'package:scope_core/env/env_config.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/data/remote/api/api_call_handler.dart';
import 'package:scope_core/layers/data/remote/api/api_client.dart';
import 'package:scope_core/layers/data/remote/api/api_response.dart';
import 'package:scope_core/layers/data/remote/api/api_response_extensions.dart';
import 'package:scope_core/layers/data/remote/dio_config.dart';
import 'package:scope_core/layers/data/remote/dto/arena/get_arena_charges_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/arena/purchase_arena_entry_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/arena/purchase_arena_entry_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/submit_bug_report_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/submit_bug_report_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/upload_bug_report_image_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/upload_bug_report_image_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/archive_published_habit_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_premade_habit_by_id_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/publish_habit_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/publish_habit_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/update_published_habit_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/update_published_habit_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_habit_banner_upload_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_habit_banner_upload_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_profile_picture_upload_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_profile_picture_upload_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_wishlist_item_image_upload_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_wishlist_item_image_upload_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/get_habit_banner_download_url_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/get_habit_banner_download_url_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/get_profile_picture_download_url_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/get_profile_picture_download_url_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/get_wishlist_item_image_download_url_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/get_wishlist_item_image_download_url_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/upload_habit_banner_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/upload_habit_banner_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/upload_profile_picture_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/upload_profile_picture_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/upload_wishlist_item_image_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/images/upload_wishlist_item_image_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/analyze_journal_entry_stats_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/analyze_journal_entry_stats_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/key_transfer/complete_key_transfer_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/key_transfer/complete_key_transfer_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/key_transfer/create_key_transfer_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/key_transfer/validate_key_transfer_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/key_transfer/validate_key_transfer_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/leaderboard/leaderboard_my_rank_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/leaderboard/leaderboard_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/leaderboard/user_equipment_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/sync/request/sync_changes_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/user_events/upload_user_events_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/user_events/user_event_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/batch_users/batch_users_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/batch_users/batch_users_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/create_user/request/create_user_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/create_user/response/create_user_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/encrypted_encryption_key/encrypted_encryption_key_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/hmac_key/hmac_key_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/select_avatar_class/select_avatar_class_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/update_encrypted_key/request/update_encrypted_key_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/user_dto.dart';
import 'package:scope_core/layers/data/remote/dto/whats_new/whats_new_response_dto.dart';
import 'package:scope_core/layers/data/remote/interceptors/anonymous_guard_interceptor.dart';
import 'package:scope_core/layers/data/remote/interceptors/app_check_interceptor.dart';
import 'package:scope_core/layers/data/remote/interceptors/auth_interceptor.dart';
import 'package:scope_core/layers/data/remote/interceptors/hmac_signing_interceptor.dart';
import 'package:scope_core/layers/data/remote/interceptors/sync_interceptor.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

@LazySingleton()
class RemoteDbDataSource {
  RemoteDbDataSource(
    this._apiHandler,
    AnonymousGuardInterceptor anonymousGuardInterceptor,
    AppCheckInterceptor appCheckInterceptor,
    AuthInterceptor authInterceptor,
    SyncInterceptor syncInterceptor,
    HmacSigningInterceptor hmacSigningInterceptor,
  ) : _apiClient = ApiClient(
        DioConfig.getDioInstance(
          interceptors: [
            anonymousGuardInterceptor,
            appCheckInterceptor,
            authInterceptor,
            hmacSigningInterceptor,
            syncInterceptor,
          ],
        ),
        baseUrl: EnvConfig.apiBaseUrl,
      );
  final ApiClient _apiClient;
  final ApiCallHandler _apiHandler;

  Future<Result<UserDto>> getUserById(String id) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getUserById(id),
    );
    return response.toResult();
  }

  Future<Result<UserDto>> getCurrentUser() async {
    final response = await _apiHandler.handle(_apiClient.getCurrentUser);
    return response.toResult();
  }

  // Sends the initial stats for the class so the backend persists them.
  Future<Result<void>> selectAvatarClass({
    required AvatarClass avatarClass,
    required IdentityAttributesContainer initialStats,
  }) async {
    final response = await _apiHandler.handle(
      () => _apiClient.selectAvatarClass(
        SelectAvatarClassRequestDto(
          avatarClass: avatarClass,
          armor: initialStats.armor,
          strength: initialStats.strength,
          intelligence: initialStats.intelligence,
          speed: initialStats.speed,
          luck: initialStats.luck,
          vitality: initialStats.vitality,
        ),
      ),
    );
    return response.mapResult((_) {});
  }

  Future<Result<PublishHabitResponseDto>> publishHabit(
    PublishHabitRequestDto request,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.publishHabit(request),
    );
    return response.toResult();
  }

  Future<Result<CreateUserResponseDto>> createUser({
    required String email,
    required String username,
    required bool isAnonymous,
    required String id,
    required String encryptedEncryptionKey,
    required String hmacKey,
    OnboardingGender? gender,
    int? birthYear,
    String? profilePictureFilename,
  }) async {
    final response = await _apiHandler.handle(
      () => _apiClient.createUser(
        CreateUserRequestDto(
          id: id,
          email: email,
          userName: username,
          isAnonymous: isAnonymous,
          // Outbound DateTimes go as UTC.
          createdAt: MockableDate.localNow().toUtc(),
          updatedAt: MockableDate.localNow().toUtc(),
          isDeleted: false,
          profilePictureFilename: profilePictureFilename,
          encryptedEncryptionKey: encryptedEncryptionKey,
          hmacKey: hmacKey,
          gender: gender,
          birthYear: birthYear,
        ),
      ),
    );
    return response.toResult();
  }

  Future<SyncChangesOutcome> syncChanges(
    SyncChangesRequestDto request,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.syncData(request),
    );
    return switch (response) {
      ValidApiResponse(:final value) => SyncChangesSucceeded(value),
      ApiError(code: ApiErrorCode.resetRequired, :final serverResetAtUtc) =>
        SyncChangesResetRequired(serverResetAtUtc),
      ApiError(code: ApiErrorCode.accountDeleted) =>
        const SyncChangesAccountDeleted(),
      ApiError(:final code, :final message) => SyncChangesFailed(
        message,
        errorCode: code,
      ),
    };
  }

  // Returns confirmed event IDs that were processed.
  Future<Result<List<String>>> uploadUserEvents(
    List<UserEventDto> events,
  ) async {
    final request = UploadUserEventsRequestDto(events: events);

    final response = await _apiHandler.handle(
      () => _apiClient.uploadUserEvents(request),
    );
    return response.mapResult((value) => value.confirmedIds);
  }

  Future<Result<AnalyzeJournalEntryStatsResponseDto>> analyzeJournalEntryStats(
    String journalEntryId,
    AnalyzeJournalEntryStatsRequestDto request,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.analyzeJournalEntryStats(journalEntryId, request),
    );
    return response.toResult();
  }

  Future<Result<GetPremadeHabitByIdResponseDto>> getPremadeHabitById(
    String id,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getPremadeHabitById(id),
    );
    return response.toResult();
  }

  Future<Result<GetAllCustomPremadeHabitsResponseDto>>
  getAllCustomPremadeHabits() async {
    final response = await _apiHandler.handle(
      _apiClient.getAllCustomPremadeHabits,
    );
    return response.toResult();
  }

  // Only the author can update their published habit.
  Future<Result<UpdatePublishedHabitResponseDto>> updatePublishedHabit(
    UpdatePublishedHabitRequestDto request,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.updatePublishedHabit(request),
    );
    return response.toResult();
  }

  // Only the author can archive their published habit.
  Future<Result<ArchivePublishedHabitResponseDto>> archivePublishedHabit(
    String premadeHabitId,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.archivePublishedHabit(premadeHabitId),
    );
    return response.toResult();
  }

  Future<Result<UploadProfilePictureResponseDto>> getProfilePictureUploadUrl(
    String contentType,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.uploadProfilePicture(
        UploadProfilePictureRequestDto(contentType: contentType),
      ),
    );
    return response.toResult();
  }

  Future<Result<UploadHabitBannerResponseDto>> getHabitBannerUploadUrl(
    String habitId,
    String contentType,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.uploadHabitBanner(
        UploadHabitBannerRequestDto(habitId: habitId, contentType: contentType),
      ),
    );
    return response.toResult();
  }

  Future<Result<GetProfilePictureDownloadUrlResponseDto>>
  getProfilePictureDownloadUrl(String userId, String filename) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getProfilePictureDownloadUrl(
        GetProfilePictureDownloadUrlRequestDto(
          userId: userId,
          filename: filename,
        ),
      ),
    );
    return response.toResult();
  }

  Future<Result<GetHabitBannerDownloadUrlResponseDto>>
  getHabitBannerDownloadUrl(String habitId, String filename) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getHabitBannerDownloadUrl(
        GetHabitBannerDownloadUrlRequestDto(
          habitId: habitId,
          filename: filename,
        ),
      ),
    );
    return response.toResult();
  }

  // Phase 2 of the two-phase commit. Updates the DB once GCS upload succeeds.
  Future<Result<ConfirmProfilePictureUploadResponseDto>>
  confirmProfilePictureUpload(String filename) async {
    final response = await _apiHandler.handle(
      () => _apiClient.confirmProfilePictureUpload(
        ConfirmProfilePictureUploadRequestDto(filename: filename),
      ),
    );
    return response.toResult();
  }

  Future<Result<UploadWishlistItemImageResponseDto>>
  getWishlistItemImageUploadUrl(
    String wishlistItemId,
    String contentType,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.uploadWishlistItemImage(
        UploadWishlistItemImageRequestDto(
          wishlistItemId: wishlistItemId,
          contentType: contentType,
        ),
      ),
    );
    return response.toResult();
  }

  // Phase 2 of the two-phase commit. Writes the imageFilename to the
  // wishlist item after GCS upload succeeds.
  Future<Result<ConfirmWishlistItemImageUploadResponseDto>>
  confirmWishlistItemImageUpload(
    String wishlistItemId,
    String filename,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.confirmWishlistItemImageUpload(
        ConfirmWishlistItemImageUploadRequestDto(
          wishlistItemId: wishlistItemId,
          filename: filename,
        ),
      ),
    );
    return response.toResult();
  }

  Future<Result<GetWishlistItemImageDownloadUrlResponseDto>>
  getWishlistItemImageDownloadUrl(String userId, String filename) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getWishlistItemImageDownloadUrl(
        GetWishlistItemImageDownloadUrlRequestDto(
          userId: userId,
          filename: filename,
        ),
      ),
    );
    return response.toResult();
  }

  // Phase 2 of the two-phase commit. Writes the banner filename to the
  // premade habit after GCS upload succeeds.
  Future<Result<ConfirmHabitBannerUploadResponseDto>> confirmHabitBannerUpload(
    String premadeHabitId,
    String filename,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.confirmHabitBannerUpload(
        ConfirmHabitBannerUploadRequestDto(
          premadeHabitId: premadeHabitId,
          filename: filename,
        ),
      ),
    );
    return response.toResult();
  }

  // Connectivity check. True if backend is reachable.
  Future<bool> checkHealth() async {
    try {
      final response = await _apiHandler.handle(_apiClient.checkHealth);

      return switch (response) {
        ValidApiResponse() => true,
        ApiError() => false,
      };
    } on Exception catch (_) {
      return false;
    }
  }

  Future<Result<SubmitBugReportResponseDto>> submitBugReport(
    SubmitBugReportRequestDto request,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.submitBugReport(request),
    );
    return response.toResult();
  }

  Future<Result<UploadBugReportImageResponseDto>> getBugReportImageUploadUrl(
    String bugReportId,
    String contentType,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getBugReportImageUploadUrl(
        UploadBugReportImageRequestDto(
          bugReportId: bugReportId,
          contentType: contentType,
        ),
      ),
    );
    return response.toResult();
  }

  Future<Result<EncryptedEncryptionKeyResponseDto>>
  getEncryptedEncryptionKey() async {
    final response = await _apiHandler.handle(
      _apiClient.getEncryptedEncryptionKey,
    );
    return response.toResult();
  }

  Future<Result<HmacKeyResponseDto>> getHmacKey() async {
    final response = await _apiHandler.handle(
      _apiClient.getHmacKey,
    );
    return response.toResult();
  }

  Future<Result<void>> updateEncryptedEncryptionKey(
    String encryptedEncryptionKey,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.updateEncryptedEncryptionKey(
        UpdateEncryptedKeyRequestDto(
          encryptedEncryptionKey: encryptedEncryptionKey,
        ),
      ),
    );

    return response.mapResult((_) {});
  }

  // Returns the token and expiry used for the QR code.
  Future<Result<CreateKeyTransferResponseDto>> createKeyTransfer() async {
    final response = await _apiHandler.handle(
      _apiClient.createKeyTransfer,
    );
    return response.toResult();
  }

  // Checks the token is valid, not expired, and not already used.
  Future<Result<ValidateKeyTransferResponseDto>> validateKeyTransferToken(
    String token,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.validateKeyTransferToken(
        ValidateKeyTransferRequestDto(token: token),
      ),
    );
    return response.toResult();
  }

  // Invalidates the token server-side so it cannot be reused.
  Future<Result<CompleteKeyTransferResponseDto>> completeKeyTransfer(
    String token,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.completeKeyTransfer(
        CompleteKeyTransferRequestDto(token: token),
      ),
    );
    return response.toResult();
  }

  // Wipes all user data from backend, GCS, and Firebase Auth.
  Future<Result<void>> deleteCurrentUserAccount() async {
    final response = await _apiHandler.handle(
      _apiClient.deleteCurrentUserAccount,
    );

    return switch (response) {
      ValidApiResponse(:final value) when value.success => const Success(null),
      ValidApiResponse() => const Failure('Server returned success=false'),
      ApiError(:final code, :final message) => Failure(
        message,
        errorCode: code,
      ),
    };
  }

  // Hard-deletes user data and GCS images but keeps the account record.
  // Profile fields (XP, gold, level, class) get reset. Returns the new
  // server ResetAt so the client can mirror it into lastResetAtUtc.
  Future<Result<DateTime?>> resetCurrentUserAccount() async {
    final response = await _apiHandler.handle(
      _apiClient.resetCurrentUserAccount,
    );

    return switch (response) {
      ValidApiResponse(:final value) when value.success => Success(
        // Already UTC, toUtc is just defensive.
        value.resetAtUtc?.toUtc(),
      ),
      ValidApiResponse() => const Failure('Server returned success=false'),
      ApiError(:final code, :final message) => Failure(
        message,
        errorCode: code,
      ),
    };
  }

  Future<Result<LeaderboardResponseDto>> getLeaderboard({
    required int offset,
    required int limit,
  }) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getLeaderboard(offset, limit),
    );
    return response.toResult();
  }

  Future<Result<LeaderboardMyRankResponseDto>> getMyLeaderboardRank() async {
    final response = await _apiHandler.handle(
      _apiClient.getMyLeaderboardRank,
    );
    return response.toResult();
  }

  Future<Result<UserEquipmentResponseDto>> getUserEquipment(
    String userId,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getUserEquipment(userId),
    );
    return response.toResult();
  }

  Future<Result<BatchUsersResponseDto>> getBatchUsers(
    List<String> userIds,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.getBatchUsers(
        BatchUsersRequestDto(userIds: userIds),
      ),
    );
    return response.toResult();
  }

  Future<Result<UserEquipmentResponseDto>> getArenaMatchmake() async {
    final response = await _apiHandler.handle(
      _apiClient.getArenaMatchmake,
    );
    return response.toResult();
  }

  Future<Result<GetArenaChargesResponseDto>> getArenaCharges() async {
    final response = await _apiHandler.handle(_apiClient.getArenaCharges);
    return response.toResult();
  }

  // Server deducts gold and records the purchase atomically.
  // Response carries the fresh balance and charge counts.
  Future<Result<PurchaseArenaEntryResponseDto>> purchaseArenaEntry(
    PurchaseArenaEntryRequestDto request,
  ) async {
    final response = await _apiHandler.handle(
      () => _apiClient.purchaseArenaEntry(request),
    );
    return response.toResult();
  }

  Future<Result<Map<String, double>>> getAchievementUnlockPercentages() async {
    final response = await _apiHandler.handle(
      _apiClient.getAchievementUnlockPercentages,
    );

    final result = response.toResult();
    switch (result) {
      case Success(:final value):
        final percentages = <String, double>{
          for (final dto in value)
            dto.achievementDefinitionId: dto.unlockPercentage,
        };
        return Success(percentages);
      case Failure(:final message):
        return Failure(message);
    }
  }

  Future<Result<WhatsNewResponseDto>> getWhatsNewItems() async {
    final response = await _apiHandler.handle(_apiClient.getWhatsNewItems);
    return response.toResult();
  }
}
