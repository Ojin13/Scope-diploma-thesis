import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:scope_core/layers/data/remote/dto/achievements/achievement_unlock_percentage_dto.dart';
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
import 'package:scope_core/layers/data/remote/dto/sync/response/sync_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/user_events/upload_user_events_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/user_events/upload_user_events_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/batch_users/batch_users_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/batch_users/batch_users_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/create_user/request/create_user_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/create_user/response/create_user_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/delete_account/delete_account_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/encrypted_encryption_key/encrypted_encryption_key_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/hmac_key/hmac_key_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/reset_account/reset_account_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/select_avatar_class/select_avatar_class_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/update_encrypted_key/request/update_encrypted_key_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/user_dto.dart';
import 'package:scope_core/layers/data/remote/dto/whats_new/whats_new_response_dto.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;

  @GET('/api/v1/users/{id}')
  Future<UserDto> getUserById(@Path('id') String id);

  // Returns the full current-user record. getUserById only returns the
  // public summary that other users are allowed to see.
  @GET('/api/v1/users/current')
  Future<UserDto> getCurrentUser();

  @POST('/api/v1/users/batch')
  Future<BatchUsersResponseDto> getBatchUsers(
    @Body() BatchUsersRequestDto request,
  );

  @GET('/api/v1/users/encrypted-encryption-key')
  Future<EncryptedEncryptionKeyResponseDto> getEncryptedEncryptionKey();

  @GET('/api/v1/users/hmac-key')
  Future<HmacKeyResponseDto> getHmacKey();

  @PUT('/api/v1/users/encrypted-encryption-key')
  Future<void> updateEncryptedEncryptionKey(
    @Body() UpdateEncryptedKeyRequestDto request,
  );

  @POST('/api/v1/users/create')
  Future<CreateUserResponseDto> createUser(
    @Body() CreateUserRequestDto createUserRequestDTO,
  );

  @PUT('/api/v1/users/current/avatar-class')
  Future<void> selectAvatarClass(
    @Body() SelectAvatarClassRequestDto request,
  );

  @DELETE('/api/v1/users/current')
  Future<DeleteAccountResponseDto> deleteCurrentUserAccount();

  @POST('/api/v1/users/current/reset')
  Future<ResetAccountResponseDto> resetCurrentUserAccount();

  @POST('/api/v1/sync')
  Future<SyncResponseDto> syncData(
    @Body() SyncChangesRequestDto syncChangesRequestDto,
  );

  @POST('/api/v1/events/upload')
  Future<UploadUserEventsResponseDto> uploadUserEvents(
    @Body() UploadUserEventsRequestDto request,
  );

  @POST('/api/v1/journal/{journalEntryId}/analyze-stats')
  Future<AnalyzeJournalEntryStatsResponseDto> analyzeJournalEntryStats(
    @Path('journalEntryId') String journalEntryId,
    @Body() AnalyzeJournalEntryStatsRequestDto request,
  );

  @POST('/api/v1/habits/publish')
  Future<PublishHabitResponseDto> publishHabit(
    @Body() PublishHabitRequestDto request,
  );

  @GET('/api/v1/habits/premade/{id}')
  Future<GetPremadeHabitByIdResponseDto> getPremadeHabitById(
    @Path('id') String id,
  );

  @GET('/api/v1/habits/premade/custom')
  Future<GetAllCustomPremadeHabitsResponseDto> getAllCustomPremadeHabits();

  @PUT('/api/v1/habits/premade/custom')
  Future<UpdatePublishedHabitResponseDto> updatePublishedHabit(
    @Body() UpdatePublishedHabitRequestDto request,
  );

  @DELETE('/api/v1/habits/premade/custom/{id}')
  Future<ArchivePublishedHabitResponseDto> archivePublishedHabit(
    @Path('id') String id,
  );

  @GET('/api/v1/health')
  Future<void> checkHealth();

  @POST('/api/v1/images/profile-picture/upload-url')
  Future<UploadProfilePictureResponseDto> uploadProfilePicture(
    @Body() UploadProfilePictureRequestDto request,
  );

  @POST('/api/v1/images/profile-picture/confirm-upload')
  Future<ConfirmProfilePictureUploadResponseDto> confirmProfilePictureUpload(
    @Body() ConfirmProfilePictureUploadRequestDto request,
  );

  @POST('/api/v1/images/habit-banner/upload-url')
  Future<UploadHabitBannerResponseDto> uploadHabitBanner(
    @Body() UploadHabitBannerRequestDto request,
  );

  @POST('/api/v1/images/habit-banner/confirm-upload')
  Future<ConfirmHabitBannerUploadResponseDto> confirmHabitBannerUpload(
    @Body() ConfirmHabitBannerUploadRequestDto request,
  );

  @POST('/api/v1/images/profile-picture/download-url')
  Future<GetProfilePictureDownloadUrlResponseDto> getProfilePictureDownloadUrl(
    @Body() GetProfilePictureDownloadUrlRequestDto request,
  );

  @POST('/api/v1/images/habit-banner/download-url')
  Future<GetHabitBannerDownloadUrlResponseDto> getHabitBannerDownloadUrl(
    @Body() GetHabitBannerDownloadUrlRequestDto request,
  );

  @POST('/api/v1/images/wishlist-item/upload-url')
  Future<UploadWishlistItemImageResponseDto> uploadWishlistItemImage(
    @Body() UploadWishlistItemImageRequestDto request,
  );

  @POST('/api/v1/images/wishlist-item/confirm-upload')
  Future<ConfirmWishlistItemImageUploadResponseDto>
  confirmWishlistItemImageUpload(
    @Body() ConfirmWishlistItemImageUploadRequestDto request,
  );

  @POST('/api/v1/images/wishlist-item/download-url')
  Future<GetWishlistItemImageDownloadUrlResponseDto>
  getWishlistItemImageDownloadUrl(
    @Body() GetWishlistItemImageDownloadUrlRequestDto request,
  );

  @POST('/api/v1/bug-reports')
  Future<SubmitBugReportResponseDto> submitBugReport(
    @Body() SubmitBugReportRequestDto request,
  );

  @POST('/api/v1/images/bug-report/upload-url')
  Future<UploadBugReportImageResponseDto> getBugReportImageUploadUrl(
    @Body() UploadBugReportImageRequestDto request,
  );

  @POST('/api/v1/key-transfer/create')
  Future<CreateKeyTransferResponseDto> createKeyTransfer();

  @POST('/api/v1/key-transfer/validate')
  Future<ValidateKeyTransferResponseDto> validateKeyTransferToken(
    @Body() ValidateKeyTransferRequestDto request,
  );

  @POST('/api/v1/key-transfer/complete')
  Future<CompleteKeyTransferResponseDto> completeKeyTransfer(
    @Body() CompleteKeyTransferRequestDto request,
  );

  @GET('/api/v1/leaderboard')
  Future<LeaderboardResponseDto> getLeaderboard(
    @Query('offset') int offset,
    @Query('limit') int limit,
  );

  @GET('/api/v1/leaderboard/my-rank')
  Future<LeaderboardMyRankResponseDto> getMyLeaderboardRank();

  @GET('/api/v1/users/{userId}/equipment')
  Future<UserEquipmentResponseDto> getUserEquipment(
    @Path('userId') String userId,
  );

  @GET('/api/v1/arena/matchmake')
  Future<UserEquipmentResponseDto> getArenaMatchmake();

  @GET('/api/v1/arena/charges')
  Future<GetArenaChargesResponseDto> getArenaCharges();

  // Deducts gold and records the purchase atomically server-side.
  // Response has fresh gold + charge counts.
  @POST('/api/v1/arena/purchase-entry')
  Future<PurchaseArenaEntryResponseDto> purchaseArenaEntry(
    @Body() PurchaseArenaEntryRequestDto request,
  );

  @GET('/api/v1/achievements/unlock-percentages')
  Future<List<AchievementUnlockPercentageDto>>
  getAchievementUnlockPercentages();

  @GET('/api/v1/whats-new')
  Future<WhatsNewResponseDto> getWhatsNewItems();
}
