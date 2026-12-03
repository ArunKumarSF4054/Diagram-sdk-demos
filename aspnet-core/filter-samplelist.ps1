# =============================================================================
# filter-samplelist.ps1
# Filters the Syncfusion EJ2 ASP.NET Core Sample Browser to only the
# components belonging to the selected category.
#
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File filter-samplelist.ps1 -Category Grid
#
# Supported categories:
#   Grid | Charts | Diagram | RichTextEditor | Scheduler | Gantt | FileManager
# =============================================================================

param([string]$Category = "Grid")

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# =============================================================================
# CATEGORY DEFINITIONS
# =============================================================================

# samplelist.js "directory" field values to KEEP
$sampleListDirs = @{
    "Grid"            = @("Grid","PivotTable","TreeGrid")
    "Charts"          = @("Chart","ThreeDimensionsChart","CircularChart3D","StockChart",
                          "ArcGauge","CircularGauge","HeatMapChart","LinearGauge",
                          "Maps","RangeNavigator","SmithChart","SparkLine", "DashboardLayout",
                          "Barcode","TreeMap","BulletChart","Sankey")
    "Diagram"         = @("Diagram")
    "RichTextEditor"  = @("RichTextEditor","MarkdownEditor","BlockEditor")
    "Scheduler"       = @("Schedule","Calendar","DatePicker","DateRangePicker",
                          "DateTimePicker","TimePicker")
    "Gantt"           = @("Gantt","Kanban")
    "FileManager"     = @("FileManager")
}

# Pages\ subfolders to KEEP (always include Shared)
$pagesFolders = @{
    "Grid"            = @("Grid","PivotTable","TreeGrid","Shared")
    "Charts"          = @("Chart","ThreeDimensionsChart","CircularChart3D","StockChart",
                          "ArcGauge","CircularGauge","HeatMapChart","LinearGauge",
                          "Maps","RangeNavigator","SmithChart","SparkLine","DashboardLayout",
                          "Barcode","TreeMap","BulletChart","Sankey","Shared")
    "Diagram"         = @("Diagram","Shared")
    "RichTextEditor"  = @("RichTextEditor","MarkdownEditor","BlockEditor","Shared")
    "Scheduler"       = @("Schedule","Calendar","DatePicker","DateRangePicker",
                          "DateTimePicker","TimePicker","Shared")
    "Gantt"           = @("Gantt","Kanban","Shared")
    "FileManager"     = @("FileManager","Shared")
}

# Pages\ root-level files that are CATEGORY-SPECIFIC (should be removed if not for this category).
# Only Hub files are category-specific; other root files are always kept.
$categorySpecificPagesFiles = @{
    "Grid"            = @()
    "Charts"          = @()
    "Diagram"         = @("DiagramHub.cs")
    "RichTextEditor"  = @()
    "Scheduler"       = @("ScheduleHub.cs")
    "Gantt"           = @()
    "FileManager"     = @()
}

# Pages\ specific files to REMOVE per category (folder/filename patterns).
# Format: "FolderName/FileName.cshtml" or similar paths within Pages\
$pagesToRemove = @{
    "Grid"            = @()
    "Charts"          = @()
    "Diagram"         = @()
    "RichTextEditor"  = @()
    "Scheduler"       = @()
    "Gantt"           = @()
    "FileManager"     = @()
}

# Views\ subfolders to KEEP (Home and Shared always kept automatically)
$viewsFolders = @{
    "Grid"            = @("TreeGrid")
    "Charts"          = @()
    "Diagram"         = @()
    "RichTextEditor"  = @()
    "Scheduler"       = @()
    "Gantt"           = @()
    "FileManager"     = @()
}

