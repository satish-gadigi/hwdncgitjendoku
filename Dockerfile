# Use the official .NET runtime image for the app
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
WORKDIR /app
EXPOSE 80
EXPOSE 443

# Use the SDK image to build the app
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY ["app-hwdncgitjenkub.csproj", "."]
RUN dotnet restore "./app-hwdncgitjenkub.csproj"
COPY . .
WORKDIR "/src/."
RUN dotnet build "app-hwdncgitjenkub.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "app-hwdncgitjenkub.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENV ASPNETCORE_URLS=http://+:80
ENTRYPOINT ["dotnet", "app-hwdncgitjenkub.dll"]