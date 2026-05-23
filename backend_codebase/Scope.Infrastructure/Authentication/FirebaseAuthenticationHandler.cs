using System.Security.Claims;
using System.Text.Encodings.Web;
using FirebaseAdmin.Auth;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Infrastructure.Authentication;

public class FirebaseAuthenticationHandler : AuthenticationHandler<AuthenticationSchemeOptions>
{
    public FirebaseAuthenticationHandler(
        IOptionsMonitor<AuthenticationSchemeOptions> options,
        ILoggerFactory logger,
        UrlEncoder encoder
    )
        : base(options, logger, encoder) { }

    protected override async Task<AuthenticateResult> HandleAuthenticateAsync()
    {
        // Check if Authorization header exists
        if (!Context.Request.Headers.ContainsKey("Authorization"))
        {
            return AuthenticateResult.NoResult();
        }

        string? bearerToken = Context.Request.Headers["Authorization"];

        if (bearerToken == null || !bearerToken.StartsWith("Bearer "))
        {
            throw new AuthenticationException(
                "Invalid authorization header format",
                401,
                ErrorCodes.InvalidTokenFormat
            );
        }

        string token = bearerToken.Substring("Bearer ".Length);

        try
        {
            // Verify the Firebase JWT token
            FirebaseToken decodedToken = await FirebaseAuth.DefaultInstance.VerifyIdTokenAsync(
                token
            );

            // Create claims from the decoded token
            var claims = new List<Claim> { new Claim("user_id", decodedToken.Uid) };

            // Add email claim if available
            if (decodedToken.Claims.TryGetValue("email", out var email))
            {
                claims.Add(new Claim(ClaimTypes.Email, email.ToString() ?? string.Empty));
            }

            // Add name claim if available
            if (decodedToken.Claims.TryGetValue("name", out var name))
            {
                claims.Add(new Claim(ClaimTypes.Name, name.ToString() ?? string.Empty));
            }

            // Create claims identity and principal
            var identity = new ClaimsIdentity(claims, JwtBearerDefaults.AuthenticationScheme);
            var principal = new ClaimsPrincipal(identity);
            var ticket = new AuthenticationTicket(
                principal,
                JwtBearerDefaults.AuthenticationScheme
            );

            return AuthenticateResult.Success(ticket);
        }
        catch (FirebaseAuthException ex)
        {
            Logger.LogWarning(ex, "Firebase authentication failed");
            throw new AuthenticationException(
                "Authentication failed. Invalid or expired token.",
                401,
                ErrorCodes.InvalidToken
            );
        }
    }
}