# Tag helper assembly names to KEEP per category.
# Microsoft.AspNetCore.Mvc.TagHelpers is ALWAYS kept (handled separately).
# Syncfusion.AspNetCore.Base is ALWAYS kept.
$tagHelpers = @{
    "Grid"            = @("Syncfusion.AspNetCore.Base",
                          "Syncfusion.AspNetCore.Grid",
                          "Syncfusion.AspNetCore.TreeGrid",
                          "Syncfusion.AspNetCore.PivotView",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.Popups")
    "Charts"          = @("Syncfusion.AspNetCore.Base",
                          "Syncfusion.AspNetCore.Charts",
                          "Syncfusion.AspNetCore.Chart3D",
                          "Syncfusion.AspNetCore.CircularChart3D",
                          "Syncfusion.AspNetCore.BulletChart",
                          "Syncfusion.AspNetCore.CircularGauge",
                          "Syncfusion.AspNetCore.LinearGauge",
                          "Syncfusion.AspNetCore.HeatMap",
                          "Syncfusion.AspNetCore.Maps",
                          "Syncfusion.AspNetCore.RangeNavigator",
                          "Syncfusion.AspNetCore.Smithchart",
                          "Syncfusion.AspNetCore.Sparkline",
                          "Syncfusion.AspNetCore.StockChart",
                          "Syncfusion.AspNetCore.TreeMap",
                          "Syncfusion.AspNetCore.BarcodeGenerator",
                          "Syncfusion.AspNetCore.Sankey",
                          "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.Popups")
    "Diagram"         = @("Syncfusion.AspNetCore.Base",
                          "Syncfusion.AspNetCore.Diagram",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.LinearGauge",
                          "Syncfusion.AspNetCore.CircularGauge",
                          "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists")
    "RichTextEditor"  = @("Syncfusion.AspNetCore.Base",
                          "Syncfusion.AspNetCore.RichTextEditor",
                          "Syncfusion.AspNetCore.BlockEditor",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.SmartComponents",
						  "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.InteractiveChat",
                          "Syncfusion.AspNetCore.Lists")
    "Scheduler"       = @("Syncfusion.AspNetCore.Base",
                          "Syncfusion.AspNetCore.Schedule",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.Notifications")
    "Gantt"           = @("Syncfusion.AspNetCore.Base",
                          "Syncfusion.AspNetCore.Gantt",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.Kanban",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.TreeGrid",
                          "Syncfusion.AspNetCore.Grid",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Popups")
    "FileManager"     = @("Syncfusion.AspNetCore.Base",
                          "Syncfusion.AspNetCore.FileManager",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.Grid",
                          "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists")
}

# NuGet packages (Syncfusion.AspNetCore.*) to KEEP per category.
# Non-Syncfusion packages are never touched.
$nugetPackages = @{
    "Grid"            = @("Syncfusion.AspNetCore.Grid",
                          "Syncfusion.AspNetCore.TreeGrid",
                          "Syncfusion.AspNetCore.PivotView",
                          "Syncfusion.AspNetCore.EJ2.Linq",
                          "Syncfusion.EJ2.ExcelExport",
                          "Syncfusion.EJ2.WordExport",
                          "Syncfusion.EJ2.PdfExport",
                          "Syncfusion.Compression",
                          "Syncfusion.Pdf.Base",
                          "Syncfusion.XlsIO.Base",
                          "Syncfusion.DocIO.Base",
                          "Syncfusion.Presentation.Base",
                          "Syncfusion.Pdf.Net.Core",
                          "Syncfusion.Compression.Net.Core",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Themes",
                          "Syncfusion.Licensing")
    "Charts"          = @("Syncfusion.AspNetCore.Charts",
                          "Syncfusion.AspNetCore.Chart3D",
                          "Syncfusion.AspNetCore.CircularChart3D",
                          "Syncfusion.AspNetCore.BulletChart",
                          "Syncfusion.AspNetCore.CircularGauge",
                          "Syncfusion.AspNetCore.LinearGauge",
                          "Syncfusion.AspNetCore.HeatMap",
                          "Syncfusion.AspNetCore.Maps",
                          "Syncfusion.AspNetCore.RangeNavigator",
                          "Syncfusion.AspNetCore.Smithchart",
                          "Syncfusion.AspNetCore.Sparkline",
                          "Syncfusion.AspNetCore.StockChart",
                          "Syncfusion.AspNetCore.TreeMap",
                          "Syncfusion.AspNetCore.BarcodeGenerator",
                          "Syncfusion.AspNetCore.Sankey",
                          "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Themes",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.Licensing")
    "Diagram"         = @("Syncfusion.AspNetCore.Diagram",
                          "Syncfusion.AspNetCore.LinearGauge",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.CircularGauge",
                          "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Themes",
                          "StackExchange.Redis",
                          "Microsoft.AspNetCore.SignalR.StackExchangeRedis",
                          "Microsoft.Extensions.Caching.Redis",
                          "Syncfusion.Licensing")
    "RichTextEditor"  = @("Syncfusion.AspNetCore.RichTextEditor",
                          "Syncfusion.AspNetCore.BlockEditor",
						  "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.SmartComponents",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Themes",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.InteractiveChat",
                          "Syncfusion.Licensing")
    "Scheduler"       = @("Syncfusion.AspNetCore.Schedule",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Themes",
                          "Syncfusion.Licensing")
    "Gantt"           = @("Syncfusion.AspNetCore.Gantt",
                          "Syncfusion.AspNetCore.Kanban",
                          "Syncfusion.AspNetCore.TreeGrid",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.Grid",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Themes",
                          "Syncfusion.Licensing")
    "FileManager"     = @("Syncfusion.AspNetCore.FileManager",
                          "Syncfusion.AspNetCore.Buttons",
                          "Syncfusion.AspNetCore.Grid",
                          "Syncfusion.AspNetCore.Layouts",
                          "Syncfusion.AspNetCore.Calendars",
                          "Syncfusion.AspNetCore.DropDowns",
                          "Syncfusion.AspNetCore.Navigations",
                          "Syncfusion.AspNetCore.Notifications",
                          "Syncfusion.AspNetCore.Lists",
                          "Syncfusion.AspNetCore.Inputs",
                          "Syncfusion.AspNetCore.SplitButtons",
                          "Syncfusion.AspNetCore.Popups",
                          "Syncfusion.AspNetCore.Themes",
                          "Syncfusion.Licensing")
}

# Controllers subfolder names to KEEP per category.
# Matching uses the FIRST subfolder name under Controllers# e.g. Controllers\TreeGrid\ServerSideExportingController.cs -> subfolder "TreeGrid"
# Files sitting directly in Controllers\ (no subfolder) use $controllerRootFilePatterns.
$controllerSubfolders = @{
    "Grid"            = @()
    "Charts"          = @()
    "Diagram"         = @("Diagram")
    "RichTextEditor"  = @("RichTextEditor","SmartComponents")
    "Scheduler"       = @("Schedule")
    "Gantt"           = @("Gantt","Kanban")
    "FileManager"     = @("FileManager")
}

# Root-level Controllers\*.cs filename patterns to KEEP (files directly in Controllers\).
$controllerRootFilePatterns = @{
    "Grid"            = @()
    "Charts"          = @()
    "Diagram"         = @()
    "RichTextEditor"  = @("*AIController*","*AI*")
    "Scheduler"       = @()
    "Gantt"           = @()
    "FileManager"     = @()
}

# Models\ files to KEEP per category (exact filenames, case-insensitive).
# Files NOT listed in ANY category are NEVER removed (uncategorised files are safe).
# Files listed in multiple categories are kept when ANY of those categories is selected.
$modelFiles = @{
    "Grid"            = @(
                          # Grid component
                          "Product.cs", "InventorDetails.cs", "OrdersDetails.cs", "SalesData.cs", "InventoryStoreData.cs"
                          "Merge.cs", "EmployeeDetails.cs", "OrdersTrackData.cs", "Customer.cs",
                          "Employee.cs", "OverallData.cs", "ExportEmployeeDetails.cs", "Category.cs",
                          "EmployeeView.cs", "TaskDetail.cs", "DialogTemplateModel.cs", "AppointmentDetails.cs"
                          "FifaStatisticsData.cs", "Country.cs", "EnergyData.cs", "SupportData.cs",
                          "TelecastData.cs", "PizzaData.cs", "Status.cs", "OrderedData.cs","ProductDetailsData.cs",
                          # Orders class lives in OrdersDetails.cs
                          "OrdersDetails.cs",
                          # PivotTable
                          "LiveData.cs", "PivotTableData.cs",
                          # TreeGrid
                          "Vegetables.cs", "VegetableData.cs", "VegetablesData.cs",
                          # Shared model kept in all categories except Charts
                          "Position.cs"
                        )
    "Charts"          = @(
                          "LinearGuageList.cs"
                        )
    "Diagram"         = @(
                          # DiagramModel.cs contains DiagramRect, DiagramData, DiagramUpdateMessage,
                          # DiagramUser, SelectionEvent, SelectorBounds
                          "DiagramModel.cs",
                          # Shared model kept in all categories except Charts
                          "Position.cs"
                        )
    "RichTextEditor"  = @(
                          "RichTextEditorData.cs",
                          # BlockEditor: BlockData (also has UserModel inside)
                          "BlockData.cs",
                          # Mention component
                          "Mention.cs",
                          # MentionIntegration (EmailData / mention integration helpers)
                          "MentionIntegration.cs",
                          # Tag class used by BlockEditor
                          "Tag.cs",
                          # Shared model kept in all categories except Charts
                          "Position.cs"
                        )
    "Scheduler"       = @(
                          # ScheduleData.cs contains ScheduleData + many nested classes
                          # (ResourceDataSourceModel, Employees, EventsData, ResourceData,
                          #  ResourceEventsData, RoomData, ConsultantDataSourceModel,
                          #  QuickInfoDataSourceModel, BlockData-inner, etc.)
                          "ScheduleData.cs",
                          # ScheduleEvents / ScheduleEventsData
                          "ScheduleEvents.cs", "ScheduleEventsData.cs",
                          # EmployeeShiftManagementData contains EmployeeImage, RoleData,
                          # DesignationData, StaffMember, EmployeeNames, Shift
                          "EmployeeShiftManagementData.cs",
                          # EventManagementData contains RoomData, Room, DropDownItem,
                          # EventManagementData, EventManagementDataSource
                          "EventManagementData.cs",
                          # Employees list model
                          "Employees.cs",
                          # Product is shared with Grid
                          "Product.cs",
                          # DatePickerFormData contains DateFormats (used by Scheduler/DatePicker)
                          "DatePickerFormData.cs",
                          # Shared model kept in all categories except Charts
                          "Position.cs"
                        )
    "Gantt"           = @(
                          # GanttData.cs also contains DropDownData used by TreeGrid
                          "GanttData.cs",
                          # Shared model kept in all categories except Charts
                          "Position.cs"
                        )
    "FileManager"     = @(
                          # Shared model kept in all categories except Charts
                          "Position.cs"
                        )
    "UIComponents"    = @(
                          # UIComponents model files — removed when building any other category
                          # These files depend on Syncfusion.EJ2.InteractiveChat and Syncfusion.EJ2.QueryBuilder
                          # which are not available after UIComponents removal
                          "ChatMessagesData.cs",
                          "QueryTemplateModel.cs",
                          "QueryBuilderData.cs",
                          "PromptResponseData.cs"
                        )
}

# Services\ files to KEEP per category (exact filenames, case-insensitive).
# All other .cs files in Services\ are removed.
$serviceFiles = @{
    "Grid"            = @()
    "Charts"          = @()
    "Diagram"         = @("DiagramService.cs","IDiagramService.cs",
                          "IRedisService.cs","RedisService.cs")
    "RichTextEditor"  = @("AIService.cs","UserTokenService.cs")
    "Scheduler"       = @()
    "Gantt"           = @()
    "FileManager"     = @()
}

# Non-Syncfusion packages that are ONLY needed for AI-enabled categories.
# Removed from all .csproj files when the selected category does not use AI features.
# Package names are matched exactly (version is ignored).
$aiOnlyPackages  = @(
    "Microsoft.Extensions.AI",
    "Microsoft.Extensions.AI.OpenAI",
    "Azure.AI.OpenAI"
)
$aiCategories    = @("RichTextEditor")

# Packages that are ONLY needed for the Grid category.
# Removed from all .csproj files for every other category.
$gridOnlyPackages = @(
    "Syncfusion.Pdf.Net.Core",
    "Syncfusion.Compression.Net.Core"
    "Syncfusion.XlsIO.Net.Core"
)
$gridOnlyCategories = @("Grid")

# Packages to REMOVE from the Grid category specifically.
# Grid category no longer maintains these packages.
$gridRemovePackages = @(
    "Syncfusion.EJ2.GridExport.Core"
)

# Packages that are ONLY needed for the Diagram category.
# Removed from all .csproj files for every other category.
$diagramOnlyPackages = @(
    "StackExchange.Redis",
    "Microsoft.AspNetCore.SignalR.StackExchangeRedis",
    "Microsoft.Extensions.Caching.Redis"
)
$diagramOnlyCategories = @("Diagram")

# Default landing page redirect URL per category (written to Pages\Index.cshtml.cs).
$redirectUrls = @{
    "Grid"            = "/grid/gridoverview"
    "Charts"          = "/chart/overview"
    "Diagram"         = "/diagram/flowchart"
    "RichTextEditor"  = "/richtexteditor/overview"
    "Scheduler"       = "/schedule/overview"
    "Gantt"           = "/gantt/overview"
    "FileManager"     = "/filemanager/overview"
}

# launchSettings.json port numbers per category.
# The specified port is applied to both the IIS Express applicationUrl and the
# EJ2CoreSampleBrowser (Kestrel) applicationUrl — the two profiles are never
# run simultaneously so sharing the same port is safe.
$launchSettingsPorts = @{
    "Grid"           = 61600
    "Charts"         = 61601
    "Gantt"          = 61602
    "Scheduler"      = 61603
    "Diagram"        = 61604
    "FileManager"    = 61605
    "RichTextEditor" = 61606
}

# Program.cs #region blocks to REMOVE per category.
# Each entry is the exact region NAME (the text after "#region ").
# The script removes from "#region <name>" up to and including its matching "#endregion".
$regionsToRemove = @{
    "Grid"            = @("Schedule Usings","Schedule Configuration","AI Usings","Diagram Usings","AI Configuration",
                          "Diagram Configuration","Schedule Hub Configuration","Diagram Hub Configuration")
    "Charts"          = @("Schedule Usings","Schedule Configuration","AI Usings","Diagram Usings","AI Configuration",
                          "Diagram Configuration","Schedule Hub Configuration","Diagram Hub Configuration")
    "Diagram"         = @("Schedule Usings","Schedule Configuration","AI Usings","AI Configuration","Schedule Hub Configuration","Diagram Hub Configuration")
    "RichTextEditor"  = @("Schedule Usings","Schedule Configuration","Diagram Usings","Diagram Configuration","Schedule Hub Configuration","Diagram Hub Configuration")
    "Scheduler"       = @("AI Usings","Diagram Usings","AI Configuration",
                          "Diagram Configuration","Diagram Hub Configuration")
    "Gantt"           = @("Schedule Usings","Schedule Configuration","AI Usings","Diagram Usings","AI Configuration",
                          "Diagram Configuration","Schedule Hub Configuration","Diagram Hub Configuration")
    "FileManager"     = @("Schedule Usings","Schedule Configuration","AI Usings","Diagram Usings","AI Configuration",
                          "Diagram Configuration","Schedule Hub Configuration","Diagram Hub Configuration")
}

# =============================================================================
# VALIDATE
# =============================================================================

if (-not $sampleListDirs.ContainsKey($Category)) {
    Write-Error "Unknown category '$Category'. Valid values: $($sampleListDirs.Keys -join ', ')"
    exit 1
}

Write-Host ""
Write-Host "======================================================"
Write-Host "  Category : $Category"
Write-Host "======================================================"
Write-Host ""

# =============================================================================
# HELPER FUNCTIONS
# =============================================================================

function Remove-RegionBlock {
    param(
        [string]$Content,
        [string]$RegionName
    )
    # Matches:
    #   optional whitespace + #region <RegionName> + rest of line (LF or CRLF)
    #   ... everything in between (non-greedy, multiline) ...
    #   optional whitespace + #endregion + rest of line
    # Uses [regex]::Escape so spaces in region names are handled safely.
    $escaped = [regex]::Escape($RegionName)
    $pattern = "(?m)[ \t]*#region[ \t]+" + $escaped + "[^\r\n]*(\r?\n)[\s\S]*?[ \t]*#endregion[^\r\n]*(\r?\n?)"
    $result = [regex]::Replace($Content, $pattern, "")
    return $result
}

# =============================================================================
# PART 1 : samplelist.js - filter kept components + remove // Ignore: From Build blocks
# =============================================================================

$sampleListPath = "wwwroot\scripts\samplelist.js"
if (Test-Path $sampleListPath) {
    Write-Host "[1/15] Filtering samplelist.js ..."

    $raw = Get-Content $sampleListPath -Raw -Encoding UTF8
    $originalRaw = $raw

    # -----------------------------------------------------------------------
    # Step 1: Extract ignore blocks and find files to remove
    # -----------------------------------------------------------------------
    $ignorePattern = '(?s)//\s*Ignore:\s*From Build(.*?)//\s*End:\s*Ignore'
    $ignoreMatches = [regex]::Matches($originalRaw, $ignorePattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)

    $filesToRemove = @()
    foreach ($m in $ignoreMatches) {
        $block = $m.Groups[1].Value

        $dir = $null
        $url = $null

        # Match "directory" (component) or "dir" (sample level)
        if ($block -match '"(?:directory|dir)"\s*:\s*"([^"]+)"') {
            $dir = $Matches[1].Trim()
        }
        if ($block -match '"url"\s*:\s*"([^"]+)"') {
            $url = $Matches[1].Trim()
        }

        if ($dir -and $url) {
            $basePath = "Pages\$dir\$url"
            $filesToRemove += "$basePath.cshtml"
            $filesToRemove += "$basePath.cshtml.cs"
        } else {
            Write-Warning "    Could not extract dir/url from ignore block: $block"
        }
    }

    $filesToRemove = $filesToRemove | Select-Object -Unique

    # -----------------------------------------------------------------------
    # Step 2: Remove the ignore comment blocks from samplelist.js
    # -----------------------------------------------------------------------
    $raw = [regex]::Replace($raw, '(?s)//\s*Ignore:\s*From Build.*?//\s*End:\s*Ignore', '', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)

    # -----------------------------------------------------------------------
    # Step 3: Keep only desired directories
    # -----------------------------------------------------------------------
    $keep = $sampleListDirs[$Category]

    # Brace-depth parser
    $start  = $raw.IndexOf("[")
    $end    = $raw.LastIndexOf("]")
    $header = $raw.Substring(0, $start + 1)
    $footer = $raw.Substring($end)
    $inner  = $raw.Substring($start + 1, $end - $start - 1)

    $blocks = [System.Collections.Generic.List[string]]::new()
    $depth  = 0
    $s      = -1
    $chars  = $inner.ToCharArray()

    for ($i = 0; $i -lt $chars.Length; $i++) {
        if ($chars[$i] -eq "{") {
            if ($depth -eq 0) { $s = $i }
            $depth++
        } elseif ($chars[$i] -eq "}") {
            $depth--
            if ($depth -eq 0) {
                $blocks.Add($inner.Substring($s, $i - $s + 1))
                $s = -1
            }
        }
    }

    $kept = [System.Collections.Generic.List[string]]::new()
    foreach ($b in $blocks) {
        if ($b -match '"directory"\s*:\s*"([^"]+)"') {
            if ($keep -contains $Matches[1]) {
                $kept.Add($b)
            }
        }
    }

    $final = $header + "`n" + ($kept -join ",`n") + "`n" + $footer
    [System.IO.File]::WriteAllText((Resolve-Path $sampleListPath).Path, $final, [System.Text.UTF8Encoding]::new($true))

    Write-Host "    Kept $($kept.Count) component block(s)."

    # -----------------------------------------------------------------------
    # Step 4: Remove the actual files (.cshtml + .cshtml.cs)
    # -----------------------------------------------------------------------
    $removedCount = 0
    foreach ($f in $filesToRemove) {
        if (Test-Path $f) {
            Remove-Item $f -Force
            Write-Host "    Removed: $f"
            $removedCount++
        }
    }
    if ($removedCount -gt 0) {
        Write-Host "    Removed $removedCount ignored sample file(s)."
    } else {
        Write-Host "    No additional ignored sample files found to remove."
    }
} else {
    Write-Warning "    samplelist.js not found at '$sampleListPath' - skipping."
}
# =============================================================================
# PART 1b : search-index.js - deep-clean docs, docInfo AND inverted index
# =============================================================================
# The search-index.js is a lunr search index wrapped in a JS assignment:
#   window.searchIndex = { "version":..., "documentStore":{...}, "index":{...}, ... };
#
# We surgically remove every trace of non-kept UIDs from three places:
#   1. documentStore.docs     - display records keyed by UID
#   2. documentStore.docInfo  - per-UID field-length metadata for scoring
#   3. index.<field>.root     - lunr inverted-index token trie; each leaf has
#                               a "docs" map keyed by UID and a "df" counter
#
# IMPORTANT - why we cannot use ConvertFrom-Json directly on this file:
#   The file contains JSON objects where the same key appears twice with
#   different capitalisation (e.g. "parentid" and "parentId" in the same
#   object, "parentID" in another).  PowerShell 5.1's ConvertFrom-Json is
#   case-insensitive and throws "DuplicateKeysInJsonString" on such input.
#   PS 7.3+ added -AsHashtable which is case-sensitive, but we cannot rely
#   on the user having PS 7.3+.
#
# FIX - two-step approach that works on PS 5.1 and PS 7+:
#   Step A: Pre-sanitize the raw JSON text by renaming the two non-canonical
#           duplicate keys to unique placeholder names so every key in the
#           document is unique from the parser's point of view.
#           Specifically: "parentid": -> "_parentid_x": (1 occurrence)
#                         "parentID": -> "_parentID_x": (1 occurrence)
#           Both affected docs belong to other categories, so they
#           are removed during filtering; the placeholder keys never appear
#           in the output.
#   Step B: Parse with ConvertFrom-Json (now safe), filter, re-serialize.
#           PSCustomObject graphs are navigated via PSObject.Properties.
# =============================================================================

$searchIndexPath = "wwwroot\scripts\search-index.js"
if (Test-Path $searchIndexPath) {
    Write-Host "[2/15] Filtering search-index.js for $Category category ..."

    $keepDirs = $sampleListDirs[$Category]
    $keepDirSet = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::Ordinal)
    foreach ($d in $keepDirs) { $null = $keepDirSet.Add($d) }

    # -----------------------------------------------------------------------
    # Load file - strip UTF-8 BOM then the JS wrapper to get pure JSON
    # -----------------------------------------------------------------------
    $absPath  = (Resolve-Path $searchIndexPath).Path
    $rawBytes = [System.IO.File]::ReadAllBytes($absPath)
    $bomStart = 0
    if ($rawBytes.Length -ge 3 -and $rawBytes[0] -eq 0xEF -and
        $rawBytes[1] -eq 0xBB -and $rawBytes[2] -eq 0xBF) { $bomStart = 3 }
    $rawText = [System.Text.Encoding]::UTF8.GetString(
        $rawBytes, $bomStart, $rawBytes.Length - $bomStart)

    # Preserve the "window.searchIndex = " prefix so we can restore it later
    $jsPrefix = ""
    if ($rawText -match "^(\s*window\.searchIndex\s*=\s*)") {
        $jsPrefix = $Matches[1]
        $rawText  = $rawText.Substring($jsPrefix.Length)
    }
    $rawText = $rawText.TrimEnd()
    if ($rawText.EndsWith(";")) { $rawText = $rawText.Substring(0, $rawText.Length - 1) }

    # -----------------------------------------------------------------------
    # Step A: Pre-sanitize duplicate keys so ConvertFrom-Json won't crash.
    #
    # The file has two JSON objects that each contain a key spelled differently
    # from the canonical "parentId":
    #   "parentid"  (all-lowercase 'i' and 'd') - appears exactly once
    #   "parentID"  (uppercase 'D')             - appears exactly once
    # PS 5.1 ConvertFrom-Json is case-insensitive and chokes on these when
    # they share an object with "parentId".  We rename them to placeholder
    # keys that are guaranteed unique.  The containing docs are Chart/Gantt
    # entries that get removed by filtering, so the placeholders never survive
    # into the output.
    # -----------------------------------------------------------------------
    $rawText = $rawText.Replace('"parentid":', '"_parentid_x":')
    $rawText = $rawText.Replace('"parentID":', '"_parentID_x":')

    # -----------------------------------------------------------------------
    # Step B: Parse into a PSCustomObject graph
    # -----------------------------------------------------------------------
    $data     = $rawText | ConvertFrom-Json
    $docStore = $data.documentStore
    $docsObj  = $docStore.docs      # PSCustomObject: NoteProperty per UID
    $diObj    = $docStore.docInfo   # PSCustomObject or $null
    $idxObj   = $data.index         # PSCustomObject: NoteProperty per field

    $originalCount = ($docsObj.PSObject.Properties | Measure-Object).Count

    # -----------------------------------------------------------------------
    # Build the set of UIDs to KEEP
    # -----------------------------------------------------------------------
    $keepUids = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::Ordinal)
    foreach ($p in $docsObj.PSObject.Properties) {
        $dirProp = $p.Value.PSObject.Properties["dir"]
        if ($null -ne $dirProp -and $keepDirSet.Contains($dirProp.Value)) {
            $null = $keepUids.Add($p.Name)
        }
    }

    # -----------------------------------------------------------------------
    # 1. Rebuild documentStore.docs keeping only wanted UIDs
    # -----------------------------------------------------------------------
    $newDocs = New-Object PSObject
    foreach ($p in $docsObj.PSObject.Properties) {
        if ($keepUids.Contains($p.Name)) {
            $newDocs.PSObject.Properties.Add([System.Management.Automation.PSNoteProperty]::new($p.Name, $p.Value))
        }
    }
    $docStore.docs   = $newDocs
    $docStore.length = $keepUids.Count

    # -----------------------------------------------------------------------
    # 2. Rebuild documentStore.docInfo keeping only wanted UIDs
    # -----------------------------------------------------------------------
    if ($null -ne $diObj) {
        $newDI = New-Object PSObject
        foreach ($p in $diObj.PSObject.Properties) {
            if ($keepUids.Contains($p.Name)) {
                $newDI.PSObject.Properties.Add([System.Management.Automation.PSNoteProperty]::new($p.Name, $p.Value))
            }
        }
        $docStore.docInfo = $newDI
    }

    # -----------------------------------------------------------------------
    # 3. Prune the lunr trie for every index field
    #
    # Each trie node (PSCustomObject) may have:
    #   "docs" -> PSCustomObject  (NoteProperty per UID, value = {tf:X})
    #   "df"   -> int             (document-frequency counter)
    #   <key>  -> child trie node (any other NoteProperty)
    #
    # We recurse depth-first:
    #   a) Rebuild "docs" keeping only wanted UIDs; set df = count of kept docs
    #   b) Recurse into children; drop children that become completely empty
    # Returns $true when the node is empty (no docs, no children) so the
    # caller can remove it from its parent.
    # -----------------------------------------------------------------------
    function Prune-TrieNode {
        param([object]$Node, [System.Collections.Generic.HashSet[string]]$Keep)

        if ($null -eq $Node) { return $true }

        # Rebuild docs map for this node
        $docsProp = $Node.PSObject.Properties["docs"]
        if ($null -ne $docsProp -and $null -ne $docsProp.Value) {
            $newNodeDocs = New-Object PSObject
            $keptCount   = 0
            foreach ($dp in $docsProp.Value.PSObject.Properties) {
                if ($Keep.Contains($dp.Name)) {
                    $newNodeDocs.PSObject.Properties.Add([System.Management.Automation.PSNoteProperty]::new($dp.Name, $dp.Value))
                    $keptCount++
                }
            }
            $Node.docs = $newNodeDocs
            # Update df to match the actual number of kept docs
            $dfProp = $Node.PSObject.Properties["df"]
            if ($null -ne $dfProp) { $Node.df = $keptCount }
        }

        # Collect child keys (everything except "docs" and "df")
        $childKeys = $Node.PSObject.Properties |
            Where-Object { $_.Name -ne "docs" -and $_.Name -ne "df" } |
            ForEach-Object { $_.Name }

        # Recurse; collect keys of children that became empty
        $deadKeys = @()
        foreach ($ck in $childKeys) {
            $child = $Node.PSObject.Properties[$ck].Value
            if ($null -ne $child -and $child -is [PSCustomObject]) {
                if (Prune-TrieNode -Node $child -Keep $Keep) {
                    $deadKeys += $ck
                }
            }
        }
        # Remove empty children
        foreach ($ck in $deadKeys) {
            $Node.PSObject.Properties.Remove($ck)
        }

        # This node is empty when it has no kept docs and no remaining children
        $docCount    = ($Node.PSObject.Properties["docs"].Value.PSObject.Properties |
                        Measure-Object).Count
        $childCount  = ($Node.PSObject.Properties |
                        Where-Object { $_.Name -ne "docs" -and $_.Name -ne "df" } |
                        Measure-Object).Count
        return ($docCount -eq 0 -and $childCount -eq 0)
    }

    if ($null -ne $idxObj) {
        foreach ($fp in $idxObj.PSObject.Properties) {
            $rootProp = $fp.Value.PSObject.Properties["root"]
            if ($null -ne $rootProp -and $null -ne $rootProp.Value) {
                Prune-TrieNode -Node $rootProp.Value -Keep $keepUids | Out-Null
            }
        }
    }

    # -----------------------------------------------------------------------
    # Serialize back to JSON and write with UTF-8 BOM
    # -Depth 100 prevents truncation of deep trie nodes.
    # -Compress removes whitespace to keep the file compact.
    # -----------------------------------------------------------------------
    $outJson = $data | ConvertTo-Json -Depth 100 -Compress
    $outText = $jsPrefix + $outJson
    [System.IO.File]::WriteAllText($absPath, $outText, [System.Text.UTF8Encoding]::new($true))

    Write-Host "    Filtered search index: $originalCount -> $($keepUids.Count) documents"
    Write-Host "    Included dirs: $($keepDirs -join ', ')"
} else {
    Write-Warning "    search-index.js not found at '$searchIndexPath' - skipping."
}

# =============================================================================
# PART 2 : Pages\ folder
# =============================================================================

if (Test-Path "Pages") {
    Write-Host "[3/15] Pruning Pages\ folders and files ..."
    $keepFolders = $pagesFolders[$Category]
    $keepFiles   = $categorySpecificPagesFiles[$Category]
    
    # Build the set of ALL category-specific files across every category
    $allCategorySpecificFiles = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catFiles in $categorySpecificPagesFiles.Values) {
        foreach ($f in $catFiles) { $null = $allCategorySpecificFiles.Add($f) }
    }
    
    $removedFolders = 0
    $removedFiles   = 0
    
    # Remove unwanted subdirectories
    Get-ChildItem "Pages" -Directory | ForEach-Object {
        if ($keepFolders -notcontains $_.Name) {
            Remove-Item $_.FullName -Recurse -Force
            $removedFolders++
        }
    }
    
    # Remove category-specific root-level files that don't belong to this category
    Get-ChildItem "Pages" -File | ForEach-Object {
        # If this file is NOT category-specific -> always keep
        if (-not $allCategorySpecificFiles.Contains($_.Name)) { return }
        
        # If this category-specific file belongs to the current category -> keep
        $belongsToCategory = $false
        foreach ($f in $keepFiles) {
            if ($_.Name -ieq $f) { $belongsToCategory = $true; break }
        }
        if ($belongsToCategory) { return }
        
        # File is category-specific but belongs to a different category -> remove
        Remove-Item $_.FullName -Force
        $removedFiles++
    }
    
    # Remove category-specific files within folders
    $removeFiles = $pagesToRemove[$Category]
    foreach ($filePattern in $removeFiles) {
        $filePath = Join-Path "Pages" $filePattern
        if (Test-Path $filePath) {
            Remove-Item $filePath -Force
            $removedFiles++
        }
    }
    
    Write-Host "    Removed $removedFolders folder(s) and $removedFiles file(s)."
} else {
    Write-Warning "    Pages\ folder not found - skipping."
}

# =============================================================================
# PART 3 : Views\ folder
# =============================================================================

if (Test-Path "Views") {
    Write-Host "[4/15] Pruning Views\ folders ..."
    $keepViews = $viewsFolders[$Category]
    $removed = 0
    Get-ChildItem "Views" -Directory | ForEach-Object {
        # Always keep Shared and Home - they are layout infrastructure
        if ($_.Name -eq "Shared" -or $_.Name -eq "Home") { return }
        if ($keepViews -notcontains $_.Name) {
            Remove-Item $_.FullName -Recurse -Force
            $removed++
        }
    }
    Write-Host "    Removed $removed folder(s)."
} else {
    Write-Warning "    Views\ folder not found - skipping."
}

# =============================================================================
# PART 4 : _ViewImports.cshtml (Pages and Views)
# =============================================================================

Write-Host "[5/15] Updating _ViewImports.cshtml files ..."

$viewImportPaths = @("Pages\_ViewImports.cshtml", "Views\_ViewImports.cshtml")
$keepTagHelpers  = $tagHelpers[$Category]

foreach ($vip in $viewImportPaths) {
    if (-not (Test-Path $vip)) {
        Write-Host "    Skipping (not found): $vip"
        continue
    }

    $lines   = Get-Content $vip -Encoding UTF8
    $newLines = [System.Collections.Generic.List[string]]::new()

    foreach ($line in $lines) {
        $trimmed = $line.Trim()

        # Always keep non-addTagHelper lines (@using, @namespace, blank lines, etc.)
        if ($trimmed -notmatch "^@addTagHelper") {
            $newLines.Add($line)
            continue
        }

        # Always keep the Microsoft tag helper
        if ($trimmed -match "Microsoft\.AspNetCore\.Mvc\.TagHelpers") {
            $newLines.Add($line)
            continue
        }

        # For Syncfusion tag helpers: keep only those in the allowed list
        $matched = $false
        foreach ($th in $keepTagHelpers) {
            # Match the assembly name at the end of the @addTagHelper line
            if ($trimmed -match ([regex]::Escape($th) + "\s*$")) {
                $matched = $true
                break
            }
        }
        if ($matched) {
            $newLines.Add($line)
        }
    }

    [System.IO.File]::WriteAllLines((Resolve-Path $vip).Path, $newLines, [System.Text.UTF8Encoding]::new($true))
    Write-Host "    Updated: $vip (kept $($newLines.Count) lines)"
}

# =============================================================================
# PART 5 : Controllers\ - remove files not needed for this category
# =============================================================================

if (Test-Path "Controllers") {
    Write-Host "[6/15] Pruning Controllers\ ..."

    # Always-keep patterns applied against the filename for root-level files
    $alwaysKeepPatterns = @("*HomeController*","*BaseController*","*ErrorController*",
                            "*Default*","*Shared*")

    $keepSubfolders      = $controllerSubfolders[$Category]
    $keepRootPatterns    = $controllerRootFilePatterns[$Category]
    $controllersRoot     = (Resolve-Path "Controllers").Path
    $removedFiles   = 0
    $removedFolders = 0

    # Collect all possible subfolders from controllerSubfolders across all categories
    $allCategorySubfolders = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catSubfolders in $controllerSubfolders.Values) {
        foreach ($sf in $catSubfolders) { $null = $allCategorySubfolders.Add($sf) }
    }

    # Step 1: Remove subfolders that don't belong to the current category
    # (but only if they are known category-specific subfolders)
    Get-ChildItem "Controllers" -Directory | ForEach-Object {
        $folderName = $_.Name
        
        # If this folder is a known category subfolder and NOT in the keep list -> remove it
        if ($allCategorySubfolders.Contains($folderName)) {
            if ($keepSubfolders -notcontains $folderName) {
                Remove-Item $_.FullName -Recurse -Force
                $removedFolders++
                return  # Skip further processing for this folder
            }
        }
    }

    # Step 2: Remove unwanted files from kept subfolders or root level
    Get-ChildItem "Controllers" -Filter "*.cs" -Recurse | ForEach-Object {
        $file = $_

        # Determine whether this file is directly in Controllers\ or in a subfolder
        $relativePath  = $file.FullName.Substring($controllersRoot.Length).TrimStart([char]92)
        # First path segment after Controllers\ (could be the filename itself if no subfolder)
        $firstSegment  = ($relativePath -split "\\")[0]
        $inSubfolder   = $firstSegment -ne $file.Name   # true when inside a named subfolder

        # Always-keep check (applied to filename only)
        $alwaysKeep = $false
        foreach ($p in $alwaysKeepPatterns) {
            if ($file.Name -like $p) { $alwaysKeep = $true; break }
        }
        if ($alwaysKeep) { return }

        if ($inSubfolder) {
            # Keep the file if its parent subfolder name is in the allowed list
            if ($keepSubfolders -contains $firstSegment) { return }
        } else {
            # Root-level file: keep if it matches any allowed root pattern
            foreach ($p in $keepRootPatterns) {
                if ($file.Name -like $p) { return }
            }
        }

        # Not matched - remove it
        Remove-Item $file.FullName -Force
        $removedFiles++
    }

    # Step 3: Remove any remaining empty subdirectories
    Get-ChildItem "Controllers" -Directory -Recurse -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending |
        Where-Object { (@(Get-ChildItem $_.FullName -Recurse -File -ErrorAction SilentlyContinue)).Count -eq 0 } |
        Remove-Item -Force -ErrorAction SilentlyContinue

    Write-Host "    Removed $removedFolders subfolder(s) and $removedFiles file(s)."
} else {
    Write-Warning "    Controllers\ folder not found - skipping."
}

