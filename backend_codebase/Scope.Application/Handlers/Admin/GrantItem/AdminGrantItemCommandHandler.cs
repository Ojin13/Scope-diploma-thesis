using System.Text.Json;
using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Domain;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Admin.GrantItem;

public class AdminGrantItemCommandHandler(
    IUnitOfWork unitOfWork,
    ILogger<AdminGrantItemCommandHandler> logger
) : IRequestHandler<AdminGrantItemCommand, AdminGrantItemCommandResult>
{
    // Mirrors the client GameStatKey enum. Keys are validated up front so
    // a typo from the operator does not turn into a client crash later.
    private static readonly HashSet<string> AllowedStatKeys = new()
    {
        "attackPower",
        "magicPower",
        "armorPoints",
        "magicDefensePoints",
        "maxHp",
        "speedPoints",
        "luckPoints",
    };

    private const int MaxNameLength = 512;
    private const int MaxDescriptionLength = 2048;
    private const int MaxImagePathLength = 1024;
    private const int MaxImageUrlLength = 1024;
    private const int MaxStatJsonLength = 4096;

    public async Task<AdminGrantItemCommandResult> Handle(
        AdminGrantItemCommand request,
        CancellationToken cancellationToken
    )
    {
        Validate(request);

        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);
        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        if (user.IsAnonymous)
        {
            throw new DomainException(
                "Cannot grant items to anonymous users",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        // Skip the grant when the target has a future reset pending,
        // otherwise the new rows would be wiped on the next reset sync.
        if (user.ResetAt.HasValue && user.ResetAt.Value > DateTime.UtcNow)
        {
            throw new DomainException(
                "Target user has a pending reset, gift would be wiped",
                409,
                ErrorCodes.InvalidRequest
            );
        }

        var baseStatsJson = SerializeStats(request.BaseStats, nameof(request.BaseStats));
        var bonusStatsJson = SerializeStats(request.BonusStats, nameof(request.BonusStats));

        var now = DateTime.UtcNow;
        var itemInstanceId = Guid.NewGuid().ToString();
        var inventoryEntryId = Guid.NewGuid().ToString();

        var itemInstance = new ItemInstance
        {
            Id = itemInstanceId,
            UserId = request.UserId,
            Name = request.Name,
            Description = request.Description,
            ImagePath = request.ImagePath,
            ImageUrl = request.ImageUrl,
            ItemType = request.ItemType,
            Rarity = request.Rarity,
            ItemLevel = request.ItemLevel,
            BuyPrice = request.BuyPrice,
            BaseStats = baseStatsJson,
            BonusStats = bonusStatsJson,
            CreatedAt = now,
            UpdatedAt = now,
            IsDeleted = false,
        };

        var inventoryEntry = new InventoryEntry
        {
            Id = inventoryEntryId,
            UserId = request.UserId,
            ItemId = itemInstanceId,
            CreatedAt = now,
            UpdatedAt = now,
            IsDeleted = false,
        };

        await unitOfWork.ItemInstances.AddRangeAsync(new[] { itemInstance });
        await unitOfWork.InventoryEntries.AddRangeAsync(new[] { inventoryEntry });
        await unitOfWork.CompleteAsync();

        // Audit log: ids, type, rarity, level only. No name, description, or
        // stats values, those would leak content into the log file.
        logger.LogInformation(
            "Admin grant item: granted item {ItemInstanceId} (type={ItemType}, rarity={Rarity}, level={ItemLevel}) to user {UserId}",
            itemInstanceId,
            request.ItemType,
            request.Rarity,
            request.ItemLevel,
            request.UserId
        );

        return new AdminGrantItemCommandResult
        {
            ItemInstanceId = itemInstanceId,
            InventoryEntryId = inventoryEntryId,
        };
    }

    private static void Validate(AdminGrantItemCommand request)
    {
        if (string.IsNullOrWhiteSpace(request.Name) || request.Name.Length > MaxNameLength)
        {
            throw new DomainException(
                "Name is required and must be at most 512 characters",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        if (
            string.IsNullOrWhiteSpace(request.Description)
            || request.Description.Length > MaxDescriptionLength
        )
        {
            throw new DomainException(
                "Description is required and must be at most 2048 characters",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        if (request.ImagePath.Length > MaxImagePathLength)
        {
            throw new DomainException(
                "ImagePath must be at most 1024 characters",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        if (request.ImageUrl != null && request.ImageUrl.Length > MaxImageUrlLength)
        {
            throw new DomainException(
                "ImageUrl must be at most 1024 characters",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        if (request.ItemLevel < 1)
        {
            throw new DomainException(
                "ItemLevel must be at least 1",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        if (request.BuyPrice < 0)
        {
            throw new DomainException(
                "BuyPrice cannot be negative",
                400,
                ErrorCodes.InvalidRequest
            );
        }
    }

    private static string SerializeStats(Dictionary<string, int> stats, string fieldName)
    {
        foreach (var key in stats.Keys)
        {
            if (!AllowedStatKeys.Contains(key))
            {
                throw new DomainException(
                    $"Unknown stat key in {fieldName}: {key}",
                    400,
                    ErrorCodes.InvalidRequest
                );
            }
        }

        var json = JsonSerializer.Serialize(stats);

        if (json.Length > MaxStatJsonLength)
        {
            throw new DomainException(
                $"{fieldName} exceeds maximum serialized size",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        return json;
    }
}
