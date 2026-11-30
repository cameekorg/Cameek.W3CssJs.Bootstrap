# Cameek.W3CssJs.Bootstrap

[![NuGet](https://img.shields.io/nuget/v/Cameek.W3CssJs.Bootstrap?label=NuGet&logo=nuget)](https://www.nuget.org/packages/Cameek.W3CssJs.Bootstrap)

A .NET 8 Razor class library that serves Bootstrap CSS, JavaScript and icon fonts from your own Blazor or ASP.NET Core application. The .NET 10 samples show the same components running on the server and in a standalone WebAssembly PWA. [Library source](Cameek.W3CssJs.Bootstrap/) · [Sample projects](samples/)

## Start here

| I want to… | Start here |
| --- | --- |
| Use Bootstrap in my app | [Install and load the package](#install-and-load-the-package) |
| Try an example | [Run the samples](#run-the-samples) |
| Edit a demo page or add one | [Shared sample pages](samples/Cameek.W3CssJs.Bootstrap.Samples/Pages) |
| Change how a host starts | [WebServer project](samples/Cameek.W3CssJs.Bootstrap.Samples.WebServer) · [WebAssembly project](samples/Cameek.W3CssJs.Bootstrap.Samples.WebAssembly) |
| Find the library’s asset URLs | [PathsBootstrap.cs](Cameek.W3CssJs.Bootstrap/PathsBootstrap.cs) |
| Refresh the vendored assets or build a package | [Assets and packaging](#assets-and-packaging) |

## Install and load the package

From the consuming project directory, install the latest published wrapper.

```sh
dotnet add package Cameek.W3CssJs.Bootstrap
```

Add the stylesheets to the document head and the bundle before the closing body tag. For a standalone Blazor WebAssembly app, edit `wwwroot/index.html`. For a Blazor Web App, edit the root `App.razor` document. Older Blazor Server templates use `Pages/_Host.cshtml` or their shared layout.

```html
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap-icons.css" rel="stylesheet">
<script src="_content/Cameek.W3CssJs.Bootstrap/js/bootstrap.bundle.min.js"></script>
```

The bundle includes Popper for dropdown positioning. The icons stylesheet loads the packaged WOFF2 or WOFF font. Razor components can use the equivalent C# properties from `Cameek.W3CssJs.Bootstrap.PathsBootstrap`, including `BootstrapMinCss`, `BootstrapIconsCss` and `BootstrapBundleMinJs`.

The package also supplies RTL styles, standalone Grid, Reboot and Utilities stylesheets, and standard and ES module JavaScript builds. Choose the styles and script build your application needs.

## Run the samples

Open `Cameek.W3CssJs.Bootstrap.slnx` in an IDE with XML solution support, or use the .NET 10 SDK from the repository root.

```sh
dotnet build Cameek.W3CssJs.Bootstrap.slnx
```

| Host | Open a terminal in | Local address |
| --- | --- | --- |
| Blazor Server | [samples/Cameek.W3CssJs.Bootstrap.Samples.WebServer](samples/Cameek.W3CssJs.Bootstrap.Samples.WebServer/) | `http://localhost:5086` |
| Standalone WebAssembly PWA | [samples/Cameek.W3CssJs.Bootstrap.Samples.WebAssembly](samples/Cameek.W3CssJs.Bootstrap.Samples.WebAssembly/) | `http://localhost:5087` |

From either host directory, run `dotnet run --configuration Release` or use `dotnet watch` for Hot Reload. Run67’s **Run** and **Run & Watch** favorites launch these same commands. [Run67 project actions](.run67/README.md)

Both hosts reference the `Cameek.W3CssJs.Bootstrap.Samples` Razor library. Each example has its own URL.

| Page | Try it |
| --- | --- |
| Feedback · `/` | Choose **Alert style → Warning** and inspect the updated alert markup or its asset paths in the accordion. |
| Forms · `/forms` | Submit the digest form with a missing name, then complete it and generate a preview. |
| Layout · `/layout` | Adjust the column count and gutter, then resize the window to see how the Bootstrap grid responds. |

### Try the PWA offline

Publish the standalone app from the repository root. Serve the resulting `wwwroot/` on HTTPS or localhost using a static server with an `index.html` fallback for page routes. The WebAssembly container below provides that configuration.

```sh
dotnet publish samples/Cameek.W3CssJs.Bootstrap.Samples.WebAssembly -c Release -o artifacts/wasm
```

Visit once online and wait for the service worker to activate. Switch the browser offline and reload `/forms` or `/layout`. The published worker caches the app, Bootstrap assets and icon fonts. Development uses a separate worker so that edits appear immediately.

## Assets and packaging

The library bundles Bootstrap **5.3.9** and Bootstrap Icons **1.13.2**. Run `bash .scripts/read-version.sh` to see the independent NuGet wrapper version. From the repository root, run `bash .scripts/download-bootstrap.sh` on Linux or macOS, or `.scripts\download-bootstrap.bat` on Windows, to refresh the pinned styles, scripts, source maps, fonts and notices. [Bootstrap 5.3.9](https://github.com/twbs/bootstrap/releases/tag/v5.3.9) · [Bootstrap Icons 1.13.2](https://github.com/twbs/icons/releases/tag/v1.13.2)

Run67’s **Test** action runs the release and project command regression suites. **Package** builds the NuGet package and symbols under `artifacts/nuget/` using the .NET 8 SDK selected in the library directory. To pack from a shell, run `bash .scripts/pack-library.sh`. [Repository commands](.scripts/README.md)

## Private container images

| Host | GHCR image | Serving process |
| --- | --- | --- |
| WebServer | `ghcr.io/cameekorg/cameek-w3cssjs-bootstrap-webserver-test` | ASP.NET Core interactive server |
| WebAssembly | `ghcr.io/cameekorg/cameek-w3cssjs-bootstrap-webassembly-test` | Nginx serving the published PWA |

Build from the repository root and run either image locally.

```sh
docker build -f samples/Cameek.W3CssJs.Bootstrap.Samples.WebServer/Dockerfile -t bootstrap-server .
docker build -f samples/Cameek.W3CssJs.Bootstrap.Samples.WebAssembly/Dockerfile -t bootstrap-wasm .
docker run --rm -p 127.0.0.1:5086:8080 bootstrap-server
docker run --rm -p 127.0.0.1:5087:8080 bootstrap-wasm
```

Run **Publish private Bootstrap test images** manually from `main` for an image-only release. A matching `vMAJOR.MINOR.PATCH` tag triggers both image and NuGet publication. The image workflow checks private package visibility and publishes Linux x64 and Arm64 images under the package version and `sha-<full Git commit>`. For the newest stable Git tag, `:latest` points to the same image as the version tag. Both images listen on port 8080. [Image workflow](.github/workflows/publish-test-images.yml)

For Rocky Linux, open DnfAdmin in Run67, connect to an account with read access to the private packages, and choose **Bootstrap Server** or **Bootstrap WASM** on the **Podman** or **Quadlet** tab. [Cameek.Run67.DnfAdmin](https://github.com/cameekorg/Cameek.Run67.DnfAdmin)

## License and related projects

CameekOrg maintains this library and its samples under the MIT license. The NuGet package includes the repository license and the original MIT notices for Bootstrap, Bootstrap Icons and the Popper code in the JavaScript bundle. The WebAssembly sample also distributes the ASP.NET Core template notice for its two PWA icons. [Repository license](LICENSE) · [Library notices](Cameek.W3CssJs.Bootstrap/wwwroot) · [PWA icon notice](samples/Cameek.W3CssJs.Bootstrap.Samples.WebAssembly/wwwroot/LICENSE-dotnet-template-icons.txt)

For syntax highlighting in Blazor, see [Cameek.W3CssJs.PrismJs](https://www.nuget.org/packages/Cameek.W3CssJs.PrismJs).
