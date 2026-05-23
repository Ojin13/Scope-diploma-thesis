namespace Scope.Api.IntegrationTests.Builders;

// Fixed reference time for deterministic test data. DateTime.UtcNow in
// builders makes tests time-dependent - two tests running 1ms apart get
// different timestamps, breaking the sync conflict resolver's ordering
// assertions.
public static class TestClock
{
    public static readonly DateTime BaseUtc = new(2026, 4, 1, 12, 0, 0, DateTimeKind.Utc);

    public static DateTime AtSecond(int secondsFromBase) => BaseUtc.AddSeconds(secondsFromBase);
}
