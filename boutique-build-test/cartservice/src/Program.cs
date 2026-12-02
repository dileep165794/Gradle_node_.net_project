var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/", () => Results.Json(new { service = "cartservice", items = 0 }));
app.MapGet("/healthz", () => "ok");
app.Run();
