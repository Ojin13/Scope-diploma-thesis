using Asp.Versioning;
using AutoMapper;
using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Scope.Api.DTO.BugReports;
using Scope.Application.Handlers.BugReports.SubmitBugReport;
using Scope.Application.Handlers.Images.UploadBugReportImage;
using Scope.Application.Services;

namespace Scope.Api.Controllers.BugReports;

[ApiController]
[Authorize]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}")]
public class BugReportController(
    IMediator mediator,
    IMapper mapper,
    ICurrentUserService currentUserService
) : ControllerBase
{
    [HttpPost("images/bug-report/upload-url")]
    [ProducesResponseType(typeof(UploadBugReportImageResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<UploadBugReportImageResponseDto>> UploadBugReportImage(
        [FromBody] UploadBugReportImageRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<UploadBugReportImageCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<UploadBugReportImageResponseDto>(result);

        return Ok(response);
    }

    [HttpPost("bug-reports")]
    [ProducesResponseType(typeof(SubmitBugReportResponseDto), 200)]
    [ProducesResponseType(400)]
    [ProducesResponseType(401)]
    public async Task<ActionResult<SubmitBugReportResponseDto>> SubmitBugReport(
        [FromBody] SubmitBugReportRequestDto requestDto
    )
    {
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            return Unauthorized();
        }

        var command = mapper.Map<SubmitBugReportCommand>(requestDto);
        var result = await mediator.Send(command);
        var response = mapper.Map<SubmitBugReportResponseDto>(result);

        return Ok(response);
    }
}
