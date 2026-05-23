using Microsoft.Extensions.DependencyInjection;
using Scope.Application.Services;

namespace Scope.Application.Tests.TestUtilities;

public abstract class HandlerTestBase : IDisposable
{
    private readonly ServiceProvider _serviceProvider;

    protected IMediator Mediator { get; }
    protected MockedUnitOfWorkResult Uow { get; }
    protected Mock<ICurrentUserService> CurrentUserService { get; }
    protected Mock<IGcsStorageService> GcsService { get; }

    protected HandlerTestBase()
    {
        var builder = new MockedIocBuilder();
        builder
            .AddMockedUnitOfWorkWithAllRepositories(out var uow)
            .AddMockedCurrentUserService(out var currentUserService)
            .AddMockedGcsStorageService(out var gcsService)
            .AddSyncCollaborators()
            .AddMediatR(typeof(DependencyInjection).Assembly)
            .AddAutoMapper(typeof(DependencyInjection).Assembly);

        _serviceProvider = builder.Build();
        Mediator = _serviceProvider.GetRequiredService<IMediator>();
        Uow = uow;
        CurrentUserService = currentUserService;
        GcsService = gcsService;
    }

    public void Dispose()
    {
        _serviceProvider.Dispose();
        GC.SuppressFinalize(this);
    }
}
