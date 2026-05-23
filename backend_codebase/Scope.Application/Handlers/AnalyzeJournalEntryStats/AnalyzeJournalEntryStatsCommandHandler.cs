using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities.TimePeriods;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.AnalyzeJournalEntryStats;

public class AnalyzeJournalEntryStatsCommandHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    IJournalStatAnalysisService journalStatAnalysisService,
    ILogger<AnalyzeJournalEntryStatsCommandHandler> logger
) : IRequestHandler<AnalyzeJournalEntryStatsCommand, AnalyzeJournalEntryStatsResult>
{
    public const int DailyAnalysisLimit = 3;

    public async Task<AnalyzeJournalEntryStatsResult> Handle(
        AnalyzeJournalEntryStatsCommand request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot analyze journal entry for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        if (
            string.IsNullOrWhiteSpace(request.Headline)
            && string.IsNullOrWhiteSpace(request.Content)
        )
        {
            throw new DomainException(
                "Journal headline or content is required",
                400,
                ErrorCodes.InvalidRequest
            );
        }

        var journalEntry = await unitOfWork.JournalEntries.GetByIdAsync(request.JournalEntryId);
        if (journalEntry == null || journalEntry.IsDeleted)
        {
            throw new DomainException("Journal entry not found", 404, ErrorCodes.InvalidRequest);
        }

        if (journalEntry.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot analyze journal entry for another user",
                403,
                ErrorCodes.Forbidden
            );
        }

        if (journalEntry.GuidedJournalQuestionSetId != null)
        {
            throw new DomainException(
                "Only unguided journals can be analyzed",
                400,
                ErrorCodes.JournalAnalysisNotAllowed
            );
        }

        if (journalEntry.AiAnalyzedAtUtc != null)
        {
            throw new DomainException(
                "Journal entry has already been analyzed",
                409,
                ErrorCodes.JournalAnalysisAlreadyDone
            );
        }

        var timePeriod = await unitOfWork.TimePeriods.GetByIdAsync(journalEntry.TimePeriodId);
        if (timePeriod == null || timePeriod.TimePeriodType != TimePeriodType.Day)
        {
            throw new DomainException(
                "Only daily journals can be analyzed",
                400,
                ErrorCodes.JournalAnalysisNotAllowed
            );
        }

        var analyzedCountForThisDay =
            await unitOfWork.JournalEntries.CountAnalyzedUnguidedDailyEntriesForTimePeriodAsync(
                request.UserId,
                journalEntry.TimePeriodId,
                journalEntry.Id
            );
        if (analyzedCountForThisDay >= DailyAnalysisLimit)
        {
            throw new DomainException(
                $"AI analysis limit of {DailyAnalysisLimit} daily journal entries per day has been reached",
                409,
                ErrorCodes.JournalAnalysisNotAllowed
            );
        }

        JournalStatAnalysisResult analysisResult;
        try
        {
            analysisResult = await journalStatAnalysisService.AnalyzeAsync(
                request.UserId,
                journalEntry.Id,
                request.Headline,
                request.Content,
                cancellationToken
            );
        }
        catch (DomainException)
        {
            // Let business failures propagate with their original status,
            // error code and message.
            throw;
        }
        catch (Exception ex)
        {
            logger.LogError(
                ex,
                "Failed to analyze journal entry {JournalEntryId} for user {UserId}",
                request.JournalEntryId,
                request.UserId
            );
            throw new DomainException(
                "Failed to analyze journal entry",
                502,
                ErrorCodes.JournalAnalysisFailed
            );
        }

        var now = DateTime.UtcNow;
        journalEntry.AiAnalyzedAtUtc = now;
        journalEntry.UpdatedAt = now;

        if (analysisResult.IsRateable)
        {
            journalEntry.GainedStrength = analysisResult.Strength;
            journalEntry.GainedIntelligence = analysisResult.Intelligence;
            journalEntry.GainedSocial = analysisResult.Social;
            journalEntry.GainedVitality = analysisResult.Vitality;
            journalEntry.GainedClarity = analysisResult.Clarity;
            journalEntry.GainedCharisma = analysisResult.Charisma;
            journalEntry.GainedWillpower = analysisResult.Willpower;
        }
        else
        {
            journalEntry.GainedStrength = null;
            journalEntry.GainedIntelligence = null;
            journalEntry.GainedSocial = null;
            journalEntry.GainedVitality = null;
            journalEntry.GainedClarity = null;
            journalEntry.GainedCharisma = null;
            journalEntry.GainedWillpower = null;
        }

        await unitOfWork.JournalEntries.UpdateRangeAsync([journalEntry]);
        await unitOfWork.CompleteAsync();

        return new AnalyzeJournalEntryStatsResult
        {
            GainedStrength = journalEntry.GainedStrength,
            GainedIntelligence = journalEntry.GainedIntelligence,
            GainedSocial = journalEntry.GainedSocial,
            GainedVitality = journalEntry.GainedVitality,
            GainedClarity = journalEntry.GainedClarity,
            GainedCharisma = journalEntry.GainedCharisma,
            GainedWillpower = journalEntry.GainedWillpower,
            AiAnalyzedAtUtc = now,
            Outcome = analysisResult.IsRateable
                ? JournalStatAnalysisOutcome.Scored
                : JournalStatAnalysisOutcome.NoRelevantStatChanges,
            TotalNetChange = analysisResult.TotalNetChange,
        };
    }
}
