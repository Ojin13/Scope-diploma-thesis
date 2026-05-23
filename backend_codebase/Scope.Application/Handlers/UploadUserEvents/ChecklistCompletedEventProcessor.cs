using Microsoft.Extensions.Logging;
using Scope.Domain.Entities.Events;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.UploadUserEvents;

public partial class UploadUserEventsCommandHandler
{
    private List<string> ProcessChecklistCompletedEvents(List<UserEventData> events, User user)
    {
        var filtered = events.Where(e => e.EventType == UserEventType.ChecklistCompleted).ToList();

        if (!filtered.Any())
        {
            return new List<string>();
        }

        if (!user.HasCompletedChecklist)
        {
            user.HasCompletedChecklist = true;
            user.UpdatedAt = DateTime.UtcNow;

            logger.LogInformation("Marked checklist as completed for user {UserId}", user.Id);
        }

        return filtered.Select(e => e.Id).ToList();
    }
}
