# AI Coding Agent Instructions for app-hwdncgitjenkub

## Architecture Overview
This is an ASP.NET Core MVC web application targeting .NET 10.0. The app follows the standard MVC pattern with controllers handling HTTP requests and returning Razor views.

- **Entry Point**: `Program.cs` configures the web host with `AddControllersWithViews()` and default routing to `Home/Index`.
- **Controllers**: Located in `Controllers/`, e.g., `HomeController` with actions like `Index()`, `Privacy()`, and `Error()`.
- **Models**: Simple POCO classes in `Models/`, such as `ErrorViewModel` with properties like `RequestId`.
- **Views**: Razor templates in `Views/`, organized by controller (e.g., `Views/Home/Index.cshtml`).
- **Static Assets**: Served from `wwwroot/` with Bootstrap and jQuery included.

No database integration or external APIs are currently implemented; the app is a basic web template.

## Developer Workflows
- **Local Development**: Run `dotnet run` to start the app on http://localhost:5294 (configured in `Properties/launchSettings.json`).
- **Build**: Use `dotnet build` for compilation; output goes to `bin/Debug/net10.0/`.
- **Containerization**: `Dockerfile` uses multi-stage build with .NET SDK for build and ASP.NET runtime for final image.
- **Deployment**: Kubernetes manifests (`deployment.yaml`, `service.yaml`) deploy to a cluster with 2 replicas, exposing on NodePort 30080.

## Project Conventions
- **Naming**: Root namespace `app_hwdncgitjenkub`, implicit usings enabled, nullable types on.
- **Configuration**: App settings in `appsettings.json` for logging levels and allowed hosts.
- **Error Handling**: Centralized in `Home/Error` action, using `ErrorViewModel` to display request IDs.
- **Routing**: Default pattern `{controller=Home}/{action=Index}/{id?}` with static assets mapped.

## Patterns and Examples
- **Controller Actions**: Return `View()` for Razor rendering or models for data, e.g., `return View(new ErrorViewModel { RequestId = ... });`.
- **Middleware**: HTTPS redirection, HSTS in production, static files, and authorization enabled.
- **Deployment**: Image tagged as `satishri/app-hwdncgitjenkub:latest`, environment set to Production via Kubernetes env vars.

Focus on MVC best practices: keep controllers thin, use models for data transfer, and views for presentation.</content>
<parameter name="filePath">/home/abhishvak/Practice/app-hwdncgitjenkub/.github/copilot-instructions.md