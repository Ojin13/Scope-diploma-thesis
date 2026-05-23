using Scope.Application.Handlers.BugReports.SubmitBugReport;
using Scope.Application.Tests.TestUtilities;
using Scope.Domain;
using Scope.Domain.Entities.BugReports;
using Scope.Domain.Exceptions;

namespace Scope.Application.Tests.Handlers.BugReportHandlers.SubmitBugReport;

public class SubmitBugReportHandlerTests : HandlerTestBase
{
    [Fact]
    public async Task ShouldSubmitBugReport_WhenValid()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        var result = await Mediator.Send(
            new SubmitBugReportCommand
            {
                BugReportId = "br-1",
                ContactEmail = "test@example.com",
                Description = "Something broke",
                LogContent = "",
                AppVersion = "1.0.0",
                Platform = "iOS",
                OsVersion = "17.0",
                DeviceModel = "iPhone 15",
            }
        );

        // Assert
        result.BugReportId.Should().Be("br-1");
        Uow.BugReports.Verify(
            r =>
                r.AddAsync(
                    It.Is<BugReport>(b =>
                        b.Id == "br-1" && b.UserId == "user-1" && b.Description == "Something broke"
                    )
                ),
            Times.Once
        );
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Once);
    }

    [Fact]
    public async Task ShouldUploadLogs_WhenLogContentProvided()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService
            .Setup(s => s.UploadAsync(It.IsAny<string>(), It.IsAny<Stream>(), "text/plain"))
            .Returns(Task.CompletedTask);

        // Act
        var result = await Mediator.Send(
            new SubmitBugReportCommand
            {
                BugReportId = "br-1",
                ContactEmail = "test@example.com",
                Description = "Bug",
                LogContent = "ERROR: something failed",
                AppVersion = "1.0.0",
                Platform = "iOS",
                OsVersion = "17.0",
                DeviceModel = "iPhone 15",
            }
        );

        // Assert
        result.BugReportId.Should().Be("br-1");
        GcsService.Verify(
            s =>
                s.UploadAsync(
                    It.Is<string>(p => p.StartsWith("bugReports/br-1/logs/")),
                    It.IsAny<Stream>(),
                    "text/plain"
                ),
            Times.Once
        );
        Uow.BugReports.Verify(
            r => r.AddAsync(It.Is<BugReport>(b => b.LogFilename != null)),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldSucceed_WhenLogUploadFails()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");
        GcsService
            .Setup(s => s.UploadAsync(It.IsAny<string>(), It.IsAny<Stream>(), It.IsAny<string>()))
            .ThrowsAsync(new Exception("GCS unavailable"));

        // Act
        var result = await Mediator.Send(
            new SubmitBugReportCommand
            {
                BugReportId = "br-1",
                ContactEmail = "test@example.com",
                Description = "Bug",
                LogContent = "log data",
                AppVersion = "1.0.0",
                Platform = "iOS",
                OsVersion = "17.0",
                DeviceModel = "iPhone 15",
            }
        );

        // Assert - non-fatal GCS error, report still submitted
        result.BugReportId.Should().Be("br-1");
        Uow.BugReports.Verify(
            r => r.AddAsync(It.Is<BugReport>(b => b.LogFilename == null)),
            Times.Once
        );
    }

    [Fact]
    public async Task ShouldThrowAuthRequired_WhenNotAuthenticated()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(false);

        // Act
        var act = () =>
            Mediator.Send(
                new SubmitBugReportCommand
                {
                    BugReportId = "br-1",
                    ContactEmail = "test@example.com",
                    Description = "Bug",
                    LogContent = "",
                    AppVersion = "1.0.0",
                    Platform = "iOS",
                    OsVersion = "17.0",
                    DeviceModel = "iPhone 15",
                }
            );

        // Assert
        var ex = await act.Should().ThrowAsync<DomainException>();
        ex.Which.ErrorCode.Should().Be(ErrorCodes.AuthenticationRequired);
        Uow.UnitOfWork.Verify(u => u.CompleteAsync(), Times.Never());
    }

    [Fact]
    public async Task ShouldSerializeScreenshotFilenames_AsJson()
    {
        // Arrange
        CurrentUserService.Setup(s => s.IsAuthenticated).Returns(true);
        CurrentUserService.Setup(s => s.UserId).Returns("user-1");

        // Act
        await Mediator.Send(
            new SubmitBugReportCommand
            {
                BugReportId = "br-1",
                ContactEmail = "test@example.com",
                Description = "Bug",
                LogContent = "",
                AppVersion = "1.0.0",
                Platform = "iOS",
                OsVersion = "17.0",
                DeviceModel = "iPhone 15",
                ScreenshotFilenames = ["screenshot1.jpg", "screenshot2.png"],
            }
        );

        // Assert - screenshots serialized as JSON
        Uow.BugReports.Verify(
            r =>
                r.AddAsync(
                    It.Is<BugReport>(b =>
                        b.ScreenshotFilenames != null
                        && b.ScreenshotFilenames.Contains("screenshot1.jpg")
                        && b.ScreenshotFilenames.Contains("screenshot2.png")
                    )
                ),
            Times.Once
        );
    }
}
