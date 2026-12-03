var __assign = (this && this.__assign) || function () {
    __assign = Object.assign || function(t) {
        for (var s, i = 1, n = arguments.length; i < n; i++) {
            s = arguments[i];
            for (var p in s) if (Object.prototype.hasOwnProperty.call(s, p))
                t[p] = s[p];
        }
        return t;
    };
    return __assign.apply(this, arguments);
};
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    function adopt(value) { return value instanceof P ? value : new P(function (resolve) { resolve(value); }); }
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : adopt(result.value).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
var __generator = (this && this.__generator) || function (thisArg, body) {
    var _ = { label: 0, sent: function() { if (t[0] & 1) throw t[1]; return t[1]; }, trys: [], ops: [] }, f, y, t, g;
    return g = { next: verb(0), "throw": verb(1), "return": verb(2) }, typeof Symbol === "function" && (g[Symbol.iterator] = function() { return this; }), g;
    function verb(n) { return function (v) { return step([n, v]); }; }
    function step(op) {
        if (f) throw new TypeError("Generator is already executing.");
        while (_) try {
            if (f = 1, y && (t = op[0] & 2 ? y["return"] : op[0] ? y["throw"] || ((t = y["return"]) && t.call(y), 0) : y.next) && !(t = t.call(y, op[1])).done) return t;
            if (y = 0, t) op = [op[0] & 2, t.value];
            switch (op[0]) {
                case 0: case 1: t = op; break;
                case 4: _.label++; return { value: op[1], done: false };
                case 5: _.label++; y = op[1]; op = [0]; continue;
                case 7: op = _.ops.pop(); _.trys.pop(); continue;
                default:
                    if (!(t = _.trys, t = t.length > 0 && t[t.length - 1]) && (op[0] === 6 || op[0] === 2)) { _ = 0; continue; }
                    if (op[0] === 3 && (!t || (op[1] > t[0] && op[1] < t[3]))) { _.label = op[1]; break; }
                    if (op[0] === 6 && _.label < t[1]) { _.label = t[1]; t = op; break; }
                    if (t && _.label < t[2]) { _.label = t[2]; _.ops.push(op); break; }
                    if (t[2]) _.ops.pop();
                    _.trys.pop(); continue;
            }
            op = body.call(thisArg, _);
        } catch (e) { op = [6, e]; y = 0; } finally { f = t = 0; }
        if (op[0] & 5) throw op[1]; return { value: op[0] ? op[1] : void 0, done: true };
    }
};
define(["require", "exports", "../common/culture-loader", "@syncfusion/ej2-diagrams", "@syncfusion/ej2-navigations", "@syncfusion/ej2-inputs", "@syncfusion/ej2-splitbuttons", "./script/diagram-common", "@syncfusion/ej2-notifications"], function (require, exports, culture_loader_1, ej2_diagrams_1, ej2_navigations_1, ej2_inputs_1, ej2_splitbuttons_1, diagram_common_1, ej2_notifications_1) {
    "use strict";
    Object.defineProperty(exports, "__esModule", { value: true });
    ej2_diagrams_1.Diagram.Inject(ej2_diagrams_1.BpmnDiagrams, ej2_diagrams_1.UndoRedo, ej2_diagrams_1.ImportAndExportVisio);
    window.default = function () {
        (0, culture_loader_1.loadCultureFiles)();
        function createNode(id, content, offsetY, shape, offsetX, width, height, ports) {
            if (shape === void 0) { shape = 'Process'; }
            if (offsetX === void 0) { offsetX = 400; }
            if (width === void 0) { width = 100; }
            if (height === void 0) { height = 50; }
            var node = __assign({ id: id, shape: { type: 'Flow', shape: shape }, style: { fill: '#357BD2', strokeColor: 'white' }, annotations: [{ content: content, style: { color: 'white' } }], offsetX: offsetX, offsetY: offsetY, width: width, height: height }, (ports && { ports: ports }));
            return node;
        }
        function createConnector(id, sourceID, targetID, annotation, sourcePortID, targetPortID) {
            return __assign(__assign(__assign({ id: id, sourceID: sourceID, targetID: targetID, type: 'Orthogonal' }, (annotation && {
                annotations: [{
                        content: annotation,
                        alignment: annotation === 'Yes' ? 'After' : 'Before',
                        displacement: annotation === 'Yes' ? { x: 5, y: 0 } : { x: 5, y: 5 },
                    }],
            })), (sourcePortID && { sourcePortID: sourcePortID })), (targetPortID && { targetPortID: targetPortID }));
        }
        var nodes = [
            createNode('start', 'Start', 80, 'Terminator'),
            createNode('draft', 'Draft', 180, 'Process', 400, 100, 50, [
                { id: 'rightport', offset: { x: 1, y: 0.5 } },
            ]),
            createNode('approvedDecision', 'Approved?', 280, 'Decision', 400, 120, 60),
            createNode('revise', 'Revise', 280, 'Process', 600, 100, 50, [
                { id: 'rightport', offset: { x: 1, y: 0.5 } },
            ]),
            createNode('copyedit', 'Copyedit', 400),
            createNode('proof', 'Proof', 500),
            createNode('finalrevise', 'Revise', 600),
            createNode('finalize', 'Finalize', 700),
            createNode('publish', 'Publish', 800, 'Terminator')
        ];
        var connectors = [
            createConnector('connector1', 'start', 'draft'),
            createConnector('connector2', 'draft', 'approvedDecision'),
            createConnector('connector3', 'approvedDecision', 'copyedit', 'Yes'),
            createConnector('connector4', 'approvedDecision', 'revise', 'No'),
            createConnector('connector5', 'revise', 'draft', undefined, 'rightport', 'rightport'),
            createConnector('connector6', 'copyedit', 'proof'),
            createConnector('connector7', 'proof', 'finalrevise'),
            createConnector('connector8', 'finalrevise', 'finalize'),
            createConnector('connector9', 'finalize', 'publish'),
        ];
        var diagram = new ej2_diagrams_1.Diagram({
            width: '100%',
            height: '700',
            nodes: nodes,
            connectors: connectors,
            selectionChange: selectionChange,
            historyChange: historyChange,
            diagramImporting: diagramImporting,
            diagramExporting: diagramExporting,
            dragEnter: function (args) {
                var obj = args.element;
                if (obj instanceof ej2_diagrams_1.Node) {
                    var objWidth = obj.width;
                    var objHeight = obj.height;
                    var ratio = 100 / obj.width;
                    obj.width = 100;
                    obj.height *= ratio;
                    obj.offsetX += (obj.width - objWidth) / 2;
                    obj.offsetY += (obj.height - objHeight) / 2;
                }
            },
            created: function () {
                diagram.fitToPage();
            }
        });
        diagram.appendTo('#diagram');
        var flowShapes = [
            { id: 'Process', shape: { type: 'Flow', shape: 'Process' } },
            { id: 'Decision', shape: { type: 'Flow', shape: 'Decision' } },
            { id: 'Document', shape: { type: 'Flow', shape: 'Document' } },
            { id: 'Terminator', shape: { type: 'Flow', shape: 'Terminator' } },
            { id: 'PredefinedProcess', shape: { type: 'Flow', shape: 'PreDefinedProcess' } },
            { id: 'Data', shape: { type: 'Flow', shape: 'Data' } },
            { id: 'DirectData', shape: { type: 'Flow', shape: 'DirectData' } },
            { id: 'InternalStorage', shape: { type: 'Flow', shape: 'InternalStorage' } },
            { id: 'ManualInput', shape: { type: 'Flow', shape: 'ManualInput' } },
            { id: 'ManualOperation', shape: { type: 'Flow', shape: 'ManualOperation' } },
        ];
        var basicShapes = [
            { id: 'Rectangle', shape: { type: 'Basic', shape: 'Rectangle' } },
            { id: 'Ellipse', shape: { type: 'Basic', shape: 'Ellipse' } },
            { id: 'Hexagon', shape: { type: 'Basic', shape: 'Hexagon' } },
            { id: 'Parallelogram', shape: { type: 'Basic', shape: 'Parallelogram' } },
            { id: 'Pentagon', shape: { type: 'Basic', shape: 'Pentagon' } },
            { id: 'Heptagon', shape: { type: 'Basic', shape: 'Heptagon' } },
            { id: 'Octagon', shape: { type: 'Basic', shape: 'Octagon' } },
            { id: 'Triangle', shape: { type: 'Basic', shape: 'Triangle' } },
            { id: 'Star', shape: { type: 'Basic', shape: 'Star' } },
            { id: 'Plus', shape: { type: 'Basic', shape: 'Plus' } },
        ];
        var paletteConnectors = [
            {
                id: 'Link1', type: 'Orthogonal',
                targetDecorator: { shape: 'Arrow', style: { strokeColor: '#757575', fill: '#757575' } },
            },
            {
                id: 'Link2', type: 'Orthogonal', sourcePoint: { x: 0, y: 0 }, targetPoint: { x: 60, y: 60 },
                targetDecorator: { shape: 'None' }
            },
            {
                id: 'Link3', type: 'Straight', sourcePoint: { x: 0, y: 0 }, targetPoint: { x: 60, y: 60 },
                targetDecorator: { shape: 'Arrow', style: { strokeColor: '#757575', fill: '#757575' } },
            },
            {
                id: 'Link4', type: 'Straight', sourcePoint: { x: 0, y: 0 }, targetPoint: { x: 60, y: 60 },
                targetDecorator: { shape: 'None' }
            },
            {
                id: 'Link5', type: 'Bezier', sourcePoint: { x: 0, y: 0 }, targetPoint: { x: 60, y: 60 },
                targetDecorator: { shape: 'None' }
            },
        ];
        var palettes = [
            {
                id: 'flowShapesPalette',
                expanded: true,
                symbols: flowShapes,
                title: 'Flow Shapes',
                iconCss: 'e-ddb-icons e-flow'
            },
            {
                id: 'basicShapesPalette',
                expanded: false,
                symbols: basicShapes,
                title: 'Basic Shapes',
                iconCss: 'e-ddb-icons e-basic'
            },
            {
                id: 'connectorsPalette',
                expanded: false,
                symbols: paletteConnectors,
                title: 'Connectors',
                iconCss: 'e-ddb-icons e-connector'
            },
        ];
        var palette = new ej2_diagrams_1.SymbolPalette({
            expandMode: 'Multiple',
            palettes: palettes,
            width: '100%',
            height: '700px',
            symbolHeight: 50,
            symbolWidth: 50,
            getSymbolInfo: function () {
                return {
                    fit: true
                };
            },
            getNodeDefaults: function (symbol) {
                symbol.style = { fill: '#357BD2', strokeColor: 'white' };
                symbol.width = 40;
                symbol.height = 40;
            },
            getConnectorDefaults: function (connector) {
                connector.sourcePoint = { x: 0, y: 0 };
                connector.targetPoint = { x: 60, y: 60 };
                connector.style = { strokeWidth: 1, strokeColor: '#757575' };
            }
        });
        palette.appendTo('#symbolpalette');
        var conTypeItems = [
            { text: 'Straight', iconCss: 'e-icons e-line' },
            { text: 'Orthogonal', iconCss: 'sf-icon-orthogonal' },
            { text: 'Bezier', iconCss: 'sf-icon-bezier' }
        ];
        var shapesItems = [
            { text: 'Rectangle', iconCss: 'e-rectangle e-icons' },
            { text: 'Ellipse', iconCss: ' e-circle e-icons' },
        ];
        var toolbarObj = new ej2_navigations_1.Toolbar({
            clicked: toolbarClick,
            created: function (args) {
                if (diagram !== undefined) {
                    var conTypeBtn = new ej2_splitbuttons_1.DropDownButton({
                        items: conTypeItems, iconCss: 'e-ddb-icons e-connector e-icons',
                        select: function (args) { onConnectorSelect(args); }
                    });
                    conTypeBtn.appendTo('#conTypeBtn');
                    var shapesBtn = new ej2_splitbuttons_1.DropDownButton({
                        items: shapesItems, iconCss: 'e-shapes e-icons',
                        select: function (args) { onShapesSelect(args); }
                    });
                    shapesBtn.appendTo('#shapesBtn');
                    refreshOverflow();
                }
            },
            items: toolbarItems(),
            overflowMode: 'Scrollable',
            width: '100%'
        });
        toolbarObj.appendTo('#toolbar');
        var toast = new ej2_notifications_1.Toast({
            showCloseButton: true,
            position: { X: "Right", Y: "Bottom" },
            timeOut: 0
        });
        toast.appendTo('#toast');
        function refreshOverflow() {
            setTimeout(function () {
                toolbarObj.refreshOverflow();
            }, 100);
        }
        function toolbarItems() {
            return [
                { prefixIcon: 'e-icons e-circle-add', tooltipText: 'New Diagram', id: 'New_Diagram' },
                { prefixIcon: 'e-icons e-import', tooltipText: 'Import Visio (.vsdx)', id: 'Import' },
                { prefixIcon: 'e-icons e-export', tooltipText: 'Export as Visio (.vsdx)', id: 'Export' },
                { type: 'Separator' },
                { tooltipText: 'Draw Connectors', template: '<button id="conTypeBtn" style="width:100%;"></button>', cssClass: 'tb-item-middle', id: 'Draw_con' },
                { tooltipText: 'Draw Shapes', template: '<button id="shapesBtn" style="width:100%;"></button>', cssClass: 'tb-item-middle', id: 'Draw_shapes' },
                { type: 'Separator' },
                { disabled: true, prefixIcon: 'e-cut e-icons', tooltipText: 'Cut', cssClass: 'tb-item-middle tb-item-lock-category', id: 'Cut' },
                { disabled: true, prefixIcon: 'e-copy e-icons', tooltipText: 'Copy', cssClass: 'tb-item-middle tb-item-lock-category', id: 'Copy' },
                { prefixIcon: 'e-icons e-paste', tooltipText: 'Paste', disabled: true, id: 'Paste' },
                { type: 'Separator' },
                { disabled: true, prefixIcon: 'e-icons e-undo tb-icons', tooltipText: 'Undo', cssClass: 'tb-item-start tb-item-undo', id: 'Undo' },
                { disabled: true, prefixIcon: 'e-icons e-redo tb-icons', tooltipText: 'Redo', cssClass: 'tb-item-end tb-item-redo', id: 'Redo' },
                { type: 'Separator' },
                { disabled: true, prefixIcon: 'e-trash e-icons', tooltipText: 'Delete', cssClass: 'tb-item-middle tb-item-lock-category', id: 'Delete' },
            ];
        }
        function toolbarClick(args) {
            var item = args.item.tooltipText;
            switch (item) {
                case 'Undo':
                    diagram.undo();
                    break;
                case 'Redo':
                    diagram.redo();
                    break;
                case 'Cut':
                    diagram.cut();
                    updateToolbarItems(["Paste"], true);
                    break;
                case 'Copy':
                    diagram.copy();
                    updateToolbarItems(["Paste"], true);
                    break;
                case 'Paste':
                    diagram.paste();
                    break;
                case 'Delete':
                    diagram.remove();
                    break;
                case 'New Diagram':
                    diagram.clear();
                    historyChange();
                    break;
                case 'Export as Visio (.vsdx)':
                    diagram.exportToVisio();
                    break;
                case 'Import Visio (.vsdx)':
                    document
                        .getElementsByClassName('e-file-select-wrap')[0]
                        .querySelector('button')
                        .click();
                    break;
            }
        }
        function selectionChange(args) {
            if (args.state === 'Changed') {
                var selectedItems = diagram.selectedItems.nodes;
                selectedItems = selectedItems.concat(diagram.selectedItems.connectors);
                if (selectedItems.length === 0) {
                    updateToolbarItems(['Cut', 'Copy', 'Delete'], false);
                }
                if (selectedItems.length === 1) {
                    updateToolbarItems(['Cut', 'Copy', 'Delete'], true);
                }
                if (selectedItems.length > 1) {
                    updateToolbarItems(['Cut', 'Copy', 'Delete'], true);
                }
            }
        }
        function historyChange() {
            updateToolbarItems(['Undo'], diagram.historyManager.undoStack.length !== 0);
            updateToolbarItems(['Redo'], diagram.historyManager.redoStack.length !== 0);
        }
        function diagramImporting(args) {
            toast.timeOut = 0;
            toast.showCloseButton = false;
            if (args.status === "started") {
                updateToolbarItems(['Export', 'Import'], false);
                toast.hide();
                toast.timeOut = 1000;
                toast.title = 'Importing Diagram';
                toast.content = 'The Visio diagram is being imported. Please wait...';
                toast.cssClass = 'e-toast-info';
                toast.show();
            }
            else if (args.status === "completed") {
                toast.showCloseButton = true;
                toast.timeOut = 3000;
                toast.title = 'Import Complete';
                toast.content = 'The Visio diagram has been imported successfully.';
                toast.cssClass = 'e-toast-success';
                toast.show();
                updateToolbarItems(['Export', 'Import'], true);
            }
            else if (args.status === "failed") {
                toast.showCloseButton = true;
                toast.timeOut = 3000;
                toast.title = 'Import Failed';
                toast.content = 'There was an error importing the Visio diagram.';
                toast.cssClass = 'e-toast-danger';
                toast.show();
                updateToolbarItems(['Export', 'Import'], true);
            }
        }
        function diagramExporting(args) {
            toast.timeOut = 0;
            toast.showCloseButton = false;
            if (args.status === "started") {
                updateToolbarItems(['Export', 'Import'], false);
                toast.hide();
                toast.timeOut = 1000;
                toast.title = 'Exporting Diagram';
                toast.content = 'The diagram is being exported to Visio format. Please wait...';
                toast.cssClass = 'e-toast-info';
                toast.show();
            }
            else if (args.status === "completed") {
                toast.showCloseButton = true;
                toast.timeOut = 3000;
                toast.title = 'Export Complete';
                toast.content = 'The diagram has been exported to Visio format successfully.';
                toast.cssClass = 'e-toast-success';
                toast.show();
                updateToolbarItems(['Export', 'Import'], true);
            }
            else if (args.status === "failed") {
                toast.showCloseButton = true;
                toast.timeOut = 3000;
                toast.title = 'Export Failed';
                toast.content = 'There was an error exporting the diagram to Visio format.';
                toast.cssClass = 'e-toast-danger';
                toast.show();
                updateToolbarItems(['Export', 'Import'], true);
            }
        }
        var uploadObject = new ej2_inputs_1.Uploader({
            asyncSettings: {
                saveUrl: 'https://ej2services.syncfusion.com/js/release/api/FileUploader/Save',
                removeUrl: 'https://ej2services.syncfusion.com/js/release/api/FileUploader/Remove'
            }, success: onUploadSuccess, showFileList: false, multiple: false, allowedExtensions: '.vsdx'
        });
        uploadObject.appendTo('#fileupload');
        function onConnectorSelect(args) {
            diagram.clearSelection();
            diagram.drawingObject = { type: args.item.text };
            diagram.tool = ej2_diagrams_1.DiagramTools.DrawOnce;
            diagram.dataBind();
        }
        function onShapesSelect(args) {
            diagram.clearSelection();
            diagram.drawingObject = {
                shape: { type: 'Basic', shape: args.item.text },
                style: { fill: '#357BD2', strokeColor: 'white' }
            };
            diagram.tool = ej2_diagrams_1.DiagramTools.DrawOnce;
            diagram.dataBind();
        }
        function onUploadSuccess(args) {
            return __awaiter(this, void 0, void 0, function () {
                var fileObj, rawFile;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            fileObj = args.file;
                            rawFile = fileObj.rawFile;
                            return [4, diagram.importFromVisio(rawFile)];
                        case 1:
                            _a.sent();
                            diagram.width = '100%';
                            diagram.height = '700px';
                            uploadObject.clearAll();
                            return [2];
                    }
                });
            });
        }
        function updateToolbarItems(itemIds, isEnabled) {
            itemIds.forEach(function (itemId) {
                toolbarObj.enableItems(document.getElementById(itemId).parentElement, isEnabled);
            });
        }
        (0, diagram_common_1.addEvents)();
    };
});
