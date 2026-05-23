using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Leaderboard;
using Scope.Application.Handlers.Leaderboard.GetLeaderboardPage;
using Scope.Application.Handlers.Leaderboard.GetMyRank;
using Scope.Application.Handlers.Leaderboard.GetUserEquipment;
using Scope.Application.Services;

namespace Scope.Api.Controllers.Leaderboard;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}")]
public class LeaderboardController(IMediator mediator, ICurrentUserService currentUserService)
    : ControllerBase
{
    [HttpGet("leaderboard")]
    [ProducesResponseType(typeof(LeaderboardResponseDto), 200)]
    public async Task<ActionResult<LeaderboardResponseDto>> GetLeaderboard(
        [FromQuery] int offset = 0,
        [FromQuery] int limit = 10
    )
    {
        var query = new GetLeaderboardPageQuery { Offset = offset, Limit = limit };
        var result = await mediator.Send(query);

        var response = new LeaderboardResponseDto
        {
            Entries = result
                .Entries.Select(e => new LeaderboardEntryResponseDto
                {
                    Id = e.Id,
                    UserName = e.UserName,
                    Rank = e.Rank,
                    ExpAmount = e.ExpAmount,
                    Level = e.Level,
                    AvatarClass = e.AvatarClass,
                    ProfilePictureFilename = e.ProfilePictureFilename,
                    Armor = e.Armor,
                    Strength = e.Strength,
                    Intelligence = e.Intelligence,
                    Speed = e.Speed,
                    Luck = e.Luck,
                    Vitality = e.Vitality,
                    CreatedAt = e.CreatedAt,
                })
                .ToList(),
            TotalCount = result.TotalCount,
        };

        return Ok(response);
    }

    [HttpGet("leaderboard/my-rank")]
    [ProducesResponseType(typeof(LeaderboardMyRankResponseDto), 200)]
    public async Task<ActionResult<LeaderboardMyRankResponseDto>> GetMyRank()
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var query = new GetMyRankQuery { UserId = userId };
        var result = await mediator.Send(query);

        return Ok(
            new LeaderboardMyRankResponseDto
            {
                Rank = result.Rank,
                TotalPlayers = result.TotalPlayers,
            }
        );
    }

    [HttpGet("users/{userId}/equipment")]
    [ProducesResponseType(typeof(UserEquipmentResponseDto), 200)]
    public async Task<ActionResult<UserEquipmentResponseDto>> GetUserEquipment(string userId)
    {
        var result = await mediator.Send(new GetUserEquipmentQuery { UserId = userId });

        var response = new UserEquipmentResponseDto
        {
            Id = result.Id,
            UserName = result.UserName,
            ExpAmount = result.ExpAmount,
            AvatarClass = result.AvatarClass,
            ProfilePictureFilename = result.ProfilePictureFilename,
            Armor = result.Armor,
            Strength = result.Strength,
            Intelligence = result.Intelligence,
            Speed = result.Speed,
            Luck = result.Luck,
            Vitality = result.Vitality,
            RealLifeStrength = result.RealLifeStrength,
            RealLifeIntelligence = result.RealLifeIntelligence,
            RealLifeSocial = result.RealLifeSocial,
            RealLifeVitality = result.RealLifeVitality,
            RealLifeClarity = result.RealLifeClarity,
            RealLifeCharisma = result.RealLifeCharisma,
            RealLifeWillpower = result.RealLifeWillpower,
            EquippedItems = result
                .EquippedItems.Select(e => new UserEquippedItemResponseDto
                {
                    Id = e.Id,
                    Slot = e.Slot,
                    ItemInstanceId = e.ItemInstanceId,
                    ItemName = e.ItemName,
                    ItemDescription = e.ItemDescription,
                    ImagePath = e.ImagePath,
                    ImageUrl = e.ImageUrl,
                    ItemType = e.ItemType,
                    Rarity = e.Rarity,
                    ItemLevel = e.ItemLevel,
                    BuyPrice = e.BuyPrice,
                    BaseStats = e.BaseStats,
                    BonusStats = e.BonusStats,
                })
                .ToList(),
        };

        return Ok(response);
    }
}
