using System.Text.Json;
using System.Text.Json.Serialization;

namespace Scope.Api.IntegrationTests.Fixtures;

// JSON options that mirror the server's AddControllers().AddJsonOptions
// config in Program.cs: camelCase properties + camelCase-string enums.
// Tests that ReadFromJsonAsync or PostAsJsonAsync with typed payloads
// must pass these options, or deserialization fails on enums like "high".
public static class TestJson
{
    public static readonly JsonSerializerOptions Options = Build();

    private static JsonSerializerOptions Build()
    {
        var options = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
            PropertyNameCaseInsensitive = true,
        };
        options.Converters.Add(new JsonStringEnumConverter(JsonNamingPolicy.CamelCase));
        return options;
    }
}
