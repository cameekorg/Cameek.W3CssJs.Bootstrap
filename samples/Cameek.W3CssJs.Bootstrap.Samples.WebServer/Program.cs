using Cameek.W3CssJs.Bootstrap.Samples;
using Cameek.W3CssJs.Bootstrap.Samples.WebServer;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddRazorComponents().AddInteractiveServerComponents();

var app = builder.Build();
app.UseAntiforgery();
app.MapStaticAssets();
app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode()
    .AddAdditionalAssemblies(typeof(SampleRoutes).Assembly);
app.Run();
