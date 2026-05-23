using AutoMapper;
using Scope.Application.DataContracts;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.SyncChanges.Services;

// Pulls in any custom premade habits (plus their template units and
// intervals) that synced habits reference but the client didn't include.
// Clients can't save a habit whose PremadeHabitId FK target is missing
// locally, so the server resolves the dependency closure for them.
//
// Mutates the passed lists in place, the caller owns them. Global units
// are filtered out: clients ship with them pre-seeded, so sending them
// again is wasted bandwidth.
public sealed class PremadeHabitDependencyAugmenter(IUnitOfWork unitOfWork, IMapper mapper)
{
    public async Task AugmentAsync(
        List<HabitData> syncedHabits,
        List<PremadeHabitData> syncedPremadeHabits,
        List<HabitUnitData> syncedHabitUnits,
        List<HabitIntervalData> syncedHabitIntervals,
        CancellationToken cancellationToken
    )
    {
        var referencedPremadeHabitIds = syncedHabits
            .Where(h => !string.IsNullOrEmpty(h.PremadeHabitId))
            .Select(h => h.PremadeHabitId!)
            .Distinct()
            .ToHashSet();

        var alreadySyncedPremadeHabitIds = syncedPremadeHabits.Select(p => p.Id).ToHashSet();
        referencedPremadeHabitIds.ExceptWith(alreadySyncedPremadeHabitIds);

        if (!referencedPremadeHabitIds.Any())
        {
            return;
        }

        var linkedCustomPremadeHabits = await unitOfWork.PremadeHabits.GetByIdsAsync(
            referencedPremadeHabitIds
        );
        syncedPremadeHabits.AddRange(
            linkedCustomPremadeHabits.Select(p => mapper.Map<PremadeHabitData>(p))
        );

        var alreadySyncedUnitIds = syncedHabitUnits.Select(u => u.Id).ToHashSet();
        var alreadySyncedIntervalIds = syncedHabitIntervals.Select(i => i.Id).ToHashSet();

        var neededUnitIds = linkedCustomPremadeHabits
            .Select(p => p.UnitId)
            .Where(id => !string.IsNullOrEmpty(id) && !alreadySyncedUnitIds.Contains(id))
            .Distinct()
            .ToList();

        var neededIntervalIds = linkedCustomPremadeHabits
            .Select(p => p.IntervalId)
            .Where(id => !string.IsNullOrEmpty(id) && !alreadySyncedIntervalIds.Contains(id))
            .Distinct()
            .ToList();

        if (neededUnitIds.Any())
        {
            var missingUnits = await unitOfWork.HabitUnits.GetByIdsAsync(neededUnitIds);
            // Clients ship with all global default units, no need to resend.
            var nonGlobalMissingUnits = missingUnits.Where(u => !u.IsGlobal).ToList();
            syncedHabitUnits.AddRange(
                nonGlobalMissingUnits.Select(u => mapper.Map<HabitUnitData>(u))
            );
        }

        if (neededIntervalIds.Any())
        {
            var missingIntervals = await unitOfWork.HabitIntervals.GetByIdsAsync(neededIntervalIds);
            syncedHabitIntervals.AddRange(
                missingIntervals.Select(i => mapper.Map<HabitIntervalData>(i))
            );
        }
    }
}
