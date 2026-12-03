# MAUI Diagram SDK Demos

This folder contains a .NET MAUI sample app for the Syncfusion Diagram SDK. The app, `SampleBrowser.Maui.Diagram`, opens a list of diagram samples and shows each sample on its own page. The samples are Getting Started, Node, Connector, Annotation, Mind Map, Organizational Chart, and Hierarchical Tree.

The app uses the Syncfusion MAUI packages version 36.1.19. The packages are in the `nuget` folder of this repository.

## Prerequisites

- **Visual Studio:** Visual Studio 2026 (version 18.10). The solution was saved with this version. The repository does not state the minimum supported version.
- **Visual Studio workloads:** Install the **.NET Multi-platform App UI development** workload. Install the platform SDKs for each target you plan to run.
- **.NET 11 SDK:** The project targets `net11.0`. Install the .NET 11 SDK. No `global.json` file pins an SDK version.
- **MAUI workload:** If you do not use Visual Studio, install the workload from a terminal:

  ```bat
  dotnet workload install maui
  ```

- **Network access:** Package restore uses `nuget.org` for the Microsoft MAUI packages. See [NuGet Package Restoration](#nuget-package-restoration).

## Supported Platforms

The project defines these targets in `SampleBrowser.Maui.Diagram.csproj`:

| Platform | Target framework | Minimum OS version | Build host |
|----------|------------------|--------------------|------------|
| Android | `net11.0-android` | API 24 (Android 7.0) | Not stated in repository |
| iOS | `net11.0-ios` | 15.0 | macOS with Xcode |
| Mac Catalyst | `net11.0-maccatalyst` | 17.0 | macOS with Xcode |
| Windows | `net11.0-windows10.0.19041.0` | 10.0.17763.0 (Windows 10 version 1809) | Windows only |

The Windows target is added only when the build runs on Windows. The Tizen target is commented out in the project file. Build it only after you uncomment the line and install the Tizen tools.

## How to Run the Samples

1. Open `Samples/MAUI/Diagram/SampleBrowser.Maui.Diagram.sln` in Visual Studio.
2. Select the target framework from the dropdown in the toolbar, for example **net11.0-android** or **net11.0-windows10.0.19041.0**.
3. Select the startup project `SampleBrowser.Maui.Diagram`. It is the only project in the solution.
4. Select a device or emulator for Android, a simulator or device for iOS, or the **Windows Machine** profile for Windows.
5. Press **F5** to run with debugging, or **Ctrl+F5** to run without it.

The Windows profile in `Properties/launchSettings.json` runs the app as an MSIX package.

You can also run the app from a terminal. Run these commands from the `maui` folder:

```bat
dotnet build Samples/MAUI/Diagram/SampleBrowser.Maui.Diagram/SampleBrowser.Maui.Diagram.csproj -t:Run -f net11.0-android
dotnet build Samples/MAUI/Diagram/SampleBrowser.Maui.Diagram/SampleBrowser.Maui.Diagram.csproj -t:Run -f net11.0-windows10.0.19041.0
```

Change `-f` to `net11.0-ios` or `net11.0-maccatalyst` on a Mac with Xcode.

## NuGet Package Restoration

The solution uses `Samples/MAUI/Diagram/NuGet.Config`. The config file contains two package sources:

- **Local Syncfusion MAUI Source Package 36.1.19:** The `maui/nuget` folder. It holds the Syncfusion packages and `SampleBrowser.Maui.Base` at version 36.1.19.
- **nuget.org:** The public NuGet feed. It provides `Microsoft.Maui.Controls` and the other packages that the local folder does not contain.

Visual Studio restores packages when you build. To restore from a terminal, run:

```bat
dotnet restore Samples/MAUI/Diagram/SampleBrowser.Maui.Diagram.sln
```

The local source path is relative to `NuGet.Config`. Keep the `nuget` folder in its place in the repository. Do not change the package versions in the project file unless the `nuget` folder contains the matching packages.

## Troubleshooting

| Problem | Cause and fix |
|---------|---------------|
| The build reports that `net11.0-android`, `net11.0-ios`, or another target is not supported. | The .NET 11 SDK or the MAUI workload is missing. Install the .NET 11 SDK, then run `dotnet workload install maui`. Restart Visual Studio. |
| The Windows target does not appear. | The Windows target is added only on Windows. Install the Windows 10 SDK that includes version 10.0.19041.0. |
| Restore fails with `NU1101`, `NU1102`, or a timeout. | The machine cannot reach `nuget.org`. Check your network, proxy, or firewall settings. Then run `dotnet nuget locals all --clear` and restore again. |
| Restore cannot find the Syncfusion packages. | The `nuget` folder moved or is missing. Keep `Samples/MAUI/Diagram/NuGet.Config` and the `maui/nuget` folder in their repository positions. |
| The build stops with warnings reported as errors. | The Debug and Release configurations set `TreatWarningsAsErrors` to `true`. Fix the reported warnings before you build. |
| iOS or Mac Catalyst does not build on Windows. | Apple targets need a Mac with Xcode. Build these targets on a Mac. |
| A Syncfusion license message appears. | The project embeds `SyncfusionLicense.txt`. Replace the key in that file with a valid key. |

## Additional Notes

- The repository does not state which Visual Studio, .NET SDK, or workload versions were tested. Check the build on your own setup before you rely on these steps.
- The repository does not contain the workload names, the `maui` workload ID, or the name "Visual Studio 2026". These come from Microsoft's product documentation. The solution file gives the version number 18.10.
- The repository does not name the platform SDK versions that the workload installs. The local Syncfusion packages declare target frameworks for Android 37.0, iOS 27.2, and Mac Catalyst 27.2. Install the platform SDKs that match these versions.
- The repository does not show where the Syncfusion license key is registered in code. The `SampleBrowser.Maui.Base` package contains that code. Its source is not in this repository.
- The Release-Xml configuration is defined in the solution. Its settings match Release. The repository does not state its purpose.
- No emulator, simulator, or device is named in the repository. Use any target that your installed platform SDKs support.
