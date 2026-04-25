FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ./MyWebAppWithDocker.csproj ./
RUN dotnet restore "MyWebAppWithDocker.csproj"
COPY . .
RUN dotnet publish "MyWebAppWithDocker.csproj" -c Release -o /app/

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS final
WORKDIR /app
ENV DOTNET_URLS=http://+:5000
COPY --from=build /app .
ENTRYPOINT ["dotnet", "MyWebAppWithDocker.dll"]

