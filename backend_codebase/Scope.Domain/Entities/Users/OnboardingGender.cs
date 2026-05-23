namespace Scope.Domain.Entities.Users;

// Mirrors the Flutter enum. Stored as int, serialized as a camelCase
// string on the wire so both sides agree on the allowed values.
public enum OnboardingGender
{
    Male = 0,
    Female = 1,
    Other = 2,
}
