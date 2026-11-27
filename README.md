# Cameek.W3CssJs.Bootstrap

![NuGet](https://img.shields.io/nuget/v/Cameek.W3CssJs.Bootstrap?label=NuGet&logo=nuget)  
![.NET](https://img.shields.io/badge/.NET-8.0-blue?logo=dotnet)

**Cameek.W3CssJs.Bootstrap** is a Razor Class Library (RCL) that contains static assets (CSS, JavaScript, and Fonts) for [Bootstrap 5](https://getbootstrap.com/).  
It is intended to be referenced from other Blazor or Razor ASP.NET Core projects to enable easy styling and responsive layout support.

This library supports both Blazor WebAssembly and Blazor Server applications.

---

## ✨ Features

- Includes full Bootstrap 5.3.8 core (CSS + JS)
- Includes Grid, Reboot, and Utilities modules (minified and RTL)
- Provides Bootstrap JavaScript bundles (standard, bundle, and ESM versions)
- Includes **Bootstrap Icons 1.13.2** CSS + web fonts (`.woff`, `.woff2`)
- Files are accessible under `_content/Cameek.W3CssJs.Bootstrap/`
- Ideal for offline or self-contained Blazor deployment

---

## 📦 Installation

Install from NuGet:

```bash
dotnet add package Cameek.W3CssJs.Bootstrap --version 5.3.10
```

Or add directly to your `.csproj`:

```xml
<PackageReference Include="Cameek.W3CssJs.Bootstrap" Version="5.3.10" />
```

---

## 🛠 Usage

In your `index.html` (Blazor WebAssembly) or `_Host.cshtml` (Blazor Server), include:

### ✅ Basic Bootstrap (CSS + Bundle JS)

```html
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap.min.css" rel="stylesheet" />
<script src="_content/Cameek.W3CssJs.Bootstrap/js/bootstrap.bundle.min.js"></script>
```

### 🧩 Optional Extensions (Grid, RTL, Utilities)

```html
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap-grid.min.css" rel="stylesheet" />
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap-utilities.rtl.min.css" rel="stylesheet" />
```

### 🎨 Bootstrap Icons (Fonts)

```html
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap-icons.css" rel="stylesheet" />
```

This CSS file will automatically load fonts from:

- `_content/Cameek.W3CssJs.Bootstrap/css/fonts/bootstrap-icons.woff2`
- `_content/Cameek.W3CssJs.Bootstrap/css/fonts/bootstrap-icons.woff`

---

## 📄 License

This package redistributes official Bootstrap and Bootstrap Icons assets under their respective [MIT license](https://github.com/twbs/bootstrap/blob/main/LICENSE).  
See the included `LICENSE-bootstrap.txt` and `LICENSE-bootstrap-icons.txt` in the NuGet package.

---

## 👤 Author

Created and maintained by [CameekOrg](https://github.com/cameekorg).  
This project is intended for internal use across Cameek-based Blazor solutions.

---

## 📬 Related Projects

- [Cameek.W3CssJs.PrismJs](https://www.nuget.org/packages/Cameek.W3CssJs.PrismJs) – PrismJS syntax highlighting for Blazor
- [Bootstrap](https://getbootstrap.com/) – Open-source UI toolkit for building responsive web apps

## Run the test hosts

The solution contains the .NET 8 Razor class library and two .NET 10 Blazor apps. Both load Bootstrap CSS, JavaScript and Bootstrap Icons through the library’s `_content/Cameek.W3CssJs.Bootstrap/` URLs. Choose **Alert style → Warning** to open the Bootstrap dropdown and see Blazor update the preview in each hosting model.

From the repository root, build with the .NET 10 SDK. Start each host in its own terminal.

```bash
dotnet build Cameek.W3CssJs.Bootstrap.sln
dotnet run --project samples/Cameek.W3CssJs.Bootstrap.WebServerTest --urls http://localhost:5086
dotnet run --project samples/Cameek.W3CssJs.WebAssemblyTest --urls http://localhost:5087
```

## Private container images

| Host | GHCR image | Serving process |
| --- | --- | --- |
| Blazor Server | `ghcr.io/cameekorg/cameek-w3cssjs-bootstrap-webserver-test` | ASP.NET Core with an interactive server circuit |
| Blazor WebAssembly | `ghcr.io/cameekorg/cameek-w3cssjs-bootstrap-webassembly-test` | Nginx serving the published static app |

Run **Publish private Bootstrap test images** manually from `main` for an image-only release. A matching `vMAJOR.MINOR.PATCH` tag starts both image and NuGet publication. The image workflow verifies private package visibility and publishes Linux x64 and Arm64 images under the package version and `sha-<full Git commit>`. Both apps listen on container port **8080**. [Image workflow](.github/workflows/publish-test-images.yml)

To build the images locally, run these commands from the repository root.

```bash
docker build -f samples/Cameek.W3CssJs.Bootstrap.WebServerTest/Dockerfile -t bootstrap-server .
docker build -f samples/Cameek.W3CssJs.WebAssemblyTest/Dockerfile -t bootstrap-wasm .
docker run --rm -p 127.0.0.1:5086:8080 bootstrap-server
```

To deploy on Rocky Linux, open DnfAdmin in Run67, connect to the destination account, and choose **Bootstrap Server** or **Bootstrap WASM** on the **Podman** or **Quadlet** tab. The destination account needs read access to the private packages. [Cameek.Run67.DnfAdmin](https://github.com/cameekorg/Cameek.Run67.DnfAdmin)

## Refresh bundled assets

NuGet wrapper **5.3.10** bundles Bootstrap **5.3.8**
and Bootstrap Icons **1.13.2**, verified against the official npm registry and
upstream releases on 2026-11-08. The wrapper version is independent of Bootstrap.

Run `bash .scripts/download-bootstrap.sh` from the repository root, or
`.scripts\download-bootstrap.bat` on Windows. Both download the pinned CSS, JS,
source maps, icon fonts and matching licenses, and stop on failed requests.

Build the library package with the .NET 8 SDK. The output goes to `artifacts/nuget`.

```bash
bash .scripts/project.sh pack
```

Upstream: [Bootstrap releases](https://github.com/twbs/bootstrap/releases) and
[Bootstrap Icons 1.13.2](https://github.com/twbs/icons/releases/tag/v1.13.2).
