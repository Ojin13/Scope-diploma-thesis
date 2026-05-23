using Asp.Versioning;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.Arena;
using Scope.Api.DTO.Leaderboard;
using Scope.Application.Handlers.Arena.GetArenaCharges;
using Scope.Application.Handlers.Arena.GetArenaMatchmake;
using Scope.Application.Handlers.Arena.PurchaseArenaEntry;

namespace Scope.Api.Controllers.Arena;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}")]
public class ArenaController(IMediator mediator) : ControllerBase
{
    [HttpGet("arena/matchmake")]
    [ProducesResponseType(typeof(UserEquipmentResponseDto), 200)]
    public async Task<ActionResult<UserEquipmentResponseDto>> Matchmake()
    {
        var result = await mediator.Send(new GetArenaMatchmakeQuery());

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

    [HttpGet("arena/charges")]
    [ProducesResponseType(typeof(GetArenaChargesResponseDto), 200)]
    public async Task<ActionResult<GetArenaChargesResponseDto>> GetCharges()
    {
        var result = await mediator.Send(new GetArenaChargesQuery());
        return Ok(new GetArenaChargesResponseDto { Charges = MapCharges(result) });
    }

    [HttpPost("arena/purchase-entry")]
    [ProducesResponseType(typeof(PurchaseArenaEntryResponseDto), 200)]
    public async Task<ActionResult<PurchaseArenaEntryResponseDto>> PurchaseEntry(
        [FromBody] PurchaseArenaEntryRequestDto request
    )
    {
        var result = await mediator.Send(
            new PurchaseArenaEntryCommand
            {
                IdempotencyKey = request.IdempotencyKey,
                Cost = request.Cost,
            }
        );

        return Ok(
            new PurchaseArenaEntryResponseDto
            {
                GoldAmount = result.GoldAmount,
                SilverAmount = result.SilverAmount,
                Charges = MapCharges(result.Charges),
            }
        );
    }

    private static ArenaChargesDto MapCharges(GetArenaChargesResult result) =>
        new()
        {
            Free = result.Free,
            Purchased = result.Purchased,
            Used = result.Used,
            Available = result.Available,
            HasJournalEntryToday = result.HasJournalEntryToday,
        };
}
