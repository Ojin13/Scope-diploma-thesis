# Use Microsoft's ASP.NET Core runtime base image
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 8080

# Use the SDK image to build the app
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
ARG BUILD_CONFIGURATION=Release
WORKDIR /src

# Copy project files in order of dependencies (respecting clean architecture layers)
# Domain layer (no dependencies)
COPY ["Scope.Domain/Scope.Domain.csproj", "Scope.Domain/"]

# Application layer (depends on Domain)
COPY ["Scope.Application/Scope.Application.csproj", "Scope.Application/"]

# Infrastructure layer (depends on Domain and Application)
COPY ["Scope.Infrastructure/Scope.Infrastructure.csproj", "Scope.Infrastructure/"]

# Migrations project (depends on Infrastructure)
COPY ["Migrations.PostgreSql/Migrations.PostgreSql.csproj", "Migrations.PostgreSql/"]

# API layer (depends on all layers)
COPY ["Scope.Api/Scope.Api.csproj", "Scope.Api/"]

# Restore NuGet packages
RUN dotnet restore "Scope.Api/Scope.Api.csproj"

# Copy all source files
COPY . .

# Build the application
WORKDIR "/src/Scope.Api"
RUN dotnet build "Scope.Api.csproj" -c $BUILD_CONFIGURATION -o /app/build

# Publish stage - creates optimized deployment-ready output
# Unlike 'build', publish includes only files needed to run (no debug symbols, build artifacts)
FROM build AS publish
ARG BUILD_CONFIGURATION=Release
RUN dotnet publish "Scope.Api.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false

# Final stage - use runtime image for smaller size
# Starts fresh from 'base' (runtime only, no SDK) and copies just the published files
# This keeps the final image small (~200MB vs ~900MB if we shipped the build stage)
FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .

# Set environment variable for ASP.NET Core (Cloud Run expects port 8080)
ENV ASPNETCORE_URLS=http://+:8080
ENV ASPNETCORE_ENVIRONMENT=Production

ENTRYPOINT ["dotnet", "Scope.Api.dll"]