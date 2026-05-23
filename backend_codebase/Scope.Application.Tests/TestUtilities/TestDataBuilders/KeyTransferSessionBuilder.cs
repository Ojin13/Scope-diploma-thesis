using Scope.Domain.Entities.KeyTransfer;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class KeyTransferSessionBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string _token = Guid.NewGuid().ToString();
    private string _userId = "user-1";
    private KeyTransferStatus _status = KeyTransferStatus.Pending;
    private DateTime _expiresAt = DefaultTimestamp.AddMinutes(5);
    private DateTime? _completedAt;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;

    public KeyTransferSessionBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public KeyTransferSessionBuilder WithToken(string token)
    {
        _token = token;
        return this;
    }

    public KeyTransferSessionBuilder WithUserId(string userId)
    {
        _userId = userId;
        return this;
    }

    public KeyTransferSessionBuilder WithStatus(KeyTransferStatus status)
    {
        _status = status;
        return this;
    }

    public KeyTransferSessionBuilder WithExpiresAt(DateTime expiresAt)
    {
        _expiresAt = expiresAt;
        return this;
    }

    public KeyTransferSessionBuilder WithCompletedAt(DateTime? completedAt)
    {
        _completedAt = completedAt;
        return this;
    }

    public KeyTransferSessionBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public KeyTransferSessionBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public KeyTransferSessionBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public KeyTransferSession Build() =>
        new()
        {
            Id = _id,
            Token = _token,
            UserId = _userId,
            Status = _status,
            ExpiresAt = _expiresAt,
            CompletedAt = _completedAt,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
