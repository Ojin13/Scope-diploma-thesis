using Asp.Versioning;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Scope.Api.Controllers.Health;

[ApiController]
[AllowAnonymous]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/health")]
public class HealthController : ControllerBase
{
    [HttpGet]
    [ProducesResponseType(typeof(HealthCheckResponse), 200)]
    public ActionResult<HealthCheckResponse> CheckHealth()
    {
        return Ok(new HealthCheckResponse { Status = "ok", Timestamp = DateTime.UtcNow });
    }
}

public class HealthCheckResponse
{
    public string Status { get; set; } = string.Empty;
    public DateTime Timestamp { get; set; }
}
