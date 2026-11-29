# Cameek.W3CssJs.Bootstrap

Serve Bootstrap CSS, JavaScript and Bootstrap Icons from your own Blazor or ASP.NET Core application. The package includes the static assets and a C# helper for their URLs.

In a Blazor Web App, add the stylesheets to the head of your root Razor document and the bundle before the closing body tag.

```razor
@using Cameek.W3CssJs.Bootstrap

<link href="@PathsBootstrap.BootstrapMinCss" rel="stylesheet" />
<link href="@PathsBootstrap.BootstrapIconsCss" rel="stylesheet" />
<script src="@PathsBootstrap.BootstrapBundleMinJs"></script>
```

In a standalone WebAssembly app, use the asset URLs directly in `wwwroot/index.html`.

```html
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="_content/Cameek.W3CssJs.Bootstrap/css/bootstrap-icons.css" rel="stylesheet">
<script src="_content/Cameek.W3CssJs.Bootstrap/js/bootstrap.bundle.min.js"></script>
```

Both approaches load the icon fonts through the packaged stylesheet. The JavaScript bundle includes Popper for dropdown positioning. The package includes MIT notices for the wrapper, Bootstrap, Bootstrap Icons and Popper.

The repository has runnable examples for interactive server rendering and a standalone WebAssembly PWA. [Source and samples](https://github.com/cameekorg/Cameek.W3CssJs.Bootstrap)
