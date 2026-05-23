using Microsoft.EntityFrameworkCore;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.Unmute;

public static class UnmuteGoalSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedUnmuteGoals(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeGoalEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // ROOT CONTAINER
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.Root,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Unmute",
                    Description =
                        "You did not lose the ability to talk to people. You just stopped "
                        + "practicing. Three weeks of small daily reps to get your voice back, get "
                        + "comfortable starting conversations with strangers, and learn how to keep "
                        + "them going once they start. Nothing fake, no scripts, no manipulation "
                        + "tactics. Just you, trained back into someone who speaks up.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ImagePath = "lib/app/assets/images/goals/goal_unmute.png",
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 1: TAKE UP SPACE
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Take Up Space",
                    Description =
                        "Before you can start conversations with strangers, you need to "
                        + "stop whispering when you order coffee. This week is voice, eye contact, "
                        + "and physical presence - the foundation that most people skip. By the end "
                        + "of the week you will notice how much of your social hesitation was "
                        + "actually just being quiet enough to be missed.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_take_space.png",
                    ParentPremadeGoalId = UnmuteIds.Root,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    PremadeDungeonId = UnmuteIds.DungeonSilence,
                    NumberOfUsers = 0,
                },
                // Week 1 Day Containers
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Sound Check",
                    Description =
                        "Discover your speaking volume baseline and adjust it in one "
                        + "real interaction. Takes under 5 minutes.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W1,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Locked In",
                    Description =
                        "Train eye contact as a deliberate skill. Most social hesitation "
                        + "starts with breaking gaze too early.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W1,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Steady Signal",
                    Description =
                        "Adjust your speaking pace. Rushing words signals nervousness. "
                        + "Slowing down signals composure.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W1,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Full Frame",
                    Description =
                        "Posture shapes how others see you and how you feel. Today you "
                        + "fix the physical side of presence.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W1,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Open Frequency",
                    Description =
                        "Your first stranger interactions. Just greetings - not "
                        + "conversations. Five hellos and one real exchange with a service worker.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W1,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Full Broadcast",
                    Description =
                        "Combine everything from this week into one day. Volume, eye "
                        + "contact, pace, posture, and greeting strangers - all at once.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W1,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W1D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Transmission Log",
                    Description =
                        "Review your progress and set your intention for Week 2. Next "
                        + "week you start initiating conversations with strangers.",
                    Difficulty = 3,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W1,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2: FIRST CONTACT
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "First Contact",
                    Description =
                        "Now you make first contact with strangers. Not because you need "
                        + "something from them. Because initiating is a skill and you have stopped "
                        + "training it. Each day is one specific kind of rep, graduated from "
                        + "near-nothing to a real exchange. The goal is the initiation, not the "
                        + "outcome. If they give a one-word answer and walk away, you still "
                        + "completed the rep.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_contact.png",
                    ParentPremadeGoalId = UnmuteIds.Root,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    PremadeDungeonId = UnmuteIds.DungeonWall,
                    NumberOfUsers = 0,
                },
                // Week 2 Day Containers
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Ping",
                    Description =
                        "Your first stranger initiations. Ask three people a simple "
                        + "question. The ask is the rep - the answer is irrelevant.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W2,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Signal Flare",
                    Description =
                        "Give one genuine compliment about something specific a stranger "
                        + "chose. Then keep yesterday's reps going.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W2,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Open Channel",
                    Description =
                        "Move past logistics into genuine curiosity. Ask one stranger a "
                        + "question that invites a real answer.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W2,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Hold the Line",
                    Description =
                        "Start one conversation that lasts longer than a single "
                        + "exchange. The follow-up question is the skill.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W2,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Countercurrent",
                    Description =
                        "Practice asserting your perspective. Disagree with something "
                        + "you disagree with. Tell a short story. Stop defaulting to agreement "
                        + "and silence.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W2,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Full Sweep",
                    Description =
                        "High rep day. Ten interactions with strangers beyond a "
                        + "transaction. Prove to yourself that the friction has dropped.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W2,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W2D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Field Notes",
                    Description =
                        "Count your initiations, identify your best conversation, and "
                        + "preview what Week 3 will build.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W2,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3: THE LONG GAME
                // ════════════════════════════════════════════════════
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Long Game",
                    Description =
                        "Starting a conversation is one skill. Playing the long game "
                        + "- keeping it alive past the first exchange - is another. This week you "
                        + "build the continuation muscle. Follow-up questions that are not forced, "
                        + "short stories that make you interesting, graceful exits that leave a "
                        + "good impression. By the end you will have had real conversations with "
                        + "strangers that went somewhere.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Week,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = false,
                    ImagePath = "lib/app/assets/images/goals/goal_long_journey.png",
                    ParentPremadeGoalId = UnmuteIds.Root,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    PremadeDungeonId = UnmuteIds.DungeonKept,
                    NumberOfUsers = 0,
                },
                // Week 3 Day Containers
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3D1,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The Thread",
                    Description =
                        "In every conversation today, ask at least one follow-up "
                        + "question. This single behavior transforms how people experience "
                        + "talking to you.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W3,
                    TimePeriodOffset = 0,
                    SortOrder = 0,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3D2,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Open Hand",
                    Description =
                        "Practice reciprocal self-disclosure. Share something real about "
                        + "yourself without being asked.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W3,
                    TimePeriodOffset = 1,
                    SortOrder = 1,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3D3,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Campfire",
                    Description =
                        "Practice telling a short story in conversation. Stories are how "
                        + "people become interesting to talk to.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W3,
                    TimePeriodOffset = 2,
                    SortOrder = 2,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3D4,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Below the Surface",
                    Description =
                        "Move one level below surface small talk. Ask something you are "
                        + "genuinely curious about. Have one real conversation today.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W3,
                    TimePeriodOffset = 3,
                    SortOrder = 3,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3D5,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Clean Exit",
                    Description =
                        "Practice ending conversations deliberately. A clean exit is a "
                        + "social skill most people never learn.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W3,
                    TimePeriodOffset = 4,
                    SortOrder = 4,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3D6,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Proving Ground",
                    Description =
                        "One full conversation using everything you have learned. Then "
                        + "reflect on how far you have come.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W3,
                    TimePeriodOffset = 5,
                    SortOrder = 5,
                    NumberOfUsers = 0,
                },
                new PremadeGoalEntity
                {
                    Id = UnmuteIds.W3D7,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Unmuted",
                    Description =
                        "Two real conversations with strangers. Then reread your Week 1 "
                        + "statement and decide what stays in your life after this goal ends.",
                    Difficulty = 4,
                    TimePeriodType = TimePeriodType.Day,
                    CategoryType = GoalCategoryType.Social,
                    AllowUnorderedCompletion = false,
                    IsContainer = true,
                    ParentPremadeGoalId = UnmuteIds.W3,
                    TimePeriodOffset = 6,
                    SortOrder = 6,
                    NumberOfUsers = 0,
                }
            );
    }
}
