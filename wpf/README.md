# WPF Diagram SDK Demos

This folder contains WPF demo applications for the Syncfusion Diagram SDK. The demos cover flowcharts, mind maps, sequence and activity diagrams, organization layouts, and AI-assisted diagram generation.

The samples run on .NET Framework 4.6.2 and on modern .NET (8, 9, 10, and 11). Syncfusion assemblies come from NuGet packages.

## Folder structure

| Folder or file | Purpose |
|----------------|---------|
| `diagram/` | Demo application and diagram demo library. Contains one solution per target framework. |
| `common/` | Shared demo library used by the demo application. |
| `targets/` | MSBuild files that set the target framework for each version. |
| `SyncfusionLicense.txt` | Syncfusion license key read at startup. See [License key](#license-key). |

## Prerequisites

- **Visual Studio:** Visual Studio 2022 version 17.12 or later, or Visual Studio 2026. The solutions were saved with Visual Studio 17.12.
- **Workload:** Install the **.NET desktop development** workload.
- **.NET Framework 4.6.2 targeting pack:** Required for the .NET Framework solution. Install it from the Visual Studio Installer under **Individual components** if it is missing.
- **.NET SDK:** Install the SDK for each modern version you plan to run: .NET 8, .NET 9, .NET 10, or .NET 11.
- **NuGet access:** The build restores Syncfusion and other packages from `nuget.org`. Restore requires network access to that source.

## Solutions

All solutions are in the `diagram/` folder.

| Target | Solution | Target framework |
|--------|----------|------------------|
| .NET Framework | `syncfusion.diagramdemos.wpf_Net462.sln` | `net462` |
| .NET 8 | `syncfusion.diagramdemos.wpf_Net80.sln` | `net8.0-windows` |
| .NET 9 | `syncfusion.diagramdemos.wpf_Net90.sln` | `net9.0-windows` |
| .NET 10 | `syncfusion.diagramdemos.wpf_Net10.sln` | `net10.0-windows` |
| .NET 11 | `syncfusion.diagramdemos.wpf_Net11.sln` | `net11.0-windows` |

Each solution contains the demo application, the shared `common` library, and the diagram demo library for that target.

## How to run the samples

### .NET Framework (net462)

1. Open `diagram\syncfusion.diagramdemos.wpf_Net462.sln` in Visual Studio.
2. Right-click the solution and select **Restore NuGet Packages**.
3. Set `syncfusion.diagramdemos.wpf_Net462` as the startup project.
4. Press **F5** to run with debugging, or **Ctrl+F5** to run without it.

### .NET 8, .NET 9, .NET 10, and .NET 11

1. Open the solution for your version in Visual Studio, for example `diagram\syncfusion.diagramdemos.wpf_Net80.sln`.
2. Set `syncfusion.diagramdemos.wpf_Net80` as the startup project. Use the matching project name for other versions.
3. Press **F5** or **Ctrl+F5**.

You can also run a modern demo from a terminal:

```bat
dotnet run --project diagram\syncfusion.diagramdemos.wpf_Net80.csproj
```

Replace `Net80` with `Net90`, `Net10`, or `Net11` to run another version.

## Package restore

Visual Studio restores packages when you build. To restore manually:

- **Visual Studio:** Right-click the solution and select **Restore NuGet Packages**.
- **Modern .NET:** Run `dotnet restore diagram\syncfusion.diagramdemos.wpf_Net80.csproj` (or the project for your version).
- **.NET Framework:** Run `nuget restore diagram\syncfusion.diagramdemos.wpf_Net462.sln`, or `msbuild diagram\syncfusion.diagramdemos.wpf_Net462.sln /t:Restore`.

The project files reference Syncfusion packages with `Version="*"`. Restore therefore uses the latest available version of each package. To get repeatable builds, pin the package versions in the project files before you build for a release.

## License key

The demos register the Syncfusion license key in `SyncfusionLicense.txt`. At startup, the app searches its own folder and up to 12 parent folders for this file. Replace the contents with your own license key. Do not commit a real license key to the repository.

## AI demos

The Smart Flow Chart, Smart Mind Map, and Smart Sequence Diagram samples call Azure OpenAI. When you open one of these samples, the AI settings dialog asks for:

- The Azure OpenAI endpoint.
- The API key.
- The model name.

The demos do not store these values in the repository. Other samples do not need these values.

## Troubleshooting

| Problem | Cause and fix |
|---------|---------------|
| The SDK `Microsoft.NET.Sdk` or a compatible .NET SDK was not found. | The required .NET SDK is missing. Install the .NET 8, 9, 10, or 11 SDK, then restart Visual Studio. |
| The .NET Framework 4.6.2 targeting pack is missing. | Install **.NET Framework 4.6.2 targeting pack** from the Visual Studio Installer. |
| The .NET 11 project does not load or build. | Your Visual Studio version does not support the .NET 11 SDK. Update Visual Studio, then install the .NET 11 SDK. |
| Restore fails with `NU1101`, `NU1102`, or a timeout. | The machine cannot reach `nuget.org`. Check your network, proxy, or firewall settings. Then run `dotnet nuget locals all --clear` and restore again. |
| Build errors appear after a restore. | `Version="*"` pulled a newer package release that differs from the code. Pin the Syncfusion package versions to the release the samples were built with. |
| A Syncfusion license message appears. | The license key in `SyncfusionLicense.txt` is missing, expired, or invalid. Replace it with a valid key. |
