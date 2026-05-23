using MediatR;

namespace Scope.Application.Handlers.Images.UploadBugReportImage;

public record UploadBugReportImageCommand(string BugReportId, string ContentType)
    : IRequest<UploadBugReportImageResult>;
