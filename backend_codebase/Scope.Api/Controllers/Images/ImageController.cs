using Asp.Versioning;
using AutoMapper;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Images;
using Scope.Application.Handlers.Images.ConfirmHabitBannerUpload;
using Scope.Application.Handlers.Images.ConfirmProfilePictureUpload;
using Scope.Application.Handlers.Images.ConfirmWishlistItemImageUpload;
using Scope.Application.Handlers.Images.GetHabitBannerDownloadUrl;
using Scope.Application.Handlers.Images.GetProfilePictureDownloadUrl;
using Scope.Application.Handlers.Images.GetWishlistItemImageDownloadUrl;
using Scope.Application.Handlers.Images.UploadHabitBanner;
using Scope.Application.Handlers.Images.UploadProfilePicture;
using Scope.Application.Handlers.Images.UploadWishlistItemImage;
using Scope.Application.Services;

namespace Scope.Api.Controllers.Images;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/images")]
public class ImageController(
    IMediator mediator,
    IMapper mapper,
    ICurrentUserService currentUserService
) : ControllerBase
{
    [HttpPost("profile-picture/upload-url")]
    [ProducesResponseType(typeof(UploadProfilePictureResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<UploadProfilePictureResponseDto>> UploadProfilePicture(
        [FromBody] UploadProfilePictureRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<UploadProfilePictureCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<UploadProfilePictureResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("profile-picture/confirm-upload")]
    [ProducesResponseType(typeof(ConfirmProfilePictureUploadResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<
        ActionResult<ConfirmProfilePictureUploadResponseDto>
    > ConfirmProfilePictureUpload([FromBody] ConfirmProfilePictureUploadRequestDto requestDto)
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<ConfirmProfilePictureUploadCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<ConfirmProfilePictureUploadResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("habit-banner/upload-url")]
    [ProducesResponseType(typeof(UploadHabitBannerResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<UploadHabitBannerResponseDto>> UploadHabitBanner(
        [FromBody] UploadHabitBannerRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<UploadHabitBannerCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<UploadHabitBannerResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("habit-banner/confirm-upload")]
    [ProducesResponseType(typeof(ConfirmHabitBannerUploadResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<ConfirmHabitBannerUploadResponseDto>> ConfirmHabitBannerUpload(
        [FromBody] ConfirmHabitBannerUploadRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<ConfirmHabitBannerUploadCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<ConfirmHabitBannerUploadResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("profile-picture/download-url")]
    [ProducesResponseType(typeof(GetProfilePictureDownloadUrlResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<
        ActionResult<GetProfilePictureDownloadUrlResponseDto>
    > GetProfilePictureDownloadUrl([FromBody] GetProfilePictureDownloadUrlRequestDto requestDto)
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<GetProfilePictureDownloadUrlCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<GetProfilePictureDownloadUrlResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("habit-banner/download-url")]
    [ProducesResponseType(typeof(GetHabitBannerDownloadUrlResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<GetHabitBannerDownloadUrlResponseDto>> GetHabitBannerDownloadUrl(
        [FromBody] GetHabitBannerDownloadUrlRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<GetHabitBannerDownloadUrlCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<GetHabitBannerDownloadUrlResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("wishlist-item/upload-url")]
    [ProducesResponseType(typeof(UploadWishlistItemImageResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<UploadWishlistItemImageResponseDto>> UploadWishlistItemImage(
        [FromBody] UploadWishlistItemImageRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<UploadWishlistItemImageCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<UploadWishlistItemImageResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("wishlist-item/confirm-upload")]
    [ProducesResponseType(typeof(ConfirmWishlistItemImageUploadResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<
        ActionResult<ConfirmWishlistItemImageUploadResponseDto>
    > ConfirmWishlistItemImageUpload([FromBody] ConfirmWishlistItemImageUploadRequestDto requestDto)
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<ConfirmWishlistItemImageUploadCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<ConfirmWishlistItemImageUploadResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("wishlist-item/download-url")]
    [ProducesResponseType(typeof(GetWishlistItemImageDownloadUrlResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<
        ActionResult<GetWishlistItemImageDownloadUrlResponseDto>
    > GetWishlistItemImageDownloadUrl(
        [FromBody] GetWishlistItemImageDownloadUrlRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<GetWishlistItemImageDownloadUrlCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<GetWishlistItemImageDownloadUrlResponseDto>(result);

        return Ok(response);
    }
}