# =============================================================================
# PART 5b : Services\ - remove files not needed for this category
# =============================================================================

if (Test-Path "Services") {
    Write-Host "[7/15] Pruning Services\ ..."
    $keepSvcFiles = $serviceFiles[$Category]
    $removed = 0

    Get-ChildItem "Services" -Filter "*.cs" -Recurse | ForEach-Object {
        $file = $_
        $keep = $false
        foreach ($f in $keepSvcFiles) {
            if ($file.Name -eq $f) { $keep = $true; break }
        }
        if (-not $keep) {
            Remove-Item $file.FullName -Force
            $removed++
        }
    }

    Write-Host "    Removed $removed service file(s)."
} else {
    Write-Host "    Services\ folder not found - skipping."
}

# =============================================================================
# PART 5c : Models\ - remove files not needed for this category
# =============================================================================
# Rules:
#   1. Files belonging to the selected category  -> KEEP
#   2. Files NOT listed in ANY category          -> KEEP  (uncategorised, never touched)
#   3. Files listed only in OTHER categories     -> REMOVE

if (Test-Path "Models") {
    Write-Host "[8/15] Pruning Models\ ..."

    # Build the set of files to keep for this category
    $keepModelFiles = $modelFiles[$Category]

    # Build the universe of ALL categorised files across every category
    $allCategorisedFiles = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catFiles in $modelFiles.Values) {
        foreach ($f in $catFiles) { $null = $allCategorisedFiles.Add($f) }
    }

    $removed = 0
    Get-ChildItem "Models" -Filter "*.cs" -File | ForEach-Object {
        $file = $_

        # If this file is NOT categorised at all -> always keep
        if (-not $allCategorisedFiles.Contains($file.Name)) { return }

        # If this file belongs to the current category -> keep
        $belongsToCategory = $false
        foreach ($f in $keepModelFiles) {
            if ($file.Name -ieq $f) { $belongsToCategory = $true; break }
        }
        if ($belongsToCategory) { return }

        # File is categorised but belongs to a different category -> remove
        Remove-Item $file.FullName -Force
        $removed++
    }

    Write-Host "    Removed $removed model file(s)."
} else {
    Write-Warning "    Models\ folder not found - skipping."
}

