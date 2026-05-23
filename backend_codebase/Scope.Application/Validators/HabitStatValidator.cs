using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Validators;

public static class HabitStatValidator
{
    private const int MaxGoodHabitStatSum = 5;
    private const int MinBadHabitStatValue = -10;

    // Good habits want each stat 0 or positive, total at most 5. Bad habits
    // want each stat 0 or negative, at least -10. Throws DomainException
    // with InvalidHabitStats on any violation.
    public static void Validate(
        bool isBadHabit,
        int? statStrength,
        int? statIntelligence,
        int? statSocial,
        int? statVitality,
        int? statClarity,
        int? statCharisma = null,
        int? statWillpower = null
    )
    {
        var stats = new[]
        {
            statStrength ?? 0,
            statIntelligence ?? 0,
            statSocial ?? 0,
            statVitality ?? 0,
            statClarity ?? 0,
            statCharisma ?? 0,
            statWillpower ?? 0,
        };

        if (isBadHabit)
        {
            foreach (var stat in stats)
            {
                if (stat > 0)
                {
                    throw new DomainException(
                        "Bad habit stats must be 0 or negative",
                        400,
                        ErrorCodes.InvalidHabitStats
                    );
                }

                if (stat < MinBadHabitStatValue)
                {
                    throw new DomainException(
                        $"Bad habit stats cannot be less than {MinBadHabitStatValue}",
                        400,
                        ErrorCodes.InvalidHabitStats
                    );
                }
            }
        }
        else
        {
            foreach (var stat in stats)
            {
                if (stat < 0)
                {
                    throw new DomainException(
                        "Good habit stats must be 0 or positive",
                        400,
                        ErrorCodes.InvalidHabitStats
                    );
                }
            }

            var sum = stats.Sum();
            if (sum > MaxGoodHabitStatSum)
            {
                throw new DomainException(
                    $"Good habit stat total cannot exceed {MaxGoodHabitStatSum}",
                    400,
                    ErrorCodes.InvalidHabitStats
                );
            }
        }
    }
}
