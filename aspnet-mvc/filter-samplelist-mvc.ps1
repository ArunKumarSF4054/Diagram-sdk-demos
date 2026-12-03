# =============================================================================
# filter-samplelist-mvc.ps1
# Filters the Syncfusion EJ2 ASP.NET MVC Sample Browser to only the
# components belonging to the selected category.
#
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File filter-samplelist-mvc.ps1 -Category Grid
#
# Supported categories:
#   Grid | Charts | Diagram | RichTextEditor | Scheduler | Gantt | FileManager
#
# Key MVC differences from ASP.NET Core version:
#   - No Pages\ folder; views live in Views\ (full MVC pattern, one subfolder per controller)
#   - No _ViewImports.cshtml tag-helper filtering (MVC uses Html helpers, not tag helpers)
#   - No Program.cs region stripping; entry point is Global.asax / Startup.cs
#   - samplelist.js and search-index.js are under Scripts\ (not wwwroot\scripts\)
#   - packages.config (classic NuGet) must be filtered alongside the .csproj
#   - .csproj contains <Compile> tags for Controllers\, Views\, and Models\ that must
#     be stripped for removed files so the project still builds cleanly
#   - No Services\ folder in the MVC repo
# =============================================================================

param([string]$Category = "Grid")

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# =============================================================================
# CATEGORY DEFINITIONS
# =============================================================================

# samplelist.js "directory" field values to KEEP
$sampleListDirs = @{
    "Grid"           = @("Grid","PivotTable","TreeGrid")
    "Charts"         = @("Chart","ThreeDimensionalChart","CircularChart3D","StockChart",
                         "ArcGauge","CircularGauge","HeatMapChart","LinearGauge",
                         "Maps","RangeNavigator","SmithChart","SparkLine",
                         "Barcode","TreeMap","BulletChart","Sankey","DashboardLayout")
    "Diagram"        = @("Diagram")
    "RichTextEditor" = @("RichTextEditor","MarkdownEditor","BlockEditor")
    "Scheduler"      = @("Schedule","Calendar","DatePicker","DateRangePicker",
                         "DateTimePicker","TimePicker")
    "Gantt"          = @("GanttChart","Kanban")
    "FileManager"    = @("FileManager")
}

# Controllers\ first-level subfolder names to KEEP per category.
# Inferred from the csproj <Compile> entries.
# "HomeController.cs" and any root-level files matching $controllerRootKeepPatterns are
# always preserved regardless of category.
$controllerSubfolders = @{
    "Grid"           = @("Grid","PivotTable","TreeGrid")
    "Charts"         = @("Chart","ThreeDimensionalChart","CircularChart3D","ArcGauge",
                         "CircularGauge","HeatMapChart","LinearGauge","Maps",
                         "RangeNavigator","SmithChart","SparkLine","Barcode","TreeMap",
                         "BulletChart","Sankey","StockChart","DashboardLayout")
    "Diagram"        = @("Diagram")
    "RichTextEditor" = @("RichTextEditor","MarkdownEditor","BlockEditor")
    "Scheduler"      = @("Schedule","Calendar","DatePicker","DateRangePicker",
                         "DateTimePicker","TimePicker")
    "Gantt"          = @("GanttChart","Kanban")
    "FileManager"    = @("FileManager")
    "UIComponents"   = @("Button","CheckBox","RadioButton","Switch","ProgressButton",
                         "Chips","ChipsList","Accordion","AppBar","Breadcrumb",
                         "ContextMenu","Menu","Sidebar","Tab","Toolbar","TreeView",
                         "AutoComplete","ComboBox","DropDownList","DropDownTree",
                         "ListBox","Mention","Message","MultiColumnComboBox","MultiSelect",
                         "Avatar","Badge","Card","Carousel","DashboardLayout","Dialog",
                         "ListView","PredefinedDialogs","ProgressBar","Skeleton","Splitter",
                         "Timeline","Toast","Tooltip","TextBoxes","MaskedTextBox",
                         "NumericTextBox","RangeSlider","Rating","Signature","TextArea",
                         "ColorPicker","Uploader","OtpInput","QueryBuilder","InPlaceEditor",
                         "Ribbon","FAB","SpeedDial","Stepper","AIAssistView","ChatUI",
                         "SpeechToText","InlineAIAssist","MapService","ImageEditor", "FormRenderer",
                         "FormBuilder",
                         # Grid category subfolders
                         "Grid","PivotTable","TreeGrid",
                         # Charts category subfolders
                         "Chart","ThreeDimensionalChart","CircularChart3D","ArcGauge",
                         "CircularGauge","HeatMapChart","LinearGauge","Maps",
                         "RangeNavigator","SmithChart","SparkLine","Barcode","TreeMap",
                         "BulletChart","Sankey","StockChart",
                         # FileManager category subfolder
                         "FileManager")
}

# Always-keep patterns for controller filenames (applied to the filename only, at any depth)
$controllerAlwaysKeepPatterns = @("*HomeController*","*ErrorController*","*BaseController*")

# Category-specific root-level controller files to KEEP per category.
# These are .cs files at Controllers\ root that are needed only for certain categories.
$controllerRootFiles = @{
    "Grid"           = @()
    "Charts"         = @()
    "Diagram"        = @()
    "RichTextEditor" = @()
    "Scheduler"      = @("ScheduleHub.cs")
    "Gantt"          = @()
    "FileManager"    = @()
}

# Views\ first-level subfolder names to KEEP per category.
# "Home" and "Shared" are always kept (layout infrastructure).
# Views subfolders mirror the controller subfolders exactly in classic MVC.
$viewsSubfolders = @{
    "Grid"           = @("Grid","PivotTable","TreeGrid")
    "Charts"         = @("Chart","ThreeDimensionalChart","CircularChart3D","ArcGauge",
                         "CircularGauge","HeatMapChart","LinearGauge","Maps",
                         "RangeNavigator","SmithChart","SparkLine","Barcode","TreeMap",
                         "BulletChart","Sankey","StockChart","DashboardLayout")
    "Diagram"        = @("Diagram")
    "RichTextEditor" = @("RichTextEditor","MarkdownEditor","BlockEditor")
    "Scheduler"      = @("Schedule","Calendar","DatePicker","DateRangePicker",
                         "DateTimePicker","TimePicker")
    "Gantt"          = @("GanttChart","Kanban")
    "FileManager"    = @("FileManager")

}

