using Microsoft.Extensions.Logging;

namespace Scope.Api.IntegrationTests.Fixtures;

// Thread-safe in-memory log collector. Attached to the test host via
// CapturingLoggerProvider so tests that hit a 500 can dump the
// server-side exception and log messages - GlobalExceptionHandler
// deliberately strips them from the HTTP response.
public sealed class CapturedLogs
{
    private readonly List<CapturedLogEntry> _entries = new();
    private readonly object _lock = new();

    public void Add(CapturedLogEntry entry)
    {
        lock (_lock)
        {
            _entries.Add(entry);
        }
    }

    public IReadOnlyList<CapturedLogEntry> Snapshot()
    {
        lock (_lock)
        {
            return _entries.ToArray();
        }
    }

    public string FormatErrorsAndWarnings()
    {
        var snapshot = Snapshot();
        var relevant = snapshot
            .Where(e => e.Level >= LogLevel.Warning)
            .Select(e =>
                e.Exception is not null
                    ? $"[{e.Level}] {e.Category}: {e.Message}\n{e.Exception}"
                    : $"[{e.Level}] {e.Category}: {e.Message}"
            );
        return string.Join("\n---\n", relevant);
    }
}

public sealed record CapturedLogEntry(
    LogLevel Level,
    string Category,
    string Message,
    Exception? Exception
);

public sealed class CapturingLoggerProvider(CapturedLogs sink) : ILoggerProvider
{
    public ILogger CreateLogger(string categoryName) => new Logger(categoryName, sink);

    public void Dispose() { }

    private sealed class Logger(string category, CapturedLogs sink) : ILogger
    {
        public IDisposable BeginScope<TState>(TState state)
            where TState : notnull => NullScope.Instance;

        public bool IsEnabled(LogLevel logLevel) => true;

        public void Log<TState>(
            LogLevel logLevel,
            EventId eventId,
            TState state,
            Exception? exception,
            Func<TState, Exception?, string> formatter
        )
        {
            sink.Add(
                new CapturedLogEntry(logLevel, category, formatter(state, exception), exception)
            );
        }

        private sealed class NullScope : IDisposable
        {
            public static readonly NullScope Instance = new();

            public void Dispose() { }
        }
    }
}