# =============================================================================
# PART 6 : .csproj files - remove unwanted Syncfusion NuGet packages
# =============================================================================
# Uses line-by-line text replacement instead of XML parsing so that malformed
# XML (e.g. duplicate </ItemGroup> tags in NET8/NET9 csproj files) does not
# cause a hard failure. Only <PackageReference Include="Syncfusion.AspNetCore.*"
# lines are evaluated; all other content is preserved exactly as-is.
# =============================================================================

Write-Host "[9/15] Updating .csproj NuGet package references ..."

$keepPkgs    = $nugetPackages[$Category]
$csprojFiles = @(Get-ChildItem "." -Filter "*.csproj" -File)

if ($csprojFiles.Count -eq 0) {
    Write-Warning "    No .csproj files found - skipping."
} else {
    foreach ($proj in $csprojFiles) {
        $lines        = [System.IO.File]::ReadAllLines($proj.FullName, [System.Text.Encoding]::UTF8)
        $newLines     = [System.Collections.Generic.List[string]]::new()
        $removedCount = 0

        $removeAiPkgs      = $aiCategories        -notcontains $Category
        $removeGridPkgs    = $gridOnlyCategories    -notcontains $Category
        $removeDiagramPkgs = $diagramOnlyCategories -notcontains $Category

        foreach ($line in $lines) {
            # Match any PackageReference line for a Syncfusion.AspNetCore.* package.
            # Handles self-closing tags and any attribute order.
            if ($line -match '<PackageReference\s[^>]*Include="(Syncfusion\.AspNetCore\.[^"]+)"') {
                $pkgName = $Matches[1]
                $keep = $false
                foreach ($kp in $keepPkgs) {
                    if ($pkgName -eq $kp) { $keep = $true; break }
                }
                if (-not $keep) {
                    $removedCount++
                    continue   # drop this line
                }
            }

            # Remove AI-only packages when the category does not need them.
            if ($removeAiPkgs -and ($line -match '<PackageReference\s[^>]*Include="([^"]+)"')) {
                $pkgName = $Matches[1]
                if ($aiOnlyPackages -contains $pkgName) {
                    $removedCount++
                    continue   # drop this line
                }
            }

            # Remove Grid-only packages when the category is not Grid.
            if ($removeGridPkgs -and ($line -match '<PackageReference\s[^>]*Include="([^"]+)"')) {
                $pkgName = $Matches[1]
                if ($gridOnlyPackages -contains $pkgName) {
                    $removedCount++
                    continue   # drop this line
                }
            }

            # Remove Diagram-only packages when the category is not Diagram.
            if ($removeDiagramPkgs -and ($line -match '<PackageReference\s[^>]*Include="([^"]+)"')) {
                $pkgName = $Matches[1]
                if ($diagramOnlyPackages -contains $pkgName) {
                    $removedCount++
                    continue   # drop this line
                }
            }

            # Remove packages that must be removed from ALL categories.
            if ($line -match '<PackageReference\s[^>]*Include="([^"]+)"') {
                $pkgName = $Matches[1]
                if ($gridRemovePackages -contains $pkgName) {
                    $removedCount++
                    continue   # drop this line
                }
            }

            $newLines.Add($line)
        }

        # Write back with UTF-8 BOM
        [System.IO.File]::WriteAllLines(
            $proj.FullName,
            $newLines,
            [System.Text.UTF8Encoding]::new($true)
        )

        Write-Host "    $($proj.Name) : removed $removedCount package reference(s)."
    }
}