# Models\ files to KEEP per category (exact filenames, case-insensitive).
# Files NOT listed in ANY category are never removed (uncategorised = safe).
# Shared files (used by all categories) are listed at the end.
$modelFiles = @{
    "Grid"           = @(
                         "Product.cs","InventorDetails.cs","OrdersDetails.cs","SalesData.cs",
                         "Merge.cs","EmployeeDetails.cs","OrdersTrackData.cs","Customer.cs",
                         "Employee.cs","OverallData.cs","ExportEmployeeDetails.cs",
                         "Category.cs","EmployeeView.cs","TaskDetail.cs",
                         "DialogTemplateModel.cs","FifaStatisticsData.cs","Country.cs",
                         "EnergyData.cs","SupportData.cs","TelecastData.cs","PizzaData.cs",
                         "Status.cs","LiveData.cs","PivotTableData.cs",
                         "Vegetables.cs","VegetableData.cs","VegetablesData.cs",
                         "Categories.cs","Data.cs","StackedHeader.cs","TreeGridItems.cs",
                         "EmployeeMgmt.cs","PivotViewData.cs","Products.cs",
                         # Shared files
                         "EditableEmployee.cs","EditableOrder.cs","ExportOrderDetails.cs",
                         "OrderRepository.cs","PresetColors.cs","RibbonData.cs",
                         "SmartSuggestion.cs","WorkDetails.cs","WorkersDetails.cs"
                       )
    "Charts"         = @(
                         "LinearGuageList.cs",
                         "Countries.cs","Country.cs","DiagramData.cs","Product.cs",
                         "State.cs","Vegetables.cs","HeatMapData.cs","PivotViewData.cs",
                         "Products.cs","colorMapping.cs","KanbanDataModels.cs",
                         # Shared files
                         "EditableEmployee.cs","EditableOrder.cs","ExportOrderDetails.cs",
                         "PresetColors.cs","RibbonData.cs",
                         "SmartSuggestion.cs","WorkDetails.cs","WorkersDetails.cs"
                       )
    "Diagram"        = @(
                         "DiagramModel.cs",
                         "ConnectorDecoratorShape.cs","Customer.cs","Data.cs","DiagramData.cs",
                         "DropDownModel.cs","EventManagement.cs","Merge.cs","position.cs","State.cs",
                         # Shared files
                         "EditableEmployee.cs","EditableOrder.cs","ExportOrderDetails.cs",
                         "PresetColors.cs","RibbonData.cs",
                         "SmartSuggestion.cs","WorkDetails.cs","WorkersDetails.cs"
                       )
    "RichTextEditor" = @(
                         "RichTextEditorData.cs","BlockData.cs","Mention.cs",
                         "MentionIntegration.cs","Tag.cs",
                         "ChatMessagesData.cs","Customer.cs","Data.cs","FormatOption.cs",
                         "MailMerge.cs","Merge.cs",
                         # Shared files
                         "EditableEmployee.cs","EditableOrder.cs","ExportOrderDetails.cs",
                         "PresetColors.cs","RibbonData.cs",
                         "SmartSuggestion.cs","WorkDetails.cs","WorkersDetails.cs"
                       )
    "Scheduler"      = @(
                         "ScheduleData.cs","ScheduleEvents.cs","ScheduleEventsData.cs",
                         "EmployeeShiftManagementData.cs","EventManagementData.cs",
                         "Employees.cs","Product.cs","DatePickerFormData.cs",
                         "Categories.cs","Employee.cs","EmployeeData.cs",
                         "EmployeeShiftManagement.cs","EventManagement.cs",
                         "DateRangeFormats.cs","DateTimePickerFormData.cs",
                         # Shared files
                         "EditableEmployee.cs","EditableOrder.cs","ExportOrderDetails.cs",
                         "PresetColors.cs","RibbonData.cs",
                         "SmartSuggestion.cs","WorkDetails.cs","WorkersDetails.cs"
                       )
    "Gantt"          = @(
                         "GanttData.cs",
                         "Data.cs","DiagramData.cs","Product.cs","ScheduleData.cs","Status.cs",
                         "KanbanDataModels.cs",
                         # Shared files
                         "EditableEmployee.cs","EditableOrder.cs","ExportOrderDetails.cs",
                         "PresetColors.cs","RibbonData.cs",
                         "SmartSuggestion.cs","WorkDetails.cs","WorkersDetails.cs"
                       )
    "FileManager"    = @(
                         "Data.cs","Employees.cs",
                         # Shared files
                         "EditableEmployee.cs","EditableOrder.cs","ExportOrderDetails.cs",
                         "PresetColors.cs","RibbonData.cs",
                         "SmartSuggestion.cs","WorkDetails.cs","WorkersDetails.cs"
                       )
    "UIComponents"   = @(
						"QueryTemplateModel.cs","QueryBuilderData.cs","EmployeeData.cs","PromptResponseData.cs",
						"ProductDetails.cs","BookDetails.cs","GameList.cs","BooksData.cs","Diacritics.cs",
						"DisableStatusData.cs","SocialMedia.cs","Cities.cs","InlineEmployees.cs","DropDownTreeCheckbox.cs",
						"DropDownTreeDefaultData.cs","DropDownTreeFiltering.cs","DropDownTreeHierarchical.cs",
						"DropDownTreeIconsAndImages.cs","DropDownTreeLocalData.cs","DropDownTreeMultipleSelection.cs",
						"DropDownTreeTemplate.cs","ColorsData.cs","TreeviewDrag.cs","TreeviewHierarchical.cs",
						"TreeviewIcons.cs","TreeviewLocalData.cs","TreeviewModel.cs","TreeviewMultiSelect.cs",
                        "TreeviewTemplate.cs","BreadcrumbItemModel.cs","FormRendererData.cs","FormBuilderData.cs",
						"ScheduleEvents.cs","Mention.cs")
}

# packages.config package IDs to KEEP per category.
# Non-Syncfusion packages (Microsoft.*, jQuery, bootstrap, etc.) are NEVER touched.
# Only Syncfusion.* package IDs are evaluated.
$nugetPackageIds = @{
    "Grid"           = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Grid",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.PivotView",
                         "Syncfusion.AspNetMvc.TreeGrid",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.Compression.Base",
                         "Syncfusion.Pdf.AspNet.Mvc5",
                         "Syncfusion.DocIO.AspNet.Mvc5",
                         "Syncfusion.XlsIO.AspNet.Mvc5",
                         "Syncfusion.Presentation.AspNet.Mvc5",
                         "Syncfusion.Licensing",
                         "Syncfusion.EJ2.Javascript",
                         "Syncfusion.Telemetry")
    "Charts"         = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Charts",
                         "Syncfusion.AspNetMvc.Chart3D",
                         "Syncfusion.AspNetMvc.CircularChart3D",
                         "Syncfusion.AspNetMvc.CircularGauge",
                         "Syncfusion.AspNetMvc.LinearGauge",
                         "Syncfusion.AspNetMvc.HeatMap",
                         "Syncfusion.AspNetMvc.Maps",
                         "Syncfusion.AspNetMvc.RangeNavigator",
                         "Syncfusion.AspNetMvc.Smithchart",
                         "Syncfusion.AspNetMvc.Sparkline",
                         "Syncfusion.AspNetMvc.StockChart",
                         "Syncfusion.AspNetMvc.BarcodeGenerator",
                         "Syncfusion.AspNetMvc.BulletChart",
                         "Syncfusion.AspNetMvc.TreeMap",
                         "Syncfusion.AspNetMvc.Sankey",
                         "Syncfusion.AspNetMvc.Layouts",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Lists",
                         "Syncfusion.AspNetMvc.Notifications",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.DocIO.AspNet.Mvc5",
                         "Syncfusion.Licensing",
                         "Syncfusion.EJ2.Javascript",
                         "Syncfusion.Telemetry")
    "Diagram"        = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Diagram",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Notifications",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.ImageEditor",
                         "Syncfusion.Presentation.AspNet.Mvc5",
                         "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.AspNetMvc.Lists",
                         "Syncfusion.Licensing",
                         "Syncfusion.EJ2.Javascript",
                         "Syncfusion.Telemetry")
    "RichTextEditor" = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.RichTextEditor",
                         "Syncfusion.AspNetMvc.MarkdownEditor",
                         "Syncfusion.AspNetMvc.ImageEditor",
                         "Syncfusion.AspNetMvc.Layouts",
                         "Syncfusion.AspNetMvc.BlockEditor",
                         "Syncfusion.AspNetMvc.InPlaceEditor",
                         "Syncfusion.AspNetMvc.InteractiveChat",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.Licensing",
                         "Syncfusion.EJ2.Javascript",
                         "Syncfusion.Telemetry")
    "Scheduler"      = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Schedule",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Lists",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Notifications",
                         "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.Licensing",
                         "Syncfusion.EJ2.Javascript",
                         "Syncfusion.Telemetry")
    "Gantt"          = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Gantt",
                         "Syncfusion.AspNetMvc.Kanban",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Grid",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.Licensing",
                         "Syncfusion.EJ2.Javascript",
                         "Syncfusion.Telemetry")
    "FileManager"    = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.FileManager",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Notifications",
                         "Syncfusion.Licensing",
                         "Syncfusion.EJ2.Javascript",
                         "Syncfusion.Telemetry")
}

