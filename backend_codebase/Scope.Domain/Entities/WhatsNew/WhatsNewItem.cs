namespace Scope.Domain.Entities.WhatsNew;

public class WhatsNewItem : BaseModel
{
    public required string Title { get; set; }
    public required string Body { get; set; }
    public required DateTime PublishedAt { get; set; }
    public required WhatsNewType Type { get; set; }
}