# =============================================================================
# PART 7 : Program.cs - remove #region blocks not needed for this category
# =============================================================================

Write-Host "[10/15] Updating Program.cs regions ..."

$programCsPath = "Program.cs"
if (-not (Test-Path $programCsPath)) {
    Write-Warning "    Program.cs not found - skipping."
} else {
    $content = [System.IO.File]::ReadAllText((Resolve-Path $programCsPath).Path, [System.Text.Encoding]::UTF8)
    $regionsRemoved = 0

    foreach ($regionName in $regionsToRemove[$Category]) {
        $before = $content
        $content = Remove-RegionBlock -Content $content -RegionName $regionName
        if ($content -ne $before) {
            Write-Host "    Removed region: $regionName"
            $regionsRemoved++
        } else {
            Write-Host "    Region not found (already removed or not present): $regionName"
        }
    }

    [System.IO.File]::WriteAllText((Resolve-Path $programCsPath).Path, $content, [System.Text.UTF8Encoding]::new($true))
    Write-Host "    $regionsRemoved region block(s) removed from Program.cs."
}

# =============================================================================
# PART 8 : Pages\Index.cshtml.cs - write category-specific landing page redirect
# =============================================================================

Write-Host "[11/15] Writing Pages\Index.cshtml.cs ..."

