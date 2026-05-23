using Microsoft.Extensions.DependencyInjection;
using Scope.Application.Handlers.SyncChanges.Descriptors;
using Scope.Application.Handlers.SyncChanges.Services;

namespace Scope.Application;

public static class DependencyInjection
{
    public static IServiceCollection AddApplicationServices(this IServiceCollection services)
    {
        // Registers MediatR and also all command handlers
        services.AddMediatR(mediatorConfiguration =>
            mediatorConfiguration.RegisterServicesFromAssembly(typeof(DependencyInjection).Assembly)
        );

        // Registers AutoMapper
        services.AddAutoMapper(typeof(DependencyInjection).Assembly);

        // Sync collaborators are scoped to match IUnitOfWork so they share
        // the same request DbContext scope.
        services.AddScoped<SyncPreconditionGate>();
        services.AddScoped<ChecklistSelfHealer>();
        services.AddScoped<DailyEntityCleanupService>();
        services.AddScoped<WishlistBlobPurger>();
        services.AddScoped<PremadeHabitDependencyAugmenter>();
        services.AddScoped<SyncEntityDescriptorRegistry>();
        services.AddScoped<TimePeriodSyncStep>();

        return services;
    }
}
