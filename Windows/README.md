# Diagram SDK WinForms Demos

## Overview

This folder contains Windows Forms demos for the Syncfusion Diagram SDK. Each sample shows one feature, such as grids, layers, ports, data binding, or layout algorithms.

The samples live under `diagram/`, grouped by category: Appearance, Data Binding, Getting Started, Layout Algorithm, Product Showcase, Static Diagrams, and Use Case Diagrams.

Each sample folder has a `CS` subfolder. It holds one project and one solution per target framework. The file name suffix shows the target:

| Suffix | Target |
|---|---|
| `_2017` | .NET Framework 4.6.2 |
| `_NET80` | .NET 8 (`net8.0-windows`) |
| `_NET90` | .NET 9 (`net9.0-windows`) |
| `_NET10` | .NET 10 (`net10.0-windows`) |
| `_NET11` | .NET 11 (`net11.0-windows`) |

The repository contains 284 project files and 283 solution files.

Three shared files sit in this folder:

- `Directory.Build.targets` sets the Syncfusion SDK install path. It also adds the `Syncfusion.Telemetry` package to every project.
- `common/SyncfusionLicense.txt` holds the Syncfusion license key. The samples read this file at start-up.
- `Samples_DiagramSDK.xml` lists the samples and their folders. The repository does not document how this file is used.

## Prerequisites

- **Windows.** The samples use Windows Forms, and every target framework is a Windows target.
- **Visual Studio.** The solution files were saved by Visual Studio 2022 (version 17.x). The repository does not state a minimum version.
- **Visual Studio workloads.** Install the **.NET desktop development** workload. For the `_2017` projects, also install the **.NET Framework 4.6.2** targeting pack.
- **.NET SDK.** Install the SDK for the target you build. The repository does not pin an SDK version, because it has no `global.json` file.
- **.NET Desktop Runtime.** Install the runtime for the target you run. A `_NET90` sample needs the .NET 9 Desktop Runtime.
- **Syncfusion Diagram SDK 36.1.19.** Install it to the path in `Directory.Build.targets`:
  `C:\Program Files (x86)\Syncfusion\Essential Studio\Diagram SDK\36.1.19`
  The SDK folder must contain `precompiledassemblies\net462`, `net8.0-windows`, `net9.0-windows`, `net10.0-windows`, and `net11.0-windows`.
- **Syncfusion license key.** Put your key in `common/SyncfusionLicense.txt`. The file must contain only the key.
- **Internet access.** Package restore downloads `Syncfusion.Telemetry` from NuGet.org.

## Supported Frameworks

| Suffix | Target framework | Project format | Build tool |
|---|---|---|---|
| `_2017` | `net462` (`v4.6.2`) | Legacy .NET Framework project | Visual Studio (MSBuild) |
| `_NET80` | `net8.0-windows` | SDK-style | .NET 8 SDK or later |
| `_NET90` | `net9.0-windows` | SDK-style | .NET 9 SDK or later |
| `_NET10` | `net10.0-windows` | SDK-style | .NET 10 SDK or later |
| `_NET11` | `net11.0-windows` | SDK-style | .NET 11 SDK or later |

The SDK-style projects set `UseWindowsForms` to `true`. They load the Syncfusion assemblies from `precompiledassemblies\<target>` in the SDK folder.

On the test machine, the .NET 11 SDK (`11.0.100`) built the `_NET80`, `_NET90`, `_NET10`, and `_NET11` projects of the Grid sample. The machine had the .NET 8, 9, 10, and 11 runtimes installed.

## How to Run the Samples

