using AutoMapper;
using Scope.Api.DTO.BugReports;
using Scope.Api.DTO.Events;
using Scope.Api.DTO.Habits;
using Scope.Api.DTO.Images;
using Scope.Api.DTO.KeyTransfer;
using Scope.Api.DTO.Users;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.ArchivePublishedHabit;
using Scope.Application.Handlers.BugReports.SubmitBugReport;
using Scope.Application.Handlers.CreateUser;
using Scope.Application.Handlers.GetAllCustomPremadeHabits;
using Scope.Application.Handlers.GetUserById;
using Scope.Application.Handlers.Images.ConfirmHabitBannerUpload;
using Scope.Application.Handlers.Images.ConfirmProfilePictureUpload;
using Scope.Application.Handlers.Images.ConfirmWishlistItemImageUpload;
using Scope.Application.Handlers.Images.GetHabitBannerDownloadUrl;
using Scope.Application.Handlers.Images.GetProfilePictureDownloadUrl;
using Scope.Application.Handlers.Images.GetWishlistItemImageDownloadUrl;
using Scope.Application.Handlers.Images.UploadBugReportImage;
using Scope.Application.Handlers.Images.UploadHabitBanner;
using Scope.Application.Handlers.Images.UploadProfilePicture;
using Scope.Application.Handlers.Images.UploadWishlistItemImage;
using Scope.Application.Handlers.KeyTransfer.CompleteKeyTransfer;
using Scope.Application.Handlers.KeyTransfer.CreateKeyTransfer;
using Scope.Application.Handlers.KeyTransfer.ValidateKeyTransfer;
using Scope.Application.Handlers.PublishHabit;
using Scope.Application.Handlers.UpdatePublishedHabit;
using Scope.Application.Handlers.UploadUserEvents;
using Scope.Application.Handlers.Users.GetBatchUsers;
using Scope.Application.Handlers.Users.GetCurrentUser;

namespace Scope.Api.Mappings;

// AutoMapper mappings for non sync endpoints. Sync uses the Data types
// directly and skips AutoMapper, so nothing here covers sync payloads.
public class CommandMappingProfile : Profile
{
    public CommandMappingProfile()
    {
        CreateMap<CreateUserRequestDto, CreateUserCommand>();
        CreateMap<CreateUserCommandResult, CreateUserResponseDto>();
        CreateMap<GetUserByIdResult, UserData>();
        CreateMap<GetCurrentUserResult, UserData>();
        CreateMap<GetBatchUsersResult, GetBatchUsersResponseDto>();
        CreateMap<BatchUserItem, BatchUserDto>();

        CreateMap<UserEventDto, UserEventData>();

        CreateMap<PublishHabitRequestDto, PublishHabitCommand>()
            .ForMember(dest => dest.UserId, opt => opt.Ignore());
        CreateMap<PublishHabitUnitDto, PublishHabitUnitData>();
        CreateMap<PublishHabitIntervalDto, PublishHabitIntervalData>();
        CreateMap<PublishHabitResult, PublishHabitResponseDto>();

        CreateMap<GetAllCustomPremadeHabitsResult, GetAllCustomPremadeHabitsResponseDto>();
        CreateMap<CustomPremadeHabitData, CustomPremadeHabitDto>();
        CreateMap<CustomPremadeHabitUnitData, CustomPremadeHabitUnitDto>();
        CreateMap<CustomPremadeHabitIntervalData, CustomPremadeHabitIntervalDto>();

        CreateMap<UpdatePublishedHabitRequestDto, UpdatePublishedHabitCommand>()
            .ForMember(dest => dest.UserId, opt => opt.Ignore());
        CreateMap<UpdatePublishedHabitIntervalDto, UpdatePublishedHabitIntervalData>();
        CreateMap<UpdatePublishedHabitResult, UpdatePublishedHabitResponseDto>();

        CreateMap<ArchivePublishedHabitResult, ArchivePublishedHabitResponseDto>();

        CreateMap<UploadProfilePictureRequestDto, UploadProfilePictureCommand>();
        CreateMap<UploadProfilePictureResult, UploadProfilePictureResponseDto>();

        CreateMap<ConfirmProfilePictureUploadRequestDto, ConfirmProfilePictureUploadCommand>();
        CreateMap<ConfirmProfilePictureUploadResult, ConfirmProfilePictureUploadResponseDto>();

        CreateMap<UploadHabitBannerRequestDto, UploadHabitBannerCommand>();
        CreateMap<UploadHabitBannerResult, UploadHabitBannerResponseDto>();

        CreateMap<ConfirmHabitBannerUploadRequestDto, ConfirmHabitBannerUploadCommand>();
        CreateMap<ConfirmHabitBannerUploadResult, ConfirmHabitBannerUploadResponseDto>();

        CreateMap<GetProfilePictureDownloadUrlRequestDto, GetProfilePictureDownloadUrlCommand>();
        CreateMap<GetProfilePictureDownloadUrlResult, GetProfilePictureDownloadUrlResponseDto>();

        CreateMap<GetHabitBannerDownloadUrlRequestDto, GetHabitBannerDownloadUrlCommand>();
        CreateMap<GetHabitBannerDownloadUrlResult, GetHabitBannerDownloadUrlResponseDto>();

        CreateMap<UploadWishlistItemImageRequestDto, UploadWishlistItemImageCommand>();
        CreateMap<UploadWishlistItemImageResult, UploadWishlistItemImageResponseDto>();

        CreateMap<
            ConfirmWishlistItemImageUploadRequestDto,
            ConfirmWishlistItemImageUploadCommand
        >();
        CreateMap<
            ConfirmWishlistItemImageUploadResult,
            ConfirmWishlistItemImageUploadResponseDto
        >();

        CreateMap<
            GetWishlistItemImageDownloadUrlRequestDto,
            GetWishlistItemImageDownloadUrlCommand
        >();
        CreateMap<
            GetWishlistItemImageDownloadUrlResult,
            GetWishlistItemImageDownloadUrlResponseDto
        >();

        CreateMap<UploadBugReportImageRequestDto, UploadBugReportImageCommand>();
        CreateMap<UploadBugReportImageResult, UploadBugReportImageResponseDto>();

        CreateMap<SubmitBugReportRequestDto, SubmitBugReportCommand>();
        CreateMap<SubmitBugReportResult, SubmitBugReportResponseDto>();

        CreateMap<CreateKeyTransferResult, CreateKeyTransferResponseDto>();
        CreateMap<ValidateKeyTransferResult, ValidateKeyTransferResponseDto>();
        CreateMap<CompleteKeyTransferResult, CompleteKeyTransferResponseDto>();
    }
}