# .csproj <Reference> HintPath fragments to KEEP per category.
# A Reference line is Syncfusion-owned if its HintPath contains "Syncfusion".
# Non-Syncfusion references are always kept.
$csprojReferences = @{
    "Grid"           = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Grid",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.PivotView",
                         "Syncfusion.AspNetMvc.TreeGrid",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.Pdf.Base",
                         "Syncfusion.DocIO.Base",
                         "Syncfusion.Compression.Base",
                         "Syncfusion.Presentation.Base",
                         "Syncfusion.XlsIO.Base",
                         "Syncfusion.Licensing",
                         "Syncfusion.Telemetry")
    "Charts"         = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Charts",
                         "Syncfusion.AspNetMvc.Chart3D",
                         "Syncfusion.AspNetMvc.CircularChart3D",
                         "Syncfusion.AspNetMvc.CircularGauge",
                         "Syncfusion.AspNetMvc.LinearGauge",
                         "Syncfusion.AspNetMvc.HeatMap",
                         "Syncfusion.AspNetMvc.Maps",
                         "Syncfusion.AspNetMvc.RangeNavigator",
                         "Syncfusion.AspNetMvc.Smithchart",
                         "Syncfusion.AspNetMvc.Sparkline",
                         "Syncfusion.AspNetMvc.StockChart",
                         "Syncfusion.AspNetMvc.TreeMap",
                         "Syncfusion.AspNetMvc.BulletChart",
                         "Syncfusion.AspNetMvc.BarcodeGenerator",
                         "Syncfusion.AspNetMvc.Sankey",
                         "Syncfusion.AspNetMvc.Layouts",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.DocIO.Base",
                         "Syncfusion.DocIO.AspNet.Mvc5",
                         "Syncfusion.Licensing",
                         "Syncfusion.Telemetry")
    "Diagram"        = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Diagram",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Notifications",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.Presentation.Base",
                         "Syncfusion.Presentation.AspNet.Mvc5",
                         "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.AspNetMvc.Lists",
                         "Syncfusion.Licensing",
                         "Syncfusion.Telemetry")
    "RichTextEditor" = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.RichTextEditor",
                         "Syncfusion.AspNetMvc.MarkdownEditor",
                         "Syncfusion.AspNetMvc.ImageEditor",
                         "Syncfusion.AspNetMvc.Layouts",
                         "Syncfusion.AspNetMvc.BlockEditor",
                         "Syncfusion.AspNetMvc.InPlaceEditor",
                         "Syncfusion.AspNetMvc.InteractiveChat",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.Licensing",
                         "Syncfusion.Telemetry")
    "Scheduler"      = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Schedule",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Lists",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Notifications",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.Licensing",
                         "Syncfusion.Telemetry")
    "Gantt"          = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.Gantt",
                         "Syncfusion.AspNetMvc.Kanban",
                         "Syncfusion.AspNetMvc.DropDowns",
                         "Syncfusion.AspNetMvc.Grid",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Calendars",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.Licensing",
                         "Syncfusion.Telemetry")
    "FileManager"    = @("Syncfusion.AspNetMvc.Base",
                         "Syncfusion.AspNetMvc.FileManager",
                         "Syncfusion.AspNetMvc.Buttons",
                         "Syncfusion.AspNetMvc.Inputs",
                         "Syncfusion.AspNetMvc.Navigations",
                         "Syncfusion.AspNetMvc.Popups",
                         "Syncfusion.AspNetMvc.DropDowns",
						 "Syncfusion.AspNetMvc.SplitButtons",
                         "Syncfusion.Licensing",
                         "Syncfusion.Telemetry")
}

