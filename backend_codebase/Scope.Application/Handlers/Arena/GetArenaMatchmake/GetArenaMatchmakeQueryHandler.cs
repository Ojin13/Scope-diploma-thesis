using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Handlers.Leaderboard.GetUserEquipment;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Arena.GetArenaMatchmake;

public class GetArenaMatchmakeQueryHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    ILogger<GetArenaMatchmakeQueryHandler> logger
) : IRequestHandler<GetArenaMatchmakeQuery, GetUserEquipmentResult>
{
    public async Task<GetUserEquipmentResult> Handle(
        GetArenaMatchmakeQuery request,
        CancellationToken cancellationToken
    )
    {
        var currentUserId =
            currentUserService.UserId
            ?? throw new DomainException("User is not authenticated", 401, ErrorCodes.Unauthorized);

        var currentUser =
            await unitOfWork.Users.GetByIdAsync(currentUserId)
            ?? throw new DomainException(
                $"Current user with ID {currentUserId} not found",
                404,
                ErrorCodes.UserNotFound
            );

        var recentOpponentIds = await unitOfWork.ArenaFights.GetRecentOpponentIdsAsync(
            currentUserId,
            count: 3,
            cancellationToken
        );

        var opponent = await unitOfWork.Users.GetRandomMatchmakeOpponentAsync(
            currentUserId,
            currentUser.ExpAmount,
            recentOpponentIds
        );

        if (opponent == null)
        {
            throw new DomainException(
                "No suitable arena opponent found",
                404,
                ErrorCodes.NoOpponentFound
            );
        }

        // Fetch opponent equipped items, same logic as GetUserEquipmentQueryHandler.
        var equippedItems = await unitOfWork.EquippedItems.GetByUserIdAsync(opponent.Id);
        var activeEquippedItems = equippedItems.Where(e => !e.IsDeleted).ToList();

        var itemInstanceIds = activeEquippedItems.Select(e => e.ItemInstanceId).ToList();
        var itemInstances =
            itemInstanceIds.Count > 0
                ? await unitOfWork.ItemInstances.GetByIdsAsync(itemInstanceIds)
                : [];

        var itemsById = itemInstances.Where(i => !i.IsDeleted).ToDictionary(i => i.Id);

        var equippedItemDetails = activeEquippedItems
            .Where(e => itemsById.ContainsKey(e.ItemInstanceId))
            .Select(e =>
            {
                var item = itemsById[e.ItemInstanceId];

                return new EquippedItemDetail
                {
                    Id = e.Id,
                    Slot = e.Slot,
                    ItemInstanceId = item.Id,
                    ItemName = item.Name,
                    ItemDescription = item.Description,
                    ImagePath = item.ImagePath,
                    ItemType = item.ItemType,
                    Rarity = item.Rarity,
                    ItemLevel = item.ItemLevel,
                    BuyPrice = item.BuyPrice,
                    BaseStats = item.BaseStats,
                    BonusStats = item.BonusStats,
                };
            })
            .ToList();

        logger.LogInformation(
            "Arena matchmake: found opponent {OpponentId} (EXP: {OpponentExp}) for user {UserId} (EXP: {UserExp})",
            opponent.Id,
            opponent.ExpAmount,
            currentUserId,
            currentUser.ExpAmount
        );

        return new GetUserEquipmentResult
        {
            Id = opponent.Id,
            UserName = opponent.UserName,
            ExpAmount = opponent.ExpAmount,
            AvatarClass = opponent.AvatarClass,
            ProfilePictureFilename = opponent.ProfilePictureFilename,
            Armor = opponent.Armor,
            Strength = opponent.Strength,
            Intelligence = opponent.Intelligence,
            Speed = opponent.Speed,
            Luck = opponent.Luck,
            Vitality = opponent.Vitality,
            RealLifeStrength = opponent.RealLifeStrength,
            RealLifeIntelligence = opponent.RealLifeIntelligence,
            RealLifeSocial = opponent.RealLifeSocial,
            RealLifeVitality = opponent.RealLifeVitality,
            RealLifeClarity = opponent.RealLifeClarity,
            RealLifeCharisma = opponent.RealLifeCharisma,
            RealLifeWillpower = opponent.RealLifeWillpower,
            EquippedItems = equippedItemDetails,
        };
    }
}
