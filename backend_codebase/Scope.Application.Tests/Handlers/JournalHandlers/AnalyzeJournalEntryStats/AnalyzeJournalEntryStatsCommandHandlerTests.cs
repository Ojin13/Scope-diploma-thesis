using Microsoft.Extensions.Logging;
using Scope.Application.Handlers.AnalyzeJournalEntryStats;
using Scope.Application.Repositories;
using Scope.Application.Repositories.Journal;
using Scope.Application.Repositories.TimePeriods;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities.Journal;
using Scope.Domain.Entities.TimePeriods;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.JournalHandlers.AnalyzeJournalEntryStats;

public class AnalyzeJournalEntryStatsCommandHandlerTests
{
    private readonly Mock<IUnitOfWork> _unitOfWork = new();
    private readonly Mock<IJournalEntryRepository> _journalEntries = new();
    private readonly Mock<ITimePeriodRepository> _timePeriods = new();
    private readonly Mock<ICurrentUserService> _currentUserService = new();
    private readonly Mock<IJournalStatAnalysisService> _analysisService = new();
    private readonly Mock<ILogger<AnalyzeJournalEntryStatsCommandHandler>> _logger = new();

    private AnalyzeJournalEntryStatsCommandHandler CreateHandler()
    {
        _unitOfWork.SetupGet(x => x.JournalEntries).Returns(_journalEntries.Object);
        _unitOfWork.SetupGet(x => x.TimePeriods).Returns(_timePeriods.Object);
        _unitOfWork.Setup(x => x.CompleteAsync()).ReturnsAsync(1);
        _currentUserService.SetupGet(x => x.UserId).Returns("user-1");
        _journalEntries
            .Setup(x =>
                x.CountAnalyzedUnguidedDailyEntriesForTimePeriodAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>()
                )
            )
            .ReturnsAsync(0);

