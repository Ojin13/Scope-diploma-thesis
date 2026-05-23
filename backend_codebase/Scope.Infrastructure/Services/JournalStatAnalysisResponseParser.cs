using System.Text.Json;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Infrastructure.Services;

internal static class JournalStatAnalysisResponseParser
{
    private static readonly string[] RequiredStatProperties =
    [
        "Strength",
        "Intelligence",
        "Social",
        "Vitality",
        "Clarity",
        "Charisma",
        "Willpower",
    ];

    private static readonly HashSet<string> RequiredStatPropertiesSet = new(
        RequiredStatProperties,
        StringComparer.Ordinal
    );

    internal static JournalStatAnalysisParsedStats ParseAndValidate(string? responseText)
    {
        if (string.IsNullOrWhiteSpace(responseText))
        {
            throw new DomainException(
                "Journal AI returned an empty response",
                502,
                ErrorCodes.JournalAnalysisInvalidResult
            );
        }

        try
        {
            using var document = JsonDocument.Parse(responseText);
            var root = document.RootElement;
            if (root.ValueKind != JsonValueKind.Object)
            {
                throw new DomainException(
                    "Journal AI response must be a JSON object",
                    502,
                    ErrorCodes.JournalAnalysisInvalidResult
                );
            }

            var properties = root.EnumerateObject()
                .Select(prop => prop.Name)
                .ToHashSet(StringComparer.Ordinal);
            if (
                properties.Count != RequiredStatProperties.Length
                || !RequiredStatPropertiesSet.SetEquals(properties)
            )
            {
                throw new DomainException(
                    "Journal AI response must include exactly seven stat fields",
                    502,
                    ErrorCodes.JournalAnalysisInvalidResult
                );
            }

            var strength = ReadInt(root, "Strength");
            var intelligence = ReadInt(root, "Intelligence");
            var social = ReadInt(root, "Social");
            var vitality = ReadInt(root, "Vitality");
            var clarity = ReadInt(root, "Clarity");
            var charisma = ReadInt(root, "Charisma");
            var willpower = ReadInt(root, "Willpower");

            ValidateRanges(strength, intelligence, social, vitality, clarity, charisma, willpower);

            var net = strength + intelligence + social + vitality + clarity + charisma + willpower;

            var statsChanged =
                strength != 0
                || intelligence != 0
                || social != 0
                || vitality != 0
                || clarity != 0
                || charisma != 0
                || willpower != 0;

            return new JournalStatAnalysisParsedStats
            {
                Strength = strength,
                Intelligence = intelligence,
                Social = social,
                Vitality = vitality,
                Clarity = clarity,
                Charisma = charisma,
                Willpower = willpower,
                StatsChanged = statsChanged,
                TotalNetChange = net,
            };
        }
        catch (DomainException)
        {
            throw;
        }
        catch (Exception ex)
        {
            throw new DomainException(
                $"Journal AI JSON parse failed: {ex.Message}",
                502,
                ErrorCodes.JournalAnalysisInvalidResult
            );
        }
    }

    private static int ReadInt(JsonElement root, string propertyName)
    {
        if (!root.TryGetProperty(propertyName, out var prop))
        {
            throw new DomainException(
                $"Journal AI response is missing '{propertyName}'",
                502,
                ErrorCodes.JournalAnalysisInvalidResult
            );
        }

        if (prop.ValueKind != JsonValueKind.Number || !prop.TryGetInt32(out var value))
        {
            throw new DomainException(
                $"Journal AI response field '{propertyName}' must be an integer",
                502,
                ErrorCodes.JournalAnalysisInvalidResult
            );
        }

        return value;
    }

    private static void ValidateRanges(params int[] values)
    {
        if (values.Any(value => value is < -5 or > 5))
        {
            throw new DomainException(
                "Journal AI response contains out-of-range score",
                502,
                ErrorCodes.JournalAnalysisInvalidResult
            );
        }
    }
}

internal record JournalStatAnalysisParsedStats
{
    public required int Strength { get; init; }
    public required int Intelligence { get; init; }
    public required int Social { get; init; }
    public required int Vitality { get; init; }
    public required int Clarity { get; init; }
    public required int Charisma { get; init; }
    public required int Willpower { get; init; }
    public required bool StatsChanged { get; init; }
    public required int TotalNetChange { get; init; }
}
