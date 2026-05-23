using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Leaderboard.GetUserEquipment;

public class GetUserEquipmentQueryHandler(
    IUnitOfWork unitOfWork,
    ILogger<GetUserEquipmentQueryHandler> logger
) : IRequestHandler<GetUserEquipmentQuery, GetUserEquipmentResult>
{
    public async Task<GetUserEquipmentResult> Handle(
        GetUserEquipmentQuery request,
        CancellationToken cancellationToken
    )
    {
        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);

        if (user == null)
        {
            throw new DomainException(
                $"User with ID {request.UserId} not found",
                404,
                ErrorCodes.UserNotFound
            );
        }

        var equippedItems = await unitOfWork.EquippedItems.GetByUserIdAsync(request.UserId);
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
                    ImageUrl = item.ImageUrl,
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
            "Retrieved equipment for user {UserId} ({ItemCount} items)",
            request.UserId,
            equippedItemDetails.Count
        );

        return new GetUserEquipmentResult
        {
            Id = user.Id,
            UserName = user.UserName,
            ExpAmount = user.ExpAmount,
            AvatarClass = user.AvatarClass,
            ProfilePictureFilename = user.ProfilePictureFilename,
            Armor = user.Armor,
            Strength = user.Strength,
            Intelligence = user.Intelligence,
            Speed = user.Speed,
            Luck = user.Luck,
            Vitality = user.Vitality,
            RealLifeStrength = user.RealLifeStrength,
            RealLifeIntelligence = user.RealLifeIntelligence,
            RealLifeSocial = user.RealLifeSocial,
            RealLifeVitality = user.RealLifeVitality,
            RealLifeClarity = user.RealLifeClarity,
            RealLifeCharisma = user.RealLifeCharisma,
            RealLifeWillpower = user.RealLifeWillpower,
            EquippedItems = equippedItemDetails,
        };
    }
}
