using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Domain;
using Scope.Domain.Entities.Users;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.CreateUser;

public class CreateUserCommandHandler(
    IUnitOfWork unitOfWork,
    ILogger<CreateUserCommandHandler> logger
) : IRequestHandler<CreateUserCommand, CreateUserCommandResult>
{
    // Max plausible age for BirthYear validation, anything older is bad input.
    private const int MaxAgeYears = 150;

    public async Task<CreateUserCommandResult> Handle(
        CreateUserCommand request,
        CancellationToken cancellationToken
    )
    {
        if (await unitOfWork.Users.ExistsByEmailAsync(request.Email))
        {
            throw new DomainException(
                $"User with email {request.Email} already exists",
                409,
                ErrorCodes.UserAlreadyExists
            );
        }

        if (request.BirthYear is { } birthYear)
        {
            var currentYear = DateTime.UtcNow.Year;
            var minYear = currentYear - MaxAgeYears;
            if (birthYear < minYear || birthYear > currentYear)
            {
                throw new DomainException(
                    $"BirthYear must be between {minYear} and {currentYear}",
                    400,
                    ErrorCodes.InvalidRequest
                );
            }
        }

        var user = new User
        {
            Id = request.Id,
            UserName = request.UserName,
            Email = request.Email,
            IsAnonymous = request.IsAnonymous,
            ProfilePictureFilename = request.ProfilePictureFilename,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
            EncryptedEncryptionKey = request.EncryptedEncryptionKey,
            HmacKey = request.HmacKey,
            GoldAmount = 0,
            Gender = request.Gender,
            BirthYear = request.BirthYear,
        };

        await unitOfWork.Users.AddAsync(user);

        await unitOfWork.CompleteAsync();

        logger.LogInformation("Created user {UserId} with email {Email}", user.Id, user.Email);

        return new CreateUserCommandResult { UserId = user.Id };
    }
}