$indexCsPath = "Pages\Index.cshtml.cs"
$redirectUrl = $redirectUrls[$Category]

$indexContent = @"
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace EJ2CoreSampleBrowser.Pages
{
    public class IndexModel : PageModel
    {
        public RedirectToPageResult OnGet()
        {
            return new RedirectToPageResult("$redirectUrl");
        }
    }
}
"@

[System.IO.File]::WriteAllText(
    (Join-Path (Get-Location).Path $indexCsPath),
    $indexContent,
    [System.Text.UTF8Encoding]::new($true)
)
Write-Host "    Written: $indexCsPath  (redirect -> $redirectUrl)"

# =============================================================================
# PART 9 : Properties\launchSettings.json - update port numbers
# =============================================================================
# Replaces the applicationUrl port in both the IIS Express iisSettings block
# and the EJ2CoreSampleBrowser Kestrel profile.  The file is read and written as raw text
# (no JSON parser) to guarantee that formatting, comments, and key order are
# preserved exactly.
# =============================================================================

$launchSettingsPath = "Properties\launchSettings.json"

if (-not $launchSettingsPorts.ContainsKey($Category)) {
    # Category does not have a port mapping — skip silently.
} elseif (-not (Test-Path $launchSettingsPath)) {
    Write-Warning "    Properties\launchSettings.json not found - skipping port update."
} else {
    $targetPort = $launchSettingsPorts[$Category]
    $portStr    = $targetPort.ToString()

    $content = [System.IO.File]::ReadAllText(
        (Resolve-Path $launchSettingsPath).Path,
        [System.Text.Encoding]::UTF8
    )

    # Replace every applicationUrl port value (http://localhost:NNNNN/ pattern).
    # This deliberately updates ALL applicationUrl entries in the file — both the
    # iisExpress block and the EJ2CoreSampleBrowser profile — in one pass.
    $updated = [regex]::Replace(
        $content,
        '("applicationUrl"\s*:\s*"http://localhost:)(\d+)(/?")',
        { param($m) $m.Groups[1].Value + $portStr + $m.Groups[3].Value }
    )

    if ($updated -eq $content) {
        Write-Warning "    No applicationUrl port entries found in launchSettings.json - file unchanged."
    } else {
        [System.IO.File]::WriteAllText(
            (Resolve-Path $launchSettingsPath).Path,
            $updated,
            [System.Text.UTF8Encoding]::new($true)
        )
    }
}