        return new AnalyzeJournalEntryStatsCommandHandler(
            _unitOfWork.Object,
            _currentUserService.Object,
            _analysisService.Object,
            _logger.Object
        );
    }

    [Fact]
    public async Task Handle_ShouldPersistScoredResult_AndConsumeAttempt()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        var day = CreateDayPeriod();

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);
        _timePeriods.Setup(x => x.GetByIdAsync(journalEntry.TimePeriodId)).ReturnsAsync(day);
        _analysisService
            .Setup(x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(
                new JournalStatAnalysisResult
                {
                    Strength = 3,
                    Intelligence = 1,
                    Social = 0,
                    Vitality = 1,
                    Clarity = 0,
                    Charisma = 0,
                    Willpower = 0,
                    IsRateable = true,
                    TotalNetChange = 5,
                }
            );

        // Act
        var result = await handler.Handle(command, CancellationToken.None);

        // Assert
        result.Outcome.Should().Be(JournalStatAnalysisOutcome.Scored);
        result.TotalNetChange.Should().Be(5);
        result.GainedStrength.Should().Be(3);
        result.GainedIntelligence.Should().Be(1);
        result.GainedVitality.Should().Be(1);
        result.GainedSocial.Should().Be(0);
        result.GainedClarity.Should().Be(0);
        result.AiAnalyzedAtUtc.Should().NotBe(default);

        journalEntry.AiAnalyzedAtUtc.Should().NotBeNull();
        journalEntry.GainedStrength.Should().Be(3);
        journalEntry.GainedIntelligence.Should().Be(1);
        journalEntry.GainedVitality.Should().Be(1);

        _journalEntries.Verify(
            x => x.UpdateRangeAsync(It.IsAny<IEnumerable<JournalEntry>>()),
            Times.Once
        );
        _unitOfWork.Verify(x => x.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task Handle_ShouldPersistNoScoreLock_AndKeepGainsNull()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        var day = CreateDayPeriod();

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);
        _timePeriods.Setup(x => x.GetByIdAsync(journalEntry.TimePeriodId)).ReturnsAsync(day);
        _analysisService
            .Setup(x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(
                new JournalStatAnalysisResult
                {
                    Strength = 0,
                    Intelligence = 0,
                    Social = 0,
                    Vitality = 0,
                    Clarity = 0,
                    Charisma = 0,
                    Willpower = 0,
                    IsRateable = false,
                    TotalNetChange = 0,
                }
            );

        // Act
        var result = await handler.Handle(command, CancellationToken.None);

        // Assert
        result.Outcome.Should().Be(JournalStatAnalysisOutcome.NoRelevantStatChanges);
        result.TotalNetChange.Should().Be(0);
        result.GainedStrength.Should().BeNull();
        result.GainedIntelligence.Should().BeNull();
        result.GainedSocial.Should().BeNull();
        result.GainedVitality.Should().BeNull();
        result.GainedClarity.Should().BeNull();
        result.AiAnalyzedAtUtc.Should().NotBe(default);

        journalEntry.AiAnalyzedAtUtc.Should().NotBeNull();
        journalEntry.GainedStrength.Should().BeNull();
        journalEntry.GainedIntelligence.Should().BeNull();
        journalEntry.GainedSocial.Should().BeNull();
        journalEntry.GainedVitality.Should().BeNull();
        journalEntry.GainedClarity.Should().BeNull();

        _journalEntries.Verify(
            x => x.UpdateRangeAsync(It.IsAny<IEnumerable<JournalEntry>>()),
            Times.Once
        );
        _unitOfWork.Verify(x => x.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task Handle_ShouldNotConsumeAttempt_WhenTechnicalFailureOccurs()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        var day = CreateDayPeriod();

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);
        _timePeriods.Setup(x => x.GetByIdAsync(journalEntry.TimePeriodId)).ReturnsAsync(day);
        _analysisService
            .Setup(x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ThrowsAsync(new TimeoutException("provider timeout"));

        // Act
        Func<Task> act = () => handler.Handle(command, CancellationToken.None);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.JournalAnalysisFailed);
        ex.Which.StatusCode.Should().Be(502);

        journalEntry.AiAnalyzedAtUtc.Should().BeNull();
        journalEntry.GainedStrength.Should().BeNull();
        journalEntry.GainedIntelligence.Should().BeNull();
        journalEntry.GainedSocial.Should().BeNull();
        journalEntry.GainedVitality.Should().BeNull();
        journalEntry.GainedClarity.Should().BeNull();

        _journalEntries.Verify(
            x => x.UpdateRangeAsync(It.IsAny<IEnumerable<JournalEntry>>()),
            Times.Never
        );
        _unitOfWork.Verify(x => x.CompleteAsync(), Times.Never);
    }

    [Fact]
    public async Task Handle_ShouldThrowAlreadyDone_WhenEntryIsAlreadyAnalyzed()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        journalEntry.AiAnalyzedAtUtc = DateTime.UtcNow;

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);

        // Act
        Func<Task> act = () => handler.Handle(command, CancellationToken.None);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.JournalAnalysisAlreadyDone);
        _analysisService.Verify(
            x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                ),
            Times.Never
        );
    }

    [Fact]
    public async Task Handle_ShouldThrowNotAllowed_WhenEntryIsGuided()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        journalEntry.GuidedJournalQuestionSetId = "seven_whys";

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);

        // Act
        Func<Task> act = () => handler.Handle(command, CancellationToken.None);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.JournalAnalysisNotAllowed);
        _analysisService.Verify(
            x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                ),
            Times.Never
        );
    }

    [Fact]
    public async Task Handle_ShouldThrowNotAllowed_WhenEntryIsNotDaily()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        var week = CreateWeekPeriod();

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);
        _timePeriods.Setup(x => x.GetByIdAsync(journalEntry.TimePeriodId)).ReturnsAsync(week);

        // Act
        Func<Task> act = () => handler.Handle(command, CancellationToken.None);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.JournalAnalysisNotAllowed);
        _analysisService.Verify(
            x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                ),
            Times.Never
        );
    }

    [Fact]
    public async Task Handle_ShouldThrowNotAllowed_WhenDailyAnalysisLimitReached()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        var day = CreateDayPeriod();

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);
        _timePeriods.Setup(x => x.GetByIdAsync(journalEntry.TimePeriodId)).ReturnsAsync(day);
        _journalEntries
            .Setup(x =>
                x.CountAnalyzedUnguidedDailyEntriesForTimePeriodAsync(
                    journalEntry.UserId,
                    journalEntry.TimePeriodId,
                    journalEntry.Id
                )
            )
            .ReturnsAsync(AnalyzeJournalEntryStatsCommandHandler.DailyAnalysisLimit);

        // Act
        Func<Task> act = () => handler.Handle(command, CancellationToken.None);

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.JournalAnalysisNotAllowed);
        ex.Which.StatusCode.Should().Be(409);
        _analysisService.Verify(
            x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                ),
            Times.Never
        );
    }

    [Fact]
    public async Task Handle_ShouldAllowAnalysis_WhenDailyAnalysisCountIsBelowLimit()
    {
        // Arrange
        var handler = CreateHandler();
        var command = CreateCommand();
        var journalEntry = CreateEntry();
        var day = CreateDayPeriod();

        _journalEntries
            .Setup(x => x.GetByIdAsync(command.JournalEntryId))
            .ReturnsAsync(journalEntry);
        _timePeriods.Setup(x => x.GetByIdAsync(journalEntry.TimePeriodId)).ReturnsAsync(day);
        _journalEntries
            .Setup(x =>
                x.CountAnalyzedUnguidedDailyEntriesForTimePeriodAsync(
                    journalEntry.UserId,
                    journalEntry.TimePeriodId,
                    journalEntry.Id
                )
            )
            .ReturnsAsync(AnalyzeJournalEntryStatsCommandHandler.DailyAnalysisLimit - 1);
        _analysisService
            .Setup(x =>
                x.AnalyzeAsync(
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<string>(),
                    It.IsAny<CancellationToken>()
                )
            )
            .ReturnsAsync(
                new JournalStatAnalysisResult
                {
                    Strength = 1,
                    Intelligence = 0,
                    Social = 0,
                    Vitality = 0,
                    Clarity = 0,
                    Charisma = 0,
                    Willpower = 0,
                    IsRateable = true,
                    TotalNetChange = 1,
                }
            );

        // Act
        var result = await handler.Handle(command, CancellationToken.None);

        // Assert
        result.Outcome.Should().Be(JournalStatAnalysisOutcome.Scored);
        journalEntry.AiAnalyzedAtUtc.Should().NotBeNull();
        _journalEntries.Verify(
            x => x.UpdateRangeAsync(It.IsAny<IEnumerable<JournalEntry>>()),
            Times.Once
        );
    }

    private static AnalyzeJournalEntryStatsCommand CreateCommand() =>
        new()
        {
            UserId = "user-1",
            JournalEntryId = "journal-1",
            Headline = "Great day",
            Content = "Went to a party and had a full workout session.",
        };

    private static JournalEntry CreateEntry() =>
        new()
        {
            Id = "journal-1",
            UserId = "user-1",
            Headline = "Encrypted headline",
            Content = "Encrypted content",
            TimePeriodId = "time-period-day-1",
            CreatedAt = DateTime.UtcNow.AddDays(-1),
            UpdatedAt = DateTime.UtcNow.AddDays(-1),
            IsDeleted = false,
            GuidedJournalQuestionSetId = null,
            GainedStrength = null,
            GainedIntelligence = null,
            GainedSocial = null,
            GainedVitality = null,
            GainedClarity = null,
            AiAnalyzedAtUtc = null,
        };

    private static TimePeriod CreateDayPeriod() =>
        new()
        {
            Id = "time-period-day-1",
            TimeValue = DateTime.UtcNow.Date,
            TimePeriodType = TimePeriodType.Day,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

    private static TimePeriod CreateWeekPeriod() =>
        new()
        {
            Id = "time-period-week-1",
            TimeValue = DateTime.UtcNow.Date,
            TimePeriodType = TimePeriodType.Week,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
}