1. Complete the steps in [Prerequisites](#prerequisites).
2. Open the solution for the target you want. For example, open `diagram\Getting Started\Diagram\CS\Diagram_NET90.sln`.
3. Select **Build > Build Solution** (Ctrl+Shift+B).
4. Select **Debug > Start Debugging** (F5) or **Debug > Start Without Debugging** (Ctrl+F5).

To build and run from the command line, use the project file and quote the path, because folder names contain spaces:

```bat
cd /d "D:\GiTia\Diagram-sdk-demos\winforms\diagram\Getting Started\Diagram\CS"
dotnet build Diagram_NET90.csproj
dotnet run --project Diagram_NET90.csproj
```

The `_2017` projects use the legacy MSBuild format, so open them in Visual Studio rather than running `dotnet build` on them. See [Troubleshooting](#troubleshooting).

**License file lookup.** The samples search for `Common\SyncfusionLicense.txt` by moving up the folder tree from the working directory, up to 20 levels. Keep the `winforms\common` folder in place, and keep each sample inside `winforms\diagram\<category>\<sample>\CS`.

## NuGet Package Restoration

- The SDK-style projects restore on build. Visual Studio restores them when you build. From the command line, run `dotnet restore <project>.csproj` to restore explicitly.
- The only NuGet package the repository declares is `Syncfusion.Telemetry`. `Directory.Build.targets` adds it with `Version="*"`, which means "use the latest version available". Restore therefore depends on the feed at the time you run it.
- The Syncfusion UI assemblies are not NuGet packages in this repository. The projects reference them by file path from the SDK folder.
- The repository has no `nuget.config`, `packages.config`, `Directory.Packages.props`, or `packages.lock.json`. It does not configure a private NuGet feed.
- The `_2017` projects do not reference `Syncfusion.Telemetry`. See [Troubleshooting](#troubleshooting).

## Troubleshooting

**Build error CS0234: `The type or namespace name 'Telemetry' does not exist in the namespace 'Syncfusion'`** (`_2017` projects)
`Program.cs` uses `Syncfusion.Telemetry`, but the legacy project file does not reference it. The build fails. A possible fix is to add a reference to `Syncfusion.Telemetry.dll` from `precompiledassemblies\net462`. This fix was not tested.

**Warning MSB3277: `Found conflicts between different versions of "Syncfusion.Telemetry"`** (SDK-style projects)
Restore resolves `Syncfusion.Telemetry` to a NuGet version, for example 35.2.15. The SDK folder provides 36.1.19. The build still succeeds, but the app may fail at start-up (see the next item).

**`FileNotFoundException: Could not load file or assembly 'Syncfusion.Telemetry, Version=36.1.19.0`** at start-up
The Grid sample builds, but it does not start on the test machine. The exception is thrown from `Form1.InitializeComponent()`. The app asks for `Syncfusion.Telemetry` version 36.1.19 and does not load it. The version conflict above is the likely cause, but this was not confirmed. Fixes are not verified. One option is to make the version in `Directory.Build.targets` match the SDK assembly, and then restore again.

**Error NETSDK1045 or a target framework not supported message**
The installed .NET SDK is older than the target. Install the SDK for that target, or build a different suffix.

**The app fails to start with "Could not load file or assembly" or a missing `Microsoft.WindowsDesktop.App` error**
Install the .NET Desktop Runtime for the target you run.

**Assembly or reference not found for Syncfusion DLLs** (MSB3245 or CS0006)
The Diagram SDK is missing, or installed in another folder. Install version 36.1.19, or change `SyncfusionInstallLocation` in `Directory.Build.targets` to the folder of your version. The version folder must contain the `precompiledassemblies` subfolder for each target.

**Warning WFO0003 about `app.manifest`**
The Grid sample's `app.manifest` contains high-DPI settings. The compiler warns about them. The warning does not stop the build.

**Restore fails**
Check your internet connection and that NuGet.org is reachable. The repository does not configure another feed.

**License messages or an empty license key**
The samples read the whole content of `common/SyncfusionLicense.txt` as the key. Check that the file contains only your key. The repository does not show what the samples do with a missing or invalid key. This was not tested.

## Additional Notes

- **Verified on the test machine:** Windows, Visual Studio 18 Professional (its MSBuild), .NET SDK 11.0.100, and Diagram SDK 36.1.19.
  - `dotnet build` succeeded with 0 errors for the Grid sample in the `_NET80`, `_NET90`, `_NET10`, and `_NET11` suffixes.
  - Building the Grid `_2017` project failed with CS0234 (see Troubleshooting).
  - Starting the Grid `_NET90` sample failed with a `FileNotFoundException` (see Troubleshooting).
- **Not verified:** building the other sample projects, opening every solution in Visual Studio, the minimum Visual Studio version, and the behavior of the samples with a valid license key.
- The Grid sample's `Program.cs` calls `Syncfusion.Telemetry.Telemetry.Disable()` before it starts the form.
- The `Grid` sample folder contains a `build.log` file from an older build on another machine. It is not used by the build.