# =============================================================================
# PART 10 : wwwroot\styles - remove direct *.css files except index.css and
#           highlight.css  [ALL categories]
# =============================================================================
# Only files sitting directly in wwwroot\styles\ are evaluated here.
# Subfolders are left untouched by this step (they are handled in PART 13).
# =============================================================================

$stylesDir = "wwwroot\styles"
Write-Host "[12/15] Pruning $stylesDir direct style files ..."

if (-not (Test-Path $stylesDir)) {
    Write-Warning "    $stylesDir not found - skipping."
} else {
    $cssFilesKept    = @("index.css", "highlight.css")
    $removedFiles    = 0

    Get-ChildItem $stylesDir -File | ForEach-Object {

        $isCss  = $_.Extension -eq ".css"
        $isScss = $_.Extension -eq ".scss"

        # Remove SCSS always
        if ($isScss) {
            Remove-Item $_.FullName -Force
            Write-Host "    Removed SCSS: $($_.Name)"
            $removedFiles++
        }
        # Remove unwanted CSS
        elseif ($isCss -and ($cssFilesKept -notcontains $_.Name)) {
            Remove-Item $_.FullName -Force
            Write-Host "    Removed CSS: $($_.Name)"
            $removedFiles++
        }
    }

    Write-Host "    Removed $removedFiles file(s) from $stylesDir (kept CSS: $($cssFilesKept -join ', '))."
}

