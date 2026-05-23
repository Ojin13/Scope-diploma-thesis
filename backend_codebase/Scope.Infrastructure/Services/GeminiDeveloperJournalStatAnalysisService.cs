using Google.GenAI;
using Google.GenAI.Types;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;
using Scope.Infrastructure.Configuration;
using SchemaType = Google.GenAI.Types.Type;

namespace Scope.Infrastructure.Services;

public class GeminiDeveloperJournalStatAnalysisService(
    IOptions<JournalAiSettings> settings,
    ILogger<GeminiDeveloperJournalStatAnalysisService> logger
) : IJournalStatAnalysisService
{
    private static readonly Schema ResponseSchema = new()
    {
        Type = SchemaType.Object,
        Properties = new Dictionary<string, Schema>
        {
            ["Strength"] = new Schema { Type = SchemaType.Integer },
            ["Intelligence"] = new Schema { Type = SchemaType.Integer },
            ["Social"] = new Schema { Type = SchemaType.Integer },
            ["Vitality"] = new Schema { Type = SchemaType.Integer },
            ["Clarity"] = new Schema { Type = SchemaType.Integer },
            ["Charisma"] = new Schema { Type = SchemaType.Integer },
            ["Willpower"] = new Schema { Type = SchemaType.Integer },
        },
        Required =
        [
            "Strength",
            "Intelligence",
            "Social",
            "Vitality",
            "Clarity",
            "Charisma",
            "Willpower",
        ],
        PropertyOrdering =
        [
            "Strength",
            "Intelligence",
            "Social",
            "Vitality",
            "Clarity",
            "Charisma",
            "Willpower",
        ],
    };

    private readonly JournalAiSettings _settings = settings.Value;
    private readonly ILogger<GeminiDeveloperJournalStatAnalysisService> _logger = logger;

    public async Task<JournalStatAnalysisResult> AnalyzeAsync(
        string userId,
        string journalEntryId,
        string headline,
        string content,
        CancellationToken cancellationToken
    )
    {
        if (!_settings.Enabled)
        {
            throw new DomainException(
                "Journal AI analysis is disabled",
                503,
                ErrorCodes.JournalAnalysisFailed
            );
        }

        if (string.IsNullOrWhiteSpace(_settings.ApiKey))
        {
            throw new DomainException(
                "Journal AI API key configuration is missing",
                500,
                ErrorCodes.JournalAnalysisFailed
            );
        }

        var client = new Client(apiKey: _settings.ApiKey);

        var prompt = $"""
Evaluate this daily journal entry and return JSON based on the required schema.

Headline:
{headline}

Content:
{content}
""";

        var config = new GenerateContentConfig
        {
            Temperature = _settings.Temperature,
            MaxOutputTokens = _settings.MaxOutputTokens,
            ResponseMimeType = "application/json",
            ResponseSchema = ResponseSchema,
            SystemInstruction = new Content
            {
                Parts = [new Part { Text = JournalAiPromptTemplate.SystemInstruction }],
            },
        };

        var startedAtUtc = DateTime.UtcNow;
        try
        {
            var response = await GenerateWithTimeoutAsync(
                client,
                prompt,
                config,
                cancellationToken
            );
            var responseText = ExtractResponseText(response);
            _logger.LogDebug(
                "Journal AI raw response. UserId: {UserId}, JournalEntryId: {JournalEntryId}, Model: {Model}, ResponseText: {ResponseText}",
                userId,
                journalEntryId,
                _settings.Model,
                responseText
            );
            var parsed = JournalStatAnalysisResponseParser.ParseAndValidate(responseText);
            var usage = response.UsageMetadata;

            _logger.LogInformation(
                "Journal AI analysis completed. UserId: {UserId}, JournalEntryId: {JournalEntryId}, Model: {Model}, StatsChanged: {StatsChanged}, TotalNetChange: {TotalNetChange}, PromptTokens: {PromptTokens}, ResponseTokens: {ResponseTokens}, TotalTokens: {TotalTokens}, LatencyMs: {LatencyMs}",
                userId,
                journalEntryId,
                _settings.Model,
                parsed.StatsChanged,
                parsed.TotalNetChange,
                usage?.PromptTokenCount,
                usage?.CandidatesTokenCount,
                usage?.TotalTokenCount,
                (DateTime.UtcNow - startedAtUtc).TotalMilliseconds
            );

            return new JournalStatAnalysisResult
            {
                Strength = parsed.Strength,
                Intelligence = parsed.Intelligence,
                Social = parsed.Social,
                Vitality = parsed.Vitality,
                Clarity = parsed.Clarity,
                Charisma = parsed.Charisma,
                Willpower = parsed.Willpower,
                IsRateable = parsed.StatsChanged,
                TotalNetChange = parsed.TotalNetChange,
                PromptTokens = usage?.PromptTokenCount,
                ResponseTokens = usage?.CandidatesTokenCount,
                TotalTokens = usage?.TotalTokenCount,
            };
        }
        catch (DomainException)
        {
            throw;
        }
        catch (TimeoutException ex)
        {
            _logger.LogWarning(
                ex,
                "Journal AI analysis timed out. UserId: {UserId}, JournalEntryId: {JournalEntryId}, TimeoutSeconds: {TimeoutSeconds}",
                userId,
                journalEntryId,
                _settings.TimeoutSeconds
            );
            throw;
        }
        catch (Exception ex)
        {
            _logger.LogError(
                ex,
                "Journal AI analysis failed. UserId: {UserId}, JournalEntryId: {JournalEntryId}, Model: {Model}",
                userId,
                journalEntryId,
                _settings.Model
            );
            throw;
        }
    }

    private async Task<GenerateContentResponse> GenerateWithTimeoutAsync(
        Client client,
        string prompt,
        GenerateContentConfig config,
        CancellationToken cancellationToken
    )
    {
        var responseTask = client.Models.GenerateContentAsync(
            model: _settings.Model,
            contents: prompt,
            config: config
        );

        var timeoutTask = Task.Delay(
            TimeSpan.FromSeconds(_settings.TimeoutSeconds),
            cancellationToken
        );
        var completed = await Task.WhenAny(responseTask, timeoutTask);

        if (completed != responseTask)
        {
            throw new TimeoutException("Journal AI analysis timed out");
        }

        return await responseTask;
    }

    private static string? ExtractResponseText(GenerateContentResponse response)
    {
        var parts = response
            .Candidates?.FirstOrDefault()
            ?.Content?.Parts?.Where(part => !string.IsNullOrWhiteSpace(part.Text))
            .Select(part => part.Text!.Trim())
            .ToList();

        if (parts == null || parts.Count == 0)
        {
            return null;
        }

        return string.Join("\n", parts);
    }
}
