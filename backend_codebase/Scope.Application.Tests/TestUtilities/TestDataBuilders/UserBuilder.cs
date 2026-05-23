using Scope.Domain.Entities.Users;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class UserBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;
    private const string DefaultHmacKey = "dGVzdC1obWFjLWtleS0xMjM=";

    private string _id = Guid.NewGuid().ToString();
    private string _userName = "testuser";
    private string _email = "test@example.com";
    private bool _isAnonymous;
    private string? _profilePictureFilename;
    private string _encryptedEncryptionKey = "encrypted-key-123";
    private string _hmacKey = DefaultHmacKey;
    private int _goldAmount;
    private int _expAmount;
    private int _silverAmount;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;
    private DateTime? _resetAt;

    public UserBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public UserBuilder WithUserName(string userName)
    {
        _userName = userName;
        return this;
    }

    public UserBuilder WithEmail(string email)
    {
        _email = email;
        return this;
    }

    public UserBuilder WithIsAnonymous(bool isAnonymous)
    {
        _isAnonymous = isAnonymous;
        return this;
    }

    public UserBuilder WithProfilePictureFilename(string? filename)
    {
        _profilePictureFilename = filename;
        return this;
    }

    public UserBuilder WithEncryptedEncryptionKey(string key)
    {
        _encryptedEncryptionKey = key;
        return this;
    }

    public UserBuilder WithHmacKey(string hmacKey)
    {
        _hmacKey = hmacKey;
        return this;
    }

    public UserBuilder WithGoldAmount(int goldAmount)
    {
        _goldAmount = goldAmount;
        return this;
    }

    public UserBuilder WithExpAmount(int expAmount)
    {
        _expAmount = expAmount;
        return this;
    }

    public UserBuilder WithSilverAmount(int silverAmount)
    {
        _silverAmount = silverAmount;
        return this;
    }

    public UserBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public UserBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public UserBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public UserBuilder WithResetAt(DateTime? resetAt)
    {
        _resetAt = resetAt;
        return this;
    }

    public User Build() =>
        new()
        {
            Id = _id,
            UserName = _userName,
            Email = _email,
            IsAnonymous = _isAnonymous,
            ProfilePictureFilename = _profilePictureFilename,
            EncryptedEncryptionKey = _encryptedEncryptionKey,
            HmacKey = _hmacKey,
            GoldAmount = _goldAmount,
            ExpAmount = _expAmount,
            SilverAmount = _silverAmount,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
            ResetAt = _resetAt,
        };
}