# =============================================================================
# PART 11 : wwwroot\images - keep Diagram folder, remove others [Diagram only]
# =============================================================================

if ($Category -eq "Diagram") {
    $imagesDir = "wwwroot\images"
    Write-Host "[13/15] Pruning $imagesDir (keeping Diagram folder)..."

    if (-not (Test-Path $imagesDir)) {
        Write-Warning "    $imagesDir not found - skipping."
    } else {
        $removedItems = 0

        # Remove everything EXCEPT the Diagram folder
        Get-ChildItem $imagesDir | Where-Object {
            $_.Name -ne "Diagram"
        } | ForEach-Object {
            Remove-Item $_.FullName -Recurse -Force
            Write-Host "    Removed: $($_.Name)"
            $removedItems++
        }

        Write-Host "    Removed $removedItems item(s) from $imagesDir (kept: Diagram)."
    }
} else {
    Write-Host "[13/15] Skipping wwwroot\images cleanup (not Diagram category)."
}
# =============================================================================
# PART 12 : wwwroot\css - remove sub-folders only  [Diagram only]
# =============================================================================
# Direct *.css files in wwwroot\css\ are always kept.
# Sub-folders inside wwwroot\css\ are removed for the Diagram category because
# they belong to other components.  All other categories leave this folder
# untouched.
# =============================================================================

if ($Category -eq "Diagram") {
    $cssDir = "wwwroot\css"
    Write-Host "[14/15] Pruning sub-folders in $cssDir ..."

    if (-not (Test-Path $cssDir)) {
        Write-Warning "    $cssDir not found - skipping."
    } else {
        $removedFolders = 0

        Get-ChildItem $cssDir -Directory | ForEach-Object {
            Remove-Item $_.FullName -Recurse -Force
            Write-Host "    Removed folder: $($_.Name)"
            $removedFolders++
        }

        Write-Host "    Removed $removedFolders sub-folder(s) from $cssDir (direct *.css files preserved)."
    }
} else {
    Write-Host "[14/15] Skipping wwwroot\css sub-folder cleanup (not Diagram category)."
}

# =============================================================================
# PART 13 : wwwroot\styles - remove sub-folders  [ALL categories]
# =============================================================================
# Direct files were already handled in PART 10.
# This step removes every sub-folder inside wwwroot\styles\ regardless of
# category, so that only the two kept CSS files remain at the root of the
# styles directory.
# =============================================================================

$stylesDir = "wwwroot\styles"

if ($Category -eq "Diagram") {
    Write-Host "[15/15] Pruning $stylesDir with nested preservation rules..."

    if (-not (Test-Path $stylesDir)) {
        Write-Warning "    $stylesDir not found - skipping."
    } else {

        $removedFolders = 0

        # -------------------------------
        # STEP 1: Handle root folders
        # Keep only "images"
        # -------------------------------
        Get-ChildItem $stylesDir -Directory | Where-Object {
            $_.Name -ne "images"
        } | ForEach-Object {
            Remove-Item $_.FullName -Recurse -Force
            Write-Host "    Removed folder: $($_.Name)"
            $removedFolders++
        }

        # -------------------------------
        # STEP 2: Handle images folder
        # Keep:
        #   - direct files
        #   - sb-icons folder
        # Remove everything else
        # -------------------------------
        $imagesDir = Join-Path $stylesDir "images"

        if (Test-Path $imagesDir) {

            Get-ChildItem $imagesDir | Where-Object {
                # Remove if:
                # - it's a folder AND not sb-icons
                ($_ -is [System.IO.DirectoryInfo] -and $_.Name -ne "sb-icons")
            } | ForEach-Object {
                Remove-Item $_.FullName -Recurse -Force
                Write-Host "    Removed inside images: $($_.Name)"
                $removedFolders++
            }
        }

        Write-Host "    Pruning complete in $stylesDir (images + sb-icons preserved)."
    }

} else {
    Write-Host "[15/15] Skipping wwwroot\styles cleanup (not Diagram category)."
}
# =============================================================================
# DONE
# =============================================================================

Write-Host ""
Write-Host "======================================================"
Write-Host "  [OK] Filter complete for category: $Category"
Write-Host "======================================================"
Write-Host ""
exit 0