# Default landing page redirect per category.
# Written to Views\Home\Index.cshtml as a meta-refresh / JS redirect.
$redirectUrls = @{
    "Grid"           = "/grid/gridoverview"
    "Charts"         = "/chart/overview"
    "Diagram"        = "/diagram/defaultfunctionalities"
    "RichTextEditor" = "/richtexteditor/overview"
    "Scheduler"      = "/schedule/overview"
    "Gantt"          = "/ganttchart/overview"
    "FileManager"    = "/filemanager/overview"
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
# HELPER: brace-depth block parser (reused by Parts 1 & 2)
# =============================================================================

function Get-TopLevelBlocks {
    param([string]$Inner)
    $blocks = [System.Collections.Generic.List[string]]::new()
    $depth  = 0
    $s      = -1
    $chars  = $Inner.ToCharArray()
    for ($i = 0; $i -lt $chars.Length; $i++) {
        if ($chars[$i] -eq "{") {
            if ($depth -eq 0) { $s = $i }
            $depth++
        } elseif ($chars[$i] -eq "}") {
            $depth--
            if ($depth -eq 0) {
                $blocks.Add($Inner.Substring($s, $i - $s + 1))
                $s = -1
            }
        }
    }
    return $blocks
}

# =============================================================================
# PART 1 : Scripts\samplelist.js
# =============================================================================

$sampleListPath = "Scripts\samplelist.js"
if (Test-Path $sampleListPath) {
    Write-Host "[1/9] Filtering samplelist.js ..."

    $raw  = Get-Content $sampleListPath -Raw -Encoding UTF8
    $keep = $sampleListDirs[$Category]

    # -----------------------------------------------------------------------
    # Step A: Extract ignore blocks, collect file paths, then strip the blocks
    # -----------------------------------------------------------------------
    $ignorePattern = '(?s)//\s*Ignore:\s*From Build(.*?)//\s*End:\s*Ignore'
    $ignoreMatches = [regex]::Matches($raw, $ignorePattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)

    $filesToRemove = @()
    foreach ($m in $ignoreMatches) {
        $block = $m.Groups[1].Value

        $dir = $null
        $url = $null

        if ($block -match '"(?:directory|dir)"\s*:\s*"([^"]+)"') {
            $dir = $Matches[1].Trim()
        }
        if ($block -match '"url"\s*:\s*"([^"]+)"') {
            $url = $Matches[1].Trim()
        }

        if ($dir -and $url) {
            $filesToRemove += "Controllers\$dir\$($url)Controller.cs"
            $filesToRemove += "Views\$dir\$url.cshtml"
        } else {
            Write-Warning "    Could not extract dir/url from ignore block: $block"
        }
    }

    $filesToRemove = $filesToRemove | Select-Object -Unique

    # Strip ignore comment blocks from the raw JS
    $raw = [regex]::Replace($raw, '(?s)//\s*Ignore:\s*From Build.*?//\s*End:\s*Ignore', '',
        [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)

    # -----------------------------------------------------------------------
    # Step B: Keep only desired directory blocks
    # -----------------------------------------------------------------------
    $start  = $raw.IndexOf("[")
    $end    = $raw.LastIndexOf("]")
    $header = $raw.Substring(0, $start + 1)
    $footer = $raw.Substring($end)
    $inner  = $raw.Substring($start + 1, $end - $start - 1)

    $blocks = Get-TopLevelBlocks -Inner $inner
    $kept   = [System.Collections.Generic.List[string]]::new()
    foreach ($b in $blocks) {
        if ($b -match '"directory"\s*:\s*"([^"]+)"') {
            if ($keep -contains $Matches[1]) { $kept.Add($b) }
        }
    }

    $final = $header + "`n" + ($kept -join ",`n") + "`n" + $footer
    [System.IO.File]::WriteAllText((Resolve-Path $sampleListPath).Path, $final,
        [System.Text.UTF8Encoding]::new($true))
    Write-Host "    Kept $($kept.Count) component block(s)."

    # -----------------------------------------------------------------------
    # Step C: Delete the actual Controller and View files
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
        Write-Host "    No ignored sample files found to remove."
    }

    # -----------------------------------------------------------------------
    # Step D: Strip matching <Compile>/<Content> entries from all .csproj files
    # -----------------------------------------------------------------------
    if (@($filesToRemove).Count -gt 0) {
        $csprojFiles = Get-ChildItem -Recurse -Filter "*.csproj" -File
        foreach ($proj in $csprojFiles) {
            $projLines = [System.IO.File]::ReadAllLines($proj.FullName, [System.Text.Encoding]::UTF8)
            $newProjLines = [System.Collections.Generic.List[string]]::new()
            $removedEntries = 0

            foreach ($line in $projLines) {
                $matchFound = $false
                foreach ($f in $filesToRemove) {
                    if ($line -match '<(?:Compile|Content)\s+Include="' + [regex]::Escape($f) + '"') {
                        $matchFound = $true
                        break
                    }
                }
                if ($matchFound) {
                    $removedEntries++
                } else {
                    $newProjLines.Add($line)
                }
            }

            if ($removedEntries -gt 0) {
                [System.IO.File]::WriteAllText(
                    $proj.FullName, ($newProjLines -join "`r`n") + "`r`n", [System.Text.UTF8Encoding]::new($true))
                Write-Host "    $($proj.Name) : removed $removedEntries ignored-sample csproj entr(y/ies)."
            }
        }
    }
} else {
    Write-Warning "    samplelist.js not found at '$sampleListPath' - skipping."
}

# =============================================================================
# PART 2 : Scripts\search-index.js
# =============================================================================

$searchIndexPath = "Scripts\search-index.js"
if (Test-Path $searchIndexPath) {
    Write-Host "[2/9] Filtering search-index.js ..."

    $keepDirs = $sampleListDirs[$Category]
    $siRaw    = Get-Content $searchIndexPath -Raw -Encoding UTF8

    $siStart = $siRaw.IndexOf("{")
    $siEnd   = $siRaw.LastIndexOf("}")

    if ($siStart -lt 0 -or $siEnd -le $siStart) {
        Write-Warning "    Could not locate top-level { } in search-index.js - skipping."
    } else {
        $dsLabel      = '"documentStore"'
        $dsLabelIdx   = $siRaw.IndexOf($dsLabel, $siStart)
        $dsObjStart   = $siRaw.IndexOf("{", $dsLabelIdx + $dsLabel.Length)
        $docsLabel    = '"docs"'
        $docsLabelIdx = $siRaw.IndexOf($docsLabel, $dsObjStart)
        $docsObjStart = $siRaw.IndexOf("{", $docsLabelIdx + $docsLabel.Length)

        if ($dsLabelIdx -lt 0 -or $docsLabelIdx -lt 0 -or $docsObjStart -lt 0) {
            Write-Warning "    Could not locate documentStore.docs in search-index.js - skipping."
        } else {
            $depth = 0; $docsObjEnd = -1; $chars = $siRaw.ToCharArray()
            for ($i = $docsObjStart; $i -lt $chars.Length; $i++) {
                if     ($chars[$i] -eq "{") { $depth++ }
                elseif ($chars[$i] -eq "}") { $depth--; if ($depth -eq 0) { $docsObjEnd = $i; break } }
            }

            if ($docsObjEnd -lt 0) {
                Write-Warning "    Could not find closing brace of docs object - skipping."
            } else {
                $docsInner  = $siRaw.Substring($docsObjStart + 1, $docsObjEnd - $docsObjStart - 1)
                $docEntries = [System.Collections.Generic.List[string]]::new()
                $depth2 = 0; $entryStart = -1; $docsChars = $docsInner.ToCharArray()

                for ($i = 0; $i -lt $docsChars.Length; $i++) {
                    if ($docsChars[$i] -eq "{") {
                        if ($depth2 -eq 0) { $entryStart = $i }
                        $depth2++
                    } elseif ($docsChars[$i] -eq "}") {
                        $depth2--
                        if ($depth2 -eq 0 -and $entryStart -ge 0) {
                            $beforeBrace = $docsInner.Substring(0, $entryStart).TrimEnd()
                            $lastColon   = $beforeBrace.LastIndexOf(":")
                            if ($lastColon -ge 0) {
                                $keyPart   = $beforeBrace.Substring(0, $lastColon + 1)
                                $lastComma = $keyPart.TrimEnd().LastIndexOf(",")
                                $keyStart  = if ($lastComma -ge 0) { $lastComma + 1 } else { 0 }
                                $docEntries.Add($docsInner.Substring($keyStart, $i - $keyStart + 1).Trim())
                            }
                            $entryStart = -1
                        }
                    }
                }

                $keptEntries   = [System.Collections.Generic.List[string]]::new()
                $originalCount = $docEntries.Count
                foreach ($entry in $docEntries) {
                    if ($entry -match '"dir"\s*:\s*"([^"]+)"') {
                        if ($keepDirs -contains $Matches[1]) { $keptEntries.Add($entry) }
                    } else {
                        $keptEntries.Add($entry)   # no dir field - keep safe
                    }
                }

                $newDocsContent = $keptEntries -join ",`r`n"
                $before   = $siRaw.Substring(0, $docsObjStart + 1)
                $after    = $siRaw.Substring($docsObjEnd)
                $newSiRaw = $before + "`r`n" + $newDocsContent + "`r`n" + $after
                $newSiRaw = $newSiRaw -replace '"length"\s*:\s*\d+', ('"length":' + $keptEntries.Count)

                # -------------------------------------------------------------
                # Build the set of UIDs that were kept in docs
                # -------------------------------------------------------------
                $keptUids = [System.Collections.Generic.HashSet[string]]::new()
                foreach ($entry in $keptEntries) {
                    if ($entry -match '"uid"\s*:\s*"([^"]+)"') {
                        $null = $keptUids.Add($Matches[1])
                    }
                }

                # -------------------------------------------------------------
                # 2a. Prune docInfo — remove every key not in $keptUids
                # docInfo sits right after the docs block inside documentStore:
                #   "docInfo":{"00000":{...},"00001":{...}, ...}
                # We locate it in $newSiRaw (which already has the filtered docs)
                # and rewrite it keeping only kept UIDs.
                # -------------------------------------------------------------
                $diLabel    = '"docInfo"'
                $diLabelIdx = $newSiRaw.IndexOf($diLabel)
                if ($diLabelIdx -ge 0) {
                    $diObjStart = $newSiRaw.IndexOf('{', $diLabelIdx + $diLabel.Length)
                    $diDepth = 0; $diObjEnd = -1; $diChars = $newSiRaw.ToCharArray()
                    for ($i = $diObjStart; $i -lt $diChars.Length; $i++) {
                        if     ($diChars[$i] -eq '{') { $diDepth++ }
                        elseif ($diChars[$i] -eq '}') { $diDepth--; if ($diDepth -eq 0) { $diObjEnd = $i; break } }
                    }

                    if ($diObjEnd -gt $diObjStart) {
                        # Parse each "uid":{...} entry inside docInfo
                        $diInner   = $newSiRaw.Substring($diObjStart + 1, $diObjEnd - $diObjStart - 1)
                        $diEntries = [System.Collections.Generic.List[string]]::new()

                        # Each entry is  "uid":{"component":N,"name":N}
                        # Match them with a simple regex — values are always shallow {k:v,...}
                        $diMatches = [regex]::Matches($diInner, '"([^"]+)"\s*:\s*\{[^}]+\}')
                        foreach ($m in $diMatches) {
                            $uid = $m.Groups[1].Value
                            if ($keptUids.Contains($uid)) {
                                $diEntries.Add($m.Value)
                            }
                        }

                        $newDiContent = $diEntries -join ','
                        $newSiRaw = $newSiRaw.Substring(0, $diObjStart + 1) `
                                  + $newDiContent `
                                  + $newSiRaw.Substring($diObjEnd)
                    }
                }

                # -------------------------------------------------------------
                # 2b. Prune the elasticlunr trie — remove uid keys from every
                # leaf "docs":{...} node inside "index":{} that are not in
                # $keptUids.
                #
                # WHY NOT REGEX: each uid value is {"tf":1} which contains a }
                # that fools [^}] patterns, producing malformed JSON like:
                #   "docs":{},"uid":{"tf":1}   <-- uid leaked outside docs
                #
                # Instead we do a single character-by-character walk over the
                # entire string, locate every "docs":{ block by label matching,
                # then use brace-depth counting to find its exact closing brace,
                # filter the uid entries inside it, and splice the result back.
                # This is O(n) and handles arbitrary nesting correctly.
                # -------------------------------------------------------------
                $idxLabel    = '"index"'
                $idxLabelIdx = $newSiRaw.IndexOf($idxLabel)
                if ($idxLabelIdx -ge 0) {

                    # Find start and end of the entire "index":{...} object
                    $idxObjStart = $newSiRaw.IndexOf('{', $idxLabelIdx + $idxLabel.Length)
                    $idxDepth = 0; $idxObjEnd = -1
                    $idxChars = $newSiRaw.ToCharArray()
                    for ($i = $idxObjStart; $i -lt $idxChars.Length; $i++) {
                        if     ($idxChars[$i] -eq '{') { $idxDepth++ }
                        elseif ($idxChars[$i] -eq '}') {
                            $idxDepth--
                            if ($idxDepth -eq 0) { $idxObjEnd = $i; break }
                        }
                    }

                    if ($idxObjEnd -gt $idxObjStart) {
                        # Work only inside the index section as a char array
                        # so we can build the output in one pass with a
                        # StringBuilder (avoids repeated string allocations).
                        $idxSb    = [System.Text.StringBuilder]::new($idxObjEnd - $idxObjStart + 2)
                        $docsKey  = '"docs":'   # label we scan for
                        $dkLen    = $docsKey.Length
                        $i        = $idxObjStart

                        while ($i -le $idxObjEnd) {
                            # Try to match the literal string "docs": at position $i
                            $matched = $false
                            if ($i + $dkLen -le $idxObjEnd) {
                                $matched = $true
                                for ($k = 0; $k -lt $dkLen; $k++) {
                                    if ($idxChars[$i + $k] -ne $docsKey[$k]) { $matched = $false; break }
                                }
                            }

                            if (-not $matched) {
                                # Normal character — copy as-is
                                $null = $idxSb.Append($idxChars[$i])
                                $i++
                                continue
                            }

                            # Matched "docs": — skip past it and find the opening {
                            $i += $dkLen
                            while ($i -le $idxObjEnd -and $idxChars[$i] -ne '{') { $i++ }
                            # $i now points to the opening { of this docs block

                            # Use brace-depth walk to find the matching closing }
                            # Simultaneously collect every "uid":{...} entry
                            $docsOpen  = $i
                            $dDepth    = 0
                            $inStr     = $false
                            $escape    = $false
                            $entStart  = -1     # start of current "uid":{...} token
                            $keyBuf    = [System.Text.StringBuilder]::new(32)
                            $inKey     = $false
                            $afterKey  = $false  # seen closing " of key, waiting for :
                            $keptPairs = [System.Collections.Generic.List[string]]::new()

                            for ($j = $docsOpen; $j -le $idxObjEnd; $j++) {
                                $ch = $idxChars[$j]

                                # Track string context to ignore braces inside strings
                                if ($escape) { $escape = $false }
                                elseif ($ch -eq '\') { $escape = $true }
                                elseif ($ch -eq '"' -and -not $escape) {
                                    $inStr = -not $inStr
                                    if ($dDepth -eq 1) {
                                        if ($inStr) {
                                            # Starting a key at depth 1 = uid key
                                            $inKey = $true
                                            $null = $keyBuf.Clear()
                                        } else {
                                            # Closing the key string
                                            $inKey    = $false
                                            $afterKey = $true
                                        }
                                    }
                                    continue
                                }

                                if ($inStr) {
                                    if ($inKey) { $null = $keyBuf.Append($ch) }
                                    continue
                                }

                                if ($ch -eq '{') {
                                    $dDepth++
                                    if ($dDepth -eq 1) {
                                        # This is the opening { of the docs block itself
                                    } elseif ($dDepth -eq 2 -and $afterKey) {
                                        # Opening { of a uid's value object  e.g. {"tf":1}
                                        $entStart = $j   # record start of "uid":{
                                        # we need to go back to find the start of the key
                                        # Find the last " before entStart that closes the key
                                        $afterKey = $false
                                    }
                                } elseif ($ch -eq '}') {
                                    $dDepth--
                                    if ($dDepth -eq 1 -and $entStart -ge 0) {
                                        # Closed a uid value object — capture full "uid":{...}
                                        # Back-scan from entStart to find the opening " of the key
                                        $ks = $entStart - 1
                                        while ($ks -gt $docsOpen -and $idxChars[$ks] -ne '"') { $ks-- }
                                        # $ks is now the closing " of key; go one more back
                                        $ks--
                                        while ($ks -gt $docsOpen -and $idxChars[$ks] -ne '"') { $ks-- }
                                        # $ks is now the opening " of key
                                        $pairStr = $newSiRaw.Substring($ks, $j - $ks + 1)
                                        # Extract uid from keyBuf (populated during key scan)
                                        # Actually re-extract from pairStr for safety
                                        if ($pairStr -match '^"([^"]+)"') {
                                            $uid = $Matches[1]
                                            if ($keptUids.Contains($uid)) {
                                                $keptPairs.Add($pairStr)
                                            }
                                        }
                                        $entStart = -1
                                    } elseif ($dDepth -eq 0) {
                                        # Closed the docs block itself
                                        break
                                    }
                                }
                            }
                            # $j is now at the closing } of this docs block

                            # Emit filtered docs block
                            $null = $idxSb.Append('"docs":{')
                            $null = $idxSb.Append($keptPairs -join ',')
                            $null = $idxSb.Append('}')

                            $i = $j + 1  # continue after the closing }

                            # Update the "df": value that immediately follows this docs block.
                            # Pattern after docs block: ,"df":N  or  "df":N
                            # Skip comma/whitespace then match "df":digits
                            $dfLabel = '"df":'
                            $dfLabelLen = $dfLabel.Length
                            $tmp = $i
                            while ($tmp -le $idxObjEnd -and ($idxChars[$tmp] -eq ',' -or $idxChars[$tmp] -eq ' ')) { $tmp++ }
                            $dfMatch = $true
                            for ($k = 0; $k -lt $dfLabelLen; $k++) {
                                if ($tmp + $k -gt $idxObjEnd -or $idxChars[$tmp + $k] -ne $dfLabel[$k]) { $dfMatch = $false; break }
                            }
                            if ($dfMatch) {
                                # Emit everything between $i and $tmp (comma/whitespace)
                                for ($k = $i; $k -lt $tmp; $k++) { $null = $idxSb.Append($idxChars[$k]) }
                                # Emit "df": then the new count
                                $null = $idxSb.Append('"df":')
                                $null = $idxSb.Append($keptPairs.Count)
                                # Skip the old digit(s)
                                $tmp += $dfLabelLen
                                while ($tmp -le $idxObjEnd -and $idxChars[$tmp] -ge '0' -and $idxChars[$tmp] -le '9') { $tmp++ }
                                $i = $tmp
                            }
                            # else: no df follows — just continue from $i
                        }

                        $newSiRaw = $newSiRaw.Substring(0, $idxObjStart) `
                                  + $idxSb.ToString() `
                                  + $newSiRaw.Substring($idxObjEnd + 1)
                    }
                }

                [System.IO.File]::WriteAllText(
                    (Resolve-Path $searchIndexPath).Path, $newSiRaw,
                    [System.Text.UTF8Encoding]::new($true))
                Write-Host "    Filtered search index: $originalCount -> $($keptEntries.Count) documents"
                Write-Host "    Pruned docInfo and trie index to $($keptUids.Count) kept UIDs"
            }
        }
    }
} else {
    Write-Warning "    search-index.js not found at '$searchIndexPath' - skipping."
}

# =============================================================================
# PART 3 : Controllers\ - remove subfolders not needed for this category
# =============================================================================

if (Test-Path "Controllers") {
    Write-Host "[3/9] Pruning Controllers\ ..."

    $keepSubfolders = $controllerSubfolders[$Category]

    # Build universe of all known category subfolders
    $allCategorySubfolders = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catSubs in $controllerSubfolders.Values) {
        foreach ($s in $catSubs) { $null = $allCategorySubfolders.Add($s) }
    }

    $removedFolders = 0; $removedFiles = 0
    $controllersRoot = (Resolve-Path "Controllers").Path

    # Remove unwanted subfolders
    Get-ChildItem "Controllers" -Directory | ForEach-Object {
        if ($allCategorySubfolders.Contains($_.Name) -and ($keepSubfolders -notcontains $_.Name)) {
            Remove-Item $_.FullName -Recurse -Force
            $removedFolders++
        }
    }

    # Remove stray root-level .cs files that don't match always-keep patterns or category-specific root files
    $keepRootFiles = $controllerRootFiles[$Category]
    Get-ChildItem "Controllers" -Filter "*.cs" -File | ForEach-Object {
        $alwaysKeep = $false
        foreach ($p in $controllerAlwaysKeepPatterns) {
            if ($_.Name -like $p) { $alwaysKeep = $true; break }
        }
        # Also check if this file is in the category-specific root files list
        $isCategoryRoot = $false
        foreach ($rf in $keepRootFiles) {
            if ($_.Name -eq $rf) { $isCategoryRoot = $true; break }
        }
        if (-not $alwaysKeep -and -not $isCategoryRoot) {
            Remove-Item $_.FullName -Force
            $removedFiles++
        }
    }

    # Clean up empty leftover subdirectories
    Get-ChildItem "Controllers" -Directory -Recurse -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending |
        Where-Object { (@(Get-ChildItem $_.FullName -Recurse -File -ErrorAction SilentlyContinue)).Count -eq 0 } |
        Remove-Item -Force -ErrorAction SilentlyContinue

    Write-Host "    Removed $removedFolders subfolder(s) and $removedFiles root file(s)."
} else {
    Write-Warning "    Controllers\ folder not found - skipping."
}

# =============================================================================
# PART 4 : Views\ - remove subfolders not needed for this category
# Always keep: Home, Shared
# =============================================================================

if (Test-Path "Views") {
    Write-Host "[4/9] Pruning Views\ ..."

    $keepViews = $viewsSubfolders[$Category]
    $removed   = 0

    Get-ChildItem "Views" -Directory | ForEach-Object {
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
# PART 5 : Models\ - remove files not needed for this category
# =============================================================================

if (Test-Path "Models") {
    Write-Host "[5/9] Pruning Models\ ..."

    $keepModelFiles = $modelFiles[$Category]

    $allCategorisedFiles = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catFiles in $modelFiles.Values) {
        foreach ($f in $catFiles) { $null = $allCategorisedFiles.Add($f) }
    }

    $removed = 0
    Get-ChildItem "Models" -Filter "*.cs" -File | ForEach-Object {
        if (-not $allCategorisedFiles.Contains($_.Name)) { return }  # uncategorised - keep
        $belongs = $false
        foreach ($f in $keepModelFiles) {
            if ($_.Name -ieq $f) { $belongs = $true; break }
        }
        if (-not $belongs) { Remove-Item $_.FullName -Force; $removed++ }
    }
    Write-Host "    Removed $removed model file(s)."
} else {
    Write-Warning "    Models\ folder not found - skipping."
}

# =============================================================================
# PART 5B : Content\ - remove every other folder except images, styles, and
# direct .css files at the Content\ root. Within Content\images\, keep only
# the diagram and sb-icons subfolders plus direct (root-level) files.
#
# NOTE: the keep-lists below ("diagram","sb-icons") are specific to the
# Diagram category. If this script is later run for other categories that
# also need Content\images\ pruning, extend $contentImagesKeepFolders with a
# per-category lookup similar to $controllerSubfolders above.
# =============================================================================

if ($Category -eq "Diagram" -and (Test-Path "Content")) {
    Write-Host "[5B] Pruning Content\ (Diagram-specific) ..."

    $contentKeepFolders = @("images","styles")

    $removedContentFolders = 0
    $removedContentFiles   = 0

    # Remove every subfolder of Content\ except images and styles
    Get-ChildItem "Content" -Directory | ForEach-Object {
        if ($contentKeepFolders -notcontains $_.Name) {
            Remove-Item $_.FullName -Recurse -Force
            $removedContentFolders++
        }
    }

    # Remove every root-level file in Content\ that isn't a .css file
    Get-ChildItem "Content" -File | ForEach-Object {
        if ($_.Extension -ne ".css") {
            Remove-Item $_.FullName -Force
            $removedContentFiles++
        }
    }

    Write-Host "    Removed $removedContentFolders folder(s) and $removedContentFiles non-.css file(s) from Content\."

    # --- Content\images\ pruning - Diagram specific ---
    if (Test-Path "Content\images") {
        $contentImagesKeepFolders = @("diagram","sb-icons")
        $removedImageFolders = 0

        Get-ChildItem "Content\images" -Directory | ForEach-Object {
            if ($contentImagesKeepFolders -notcontains $_.Name) {
                Remove-Item $_.FullName -Recurse -Force
                $removedImageFolders++
            }
        }
        Write-Host "    Removed $removedImageFolders subfolder(s) from Content\images\."
    } else {
        Write-Warning "    Content\images\ folder not found - skipping image pruning."
    }
} 
else {
    Write-Host "[5B] Content\ pruning skipped (only applies to Diagram category)."
}

# =============================================================================
# PART 6 : packages.config - remove unwanted Syncfusion packages
# 
# Filters packages.config to keep ONLY the Syncfusion packages needed for
# the selected category. Non-Syncfusion packages (Microsoft.*, jQuery, 
# bootstrap, etc.) are NEVER removed.
#
# Packages to KEEP are defined in $nugetPackageIds[$Category]
# All other Syncfusion.* packages are removed.
# =============================================================================

$packagesConfigPath = "packages.config"
if (Test-Path $packagesConfigPath) {
    Write-Host "[6/9] Updating packages.config ..."

    $keepPkgIds   = $nugetPackageIds[$Category]
    $lines        = [System.IO.File]::ReadAllLines($packagesConfigPath, [System.Text.Encoding]::UTF8)
    $newLines     = [System.Collections.Generic.List[string]]::new()
    $removedCount = 0
    $keptCount    = 0

    foreach ($line in $lines) {
        # Match any <package id="Syncfusion.*"> line
        if ($line -match '<package\s[^>]*id="(Syncfusion\.[^"]+)"') {
            $pkgId = $Matches[1]
            $keep  = $false
            foreach ($kp in $keepPkgIds) {
                if ($pkgId -eq $kp) { $keep = $true; break }
            }
            if (-not $keep) { $removedCount++; continue }
            $keptCount++
        }
        $newLines.Add($line)
    }

    [System.IO.File]::WriteAllLines($packagesConfigPath, $newLines,
        [System.Text.UTF8Encoding]::new($true))
    Write-Host "    Kept $keptCount / Removed $removedCount Syncfusion package(s) from packages.config."
} else {
    Write-Warning "    packages.config not found - skipping."
}

# =============================================================================
# PART 7 : *.csproj - strip <Reference> and <Compile> entries for removed files
#
# Filters .csproj to keep ONLY the necessary entries for this category:
#
# 7a. <Reference Include="Syncfusion.*"> - keep ONLY those in $csprojReferences
#     for this category. All Syncfusion references not in the keep-list are removed.
#
# 7b. <Compile Include="Controllers\..."> - keep ONLY controller subfolders
#     in $controllerSubfolders for this category.
#
# 7c. <Compile Include="Views\..."> - keep ONLY views subfolders
#     in $viewsSubfolders for this category (Home/Shared always kept).
#
# 7d. <Compile Include="Models\..."> - keep ONLY model files
#     in $modelFiles for this category.
#
# 7e. <Compile Include="Controllers\RootFile.cs"> - keep ONLY category-specific
#     root files in $controllerRootFiles for this category.
#
# 7f. <Content Include="Views\..."> and <Content Include="Models\..."> - remove
#     entries for removed Views and Models files (mirrors 7c and 7d filtering).
#
# 7g. <Content Include="Controllers\SubFolder\..."> - remove Content entries for
#     controller subfolders not in this category (mirrors 7b filtering).
#
# 7h. <Content Include="Controllers\RootFile.cs"> - remove Content entries for
#     category-specific root files not in this category (mirrors 7e filtering).
#
# Uses line-by-line text processing (no XML parser) to handle the large,
# occasionally non-well-formed legacy csproj files gracefully.
# =============================================================================

Write-Host "[7/9] Updating .csproj Compile and Reference entries ..."

$csprojFiles = @(Get-ChildItem "." -Filter "*.csproj" -File)
if ($csprojFiles.Count -eq 0) {
    Write-Warning "    No .csproj files found - skipping."
} else {
    $keepRefs       = $csprojReferences[$Category]
    $keepCtrlSubs   = $controllerSubfolders[$Category]
    $keepViewsSubs  = $viewsSubfolders[$Category]

    # Build the set of removed model filenames from Part 5 decisions
    $keepModelSet   = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($f in $modelFiles[$Category]) { $null = $keepModelSet.Add($f) }

    $allCategorisedModelFiles = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catFiles in $modelFiles.Values) {
        foreach ($f in $catFiles) { $null = $allCategorisedModelFiles.Add($f) }
    }

    # Build universe of all known controller subfolders for membership check
    $allCtrlSubsUniverse = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catSubs in $controllerSubfolders.Values) {
        foreach ($s in $catSubs) { $null = $allCtrlSubsUniverse.Add($s) }
    }

    # Build universe of all known views subfolders for membership check
    $allViewsSubsUniverse = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catSubs in $viewsSubfolders.Values) {
        foreach ($s in $catSubs) { $null = $allViewsSubsUniverse.Add($s) }
    }

    # Build the set of category-specific root controller files for this category
    $categoryRootFiles = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    $catRootFilesList = $controllerRootFiles[$Category]
    foreach ($f in $catRootFilesList) { $null = $categoryRootFiles.Add($f) }

    # Build universe of all category-specific root files across all categories
    $allCategoryRootFiles = [System.Collections.Generic.HashSet[string]]::new(
        [System.StringComparer]::OrdinalIgnoreCase)
    foreach ($catFiles in $controllerRootFiles.Values) {
        foreach ($f in $catFiles) { $null = $allCategoryRootFiles.Add($f) }
    }

    foreach ($proj in $csprojFiles) {
        $content      = [System.IO.File]::ReadAllText($proj.FullName, [System.Text.Encoding]::UTF8)
        $removedCount = 0

        # --- 7a: Remove multi-line Syncfusion <Reference> blocks not in keep-list ---
        # Pattern matches: <Reference Include="Syncfusion.*">...HintPath...etc...</Reference>
        $refPattern = '<Reference\s+Include\s*=\s*"(Syncfusion\.[^"]*)"[^>]*>(?:[^<]|<(?!/Reference))*?</Reference\s*>'
        $matches = [regex]::Matches($content, $refPattern, [System.Text.RegularExpressions.RegexOptions]::Singleline)
        
        foreach ($match in $matches) {
            # Extract assembly name from the Reference Include attribute
            if ($match.Value -match 'Include\s*=\s*"(Syncfusion\.[^"]*)"') {
                $asmName = $Matches[1].Trim()
                $keep = $false
                foreach ($r in $keepRefs) {
                    if ($asmName -eq $r) { $keep = $true; break }
                }
                if (-not $keep) {
                    $content = $content.Replace($match.Value, "")
                    $removedCount++
                }
            }
        }

        # --- 7b-7e: Handle line-by-line Compile entries ---
        $lines    = $content -split "`r`n" | ForEach-Object { $_ }
        $newLines = [System.Collections.Generic.List[string]]::new()

        foreach ($line in $lines) {
            $shouldRemove = $false

            # --- 7b: <Compile Include="Controllers\SubFolder\..."> ---
            if ($line -match '<Compile\s+Include="Controllers\\([^\\]+)\\') {
                $subFolder = $Matches[1]
                if ($allCtrlSubsUniverse.Contains($subFolder)) {
                    if ($keepCtrlSubs -notcontains $subFolder) {
                        $shouldRemove = $true
                    }
                }
            }

            # --- 7c: <Compile Include="Views\SubFolder\..."> ---
            if (-not $shouldRemove -and $line -match '<Compile\s+Include="Views\\([^\\]+)\\') {
                $subFolder = $Matches[1]
                if ($subFolder -ne "Home" -and $subFolder -ne "Shared") {
                    if ($allViewsSubsUniverse.Contains($subFolder)) {
                        if ($keepViewsSubs -notcontains $subFolder) {
                            $shouldRemove = $true
                        }
                    }
                }
            }

            # --- 7d: <Compile Include="Models\FileName.cs"> ---
            if (-not $shouldRemove -and $line -match '<Compile\s+Include="Models\\([^\\]+\.cs)"') {
                $fileName = $Matches[1]
                if ($allCategorisedModelFiles.Contains($fileName)) {
                    if (-not $keepModelSet.Contains($fileName)) {
                        $shouldRemove = $true
                    }
                }
            }

            # --- 7e: <Compile Include="Controllers\RootFile.cs"> (category-specific root files) ---
            if (-not $shouldRemove -and $line -match '<Compile\s+Include="Controllers\\([^\\]+\.cs)"') {
                $rootFileName = $Matches[1]
                # If this is a category-specific root file, keep only if it's in the current category's list
                if ($allCategoryRootFiles.Contains($rootFileName)) {
                    if (-not $categoryRootFiles.Contains($rootFileName)) {
                        $shouldRemove = $true
                    }
                }
            }

            # --- 7f: <Content Include="Views\..."> ---
            if (-not $shouldRemove -and $line -match '<Content\s+Include="Views\\([^\\]+)\\') {
                $subFolder = $Matches[1]
                if ($subFolder -ne "Home" -and $subFolder -ne "Shared") {
                    if ($allViewsSubsUniverse.Contains($subFolder)) {
                        if ($keepViewsSubs -notcontains $subFolder) {
                            $shouldRemove = $true
                        }
                    }
                }
            }

            # --- 7g: <Content Include="Models\..."> ---
            if (-not $shouldRemove -and $line -match '<Content\s+Include="Models\\([^\\]+\.cs)"') {
                $fileName = $Matches[1]
                if ($allCategorisedModelFiles.Contains($fileName)) {
                    if (-not $keepModelSet.Contains($fileName)) {
                        $shouldRemove = $true
                    }
                }
            }

            # --- 7h: <Content Include="Controllers\SubFolder\..."> ---
            if (-not $shouldRemove -and $line -match '<Content\s+Include="Controllers\\([^\\]+)\\') {
                $subFolder = $Matches[1]
                if ($allCtrlSubsUniverse.Contains($subFolder)) {
                    if ($keepCtrlSubs -notcontains $subFolder) {
                        $shouldRemove = $true
                    }
                }
            }

            # --- 7i: <Content Include="Controllers\RootFile.cs"> (category-specific root files) ---
            if (-not $shouldRemove -and $line -match '<Content\s+Include="Controllers\\([^\\]+\.cs)"') {
                $rootFileName = $Matches[1]
                # If this is a category-specific root file, keep only if it's in the current category's list
                if ($allCategoryRootFiles.Contains($rootFileName)) {
                    if (-not $categoryRootFiles.Contains($rootFileName)) {
                        $shouldRemove = $true
                    }
                }
            }

            if ($shouldRemove) {
                $removedCount++
            } else {
                $newLines.Add($line)
            }
        }

        $finalContent = $newLines -join "`r`n"
        [System.IO.File]::WriteAllText(
            $proj.FullName, $finalContent, [System.Text.UTF8Encoding]::new($true))
        Write-Host "    $($proj.Name) : removed $removedCount item(s)."
    }
}

