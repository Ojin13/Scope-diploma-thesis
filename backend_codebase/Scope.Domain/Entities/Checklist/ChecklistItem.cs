namespace Scope.Domain.Entities.Checklist;

public class ChecklistItem : BaseModel
{
    public required string UserId { get; set; }
    public required ChecklistItemType ItemType { get; set; }
    public required bool IsCompleted { get; set; }
    public DateTime? CompletedAtUtc { get; set; }
}
