namespace Scope.Domain.Entities.Events;

// Events are transient. They get processed and confirmed on arrival and
// are never stored on the backend.
public enum UserEventType
{
    // User added or removed a habit based on a premade one.
    PremadeHabitChange = 0,

    // Reward grant, carries gold and xp amounts with a reason.
    GrantReward = 1,

    // User finished the onboarding checklist, no payload.
    ChecklistCompleted = 2,

    UsernameChanged = 3,

    // Skill point allocation update, server checks the total against
    // the budget derived from the user level.
    IdentityAttributesUpdated = 4,

    // Real life stat update, values come from client side computation.
    RealLifeStatsUpdated = 5,

    // User cloned or deleted a premade goal.
    PremadeGoalChange = 6,
}