# =============================================================================
# PART 8 : Views\Home\Index.cshtml - write category-specific landing redirect
# Classic MVC: redirect via Response.Redirect in action, or simple JS redirect
# in the Index view. We write a minimal cshtml that does a JS redirect.
# =============================================================================

Write-Host "[8/9] Updating Views\Home\Index.cshtml landing redirect ..."

$indexViewPath = "Views\Home\Index.cshtml"
$redirectUrl   = $redirectUrls[$Category]

if (Test-Path "Views\Home") {
    $indexContent = @"
@{
    Layout = null;
}
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="refresh" content="0;url=$redirectUrl" />
    <script>window.location.href = '$redirectUrl';</script>
</head>
<body></body>
</html>
"@
    [System.IO.File]::WriteAllText(
        (Join-Path (Get-Location).Path $indexViewPath),
        $indexContent,
        [System.Text.UTF8Encoding]::new($true))
    Write-Host "    Written: $indexViewPath  (redirect -> $redirectUrl)"
} else {
    Write-Warning "    Views\Home\ not found - skipping index redirect."
}

# =============================================================================
# PART 9 : Startup.cs / Global.asax.cs - remove SignalR hub registration
# for categories that do not use SignalR (Diagram uses it; others don't).
# We look for a MapHubs() or MapSignalR() call and comment it out if the
# category is not Diagram.
# =============================================================================

