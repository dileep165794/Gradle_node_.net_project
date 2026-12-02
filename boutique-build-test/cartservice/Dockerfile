# Jenkins has no dotnet SDK, so the compile happens here (multi-stage).
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY cartservice.csproj .
RUN dotnet restore
COPY src ./src
RUN dotnet publish -c Release -o /out --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /out .
ENV ASPNETCORE_URLS=http://+:7070
EXPOSE 7070
ENTRYPOINT ["dotnet", "cartservice.dll"]