Write-Host "[9/9] Checking Startup.cs / Global.asax.cs for SignalR references ..."

$signalRCategories = @("Diagram")

$startupFiles = @("Startup.cs","Global.asax.cs","App_Start\RouteConfig.cs")
foreach ($sf in $startupFiles) {
    if (-not (Test-Path $sf)) { continue }
    $content = [System.IO.File]::ReadAllText((Resolve-Path $sf).Path, [System.Text.Encoding]::UTF8)
    $changed = $false

    if ($signalRCategories -notcontains $Category) {
        # Comment out any MapHubs() / MapSignalR() / HubConfiguration lines
        $newContent = $content `
            -replace '(?m)^(\s*)(GlobalHost|app\.MapSignalR|RouteTable\.Routes\.MapHubs|new HubConfiguration)',
                     '$1// [Bundle-filter removed] $2'
        if ($newContent -ne $content) {
            [System.IO.File]::WriteAllText((Resolve-Path $sf).Path, $newContent,
                [System.Text.UTF8Encoding]::new($true))
            Write-Host "    Commented out SignalR registration in: $sf"
            $changed = $true
        }
    }
    if (-not $changed) {
        Write-Host "    No changes needed in: $sf"
    }
}

# =============================================================================
# PART 10 : Controllers\HomeController.cs - update default redirect
# Updates the HomeController's Index() method to redirect to the category-specific
# default page based on the $redirectUrls mapping.
# =============================================================================

Write-Host "[10/10] Updating HomeController.cs for category default redirect ..."

$homeControllerPath = "Controllers\HomeController.cs"
if (Test-Path $homeControllerPath) {
    $redirectUrl = $redirectUrls[$Category]
    
    # Parse the redirect URL to extract controller and action
    # Format: "/controller/action" → extract "controller" and "action"
    if ($redirectUrl -match '^/([^/]+)/([^/]+)$') {
        $controller = $Matches[1]
        $action = $Matches[2]
        
        $content = [System.IO.File]::ReadAllText((Resolve-Path $homeControllerPath).Path, [System.Text.Encoding]::UTF8)
        
        # Replace the RedirectToAction call in the Index() method
        $newContent = $content `
            -replace 'return RedirectToAction\("[^"]*",\s*"[^"]*"\);',
                     "return RedirectToAction(`"$action`", `"$controller`");"
        
        if ($newContent -ne $content) {
            [System.IO.File]::WriteAllText((Resolve-Path $homeControllerPath).Path, $newContent,
                [System.Text.UTF8Encoding]::new($true))
            Write-Host "    Updated: $homeControllerPath (Index() now redirects to: $controller/$action)"
        } else {
            Write-Host "    No changes needed in: $homeControllerPath"
        }
    } else {
        Write-Warning "    Could not parse redirect URL: $redirectUrl"
    }
} else {
    Write-Warning "    HomeController.cs not found - skipping."
}

# =============================================================================
# SUMMARY
# =============================================================================

Write-Host ""
Write-Host "======================================================"
Write-Host "  [OK] Filter complete for category: $Category"
Write-Host "======================================================"
Write-Host ""
Write-Host "Summary of kept NuGet packages:"
Write-Host "================================"
$nugetPackageIds[$Category] | ForEach-Object { Write-Host "  - $_" }
Write-Host ""
Write-Host "Summary of kept Syncfusion assemblies (.csproj):"
Write-Host "================================================="
$csprojReferences[$Category] | Where-Object { $_ -like "Syncfusion*" } | ForEach-Object { Write-Host "  - $_" }
Write-Host ""
Write-Host "================================"
exit 0