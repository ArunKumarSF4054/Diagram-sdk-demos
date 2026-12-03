"use strict";
var __extends = (this && this.__extends) || (function () {
    var extendStatics = function (d, b) {
        extendStatics = Object.setPrototypeOf ||
            ({ __proto__: [] } instanceof Array && function (d, b) { d.__proto__ = b; }) ||
            function (d, b) { for (var p in b) if (Object.prototype.hasOwnProperty.call(b, p)) d[p] = b[p]; };
        return extendStatics(d, b);
    };
    return function (d, b) {
        if (typeof b !== "function" && b !== null)
            throw new TypeError("Class extends value " + String(b) + " is not a constructor or null");
        extendStatics(d, b);
        function __() { this.constructor = d; }
        d.prototype = b === null ? Object.create(b) : (__.prototype = b.prototype, new __());
    };
})();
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
Object.defineProperty(exports, "__esModule", { value: true });
exports.PurchaseApprovalWorkflow = void 0;
var React = require("react");
var ej2_react_diagrams_1 = require("@syncfusion/ej2-react-diagrams");
var sample_base_1 = require("../common/sample-base");
var money = new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency: 'USD',
    maximumFractionDigits: 0
});
var statusLabels = {
    draft: 'Draft', waiting: 'Waiting', active: 'Action required',
    approved: 'Approved', completed: 'Completed', rejected: 'Rejected'
};
var connectorIds = [
    'request-budget', 'budget-manager', 'manager-purchase',
    'purchase-result', 'manager-result', 'budget-result'
];
var connectorStyle = { strokeColor: '#94a3b8', strokeWidth: 1.6 };
function nodeInfo(type, title) {
    return {
        type: type,
        title: title,
        status: type === 'request' ? 'draft' : 'waiting',
        statusText: type === 'request' ? 'Draft' : 'Waiting',
        primaryLabel: '', primaryValue: '', secondaryLabel: '',
        secondaryValue: '', message: ''
    };
}
function createNode(id, x, y, type, title) {
    return {
        id: id,
        offsetX: x, offsetY: y, width: 160,
        height: type === 'result' ? 140 : 135,
        shape: { type: 'HTML' },
        style: { fill: 'transparent', strokeColor: 'transparent' },
        addInfo: nodeInfo(type, title),
        ports: [
            { id: "".concat(id, "-left"), offset: { x: 0, y: 0.5 }, visibility: ej2_react_diagrams_1.PortVisibility.Hidden },
            { id: "".concat(id, "-right"), offset: { x: 1, y: 0.5 }, visibility: ej2_react_diagrams_1.PortVisibility.Hidden },
            { id: "".concat(id, "-top"), offset: { x: 0.5, y: 0 }, visibility: ej2_react_diagrams_1.PortVisibility.Hidden },
            { id: "".concat(id, "-bottom"), offset: { x: 0.5, y: 1 }, visibility: ej2_react_diagrams_1.PortVisibility.Hidden }
        ],
        annotations: [{
                id: "".concat(id, "-status"), annotationType: 'Template', content: '',
                offset: { x: 0.5, y: -0.11 }, width: 85, height: 26,
                addInfo: {
                    text: type === 'request' ? 'Draft' : 'Waiting',
                    status: type === 'request' ? 'draft' : 'waiting'
                }
            }]
    };
}
function createConnector(id, sourceID, targetID, sourcePortID, targetPortID) {
    if (sourcePortID === void 0) { sourcePortID = "".concat(sourceID, "-right"); }
    if (targetPortID === void 0) { targetPortID = "".concat(targetID, "-left"); }
    return {
        id: id,
        sourceID: sourceID,
        targetID: targetID,
        sourcePortID: sourcePortID,
        targetPortID: targetPortID,
        type: 'Orthogonal', cornerRadius: 12,
        constraints: ej2_react_diagrams_1.ConnectorConstraints.Default & ~ej2_react_diagrams_1.ConnectorConstraints.Select,
        style: __assign({}, connectorStyle),
        targetDecorator: {
            shape: 'Arrow', width: 9, height: 9,
            style: { fill: '#94a3b8', strokeColor: '#94a3b8' }
        }
    };
}
var nodes = (function () {
    var nodeList = [
        createNode('request', 100, 100, 'request', 'Equipment request'),
        createNode('manager', 100, 300, 'manager', 'Manager review'),
        createNode('budget', 300, 100, 'budget', 'Budget check'),
        createNode('purchase', 300, 300, 'purchase', 'Purchase order'),
        createNode('result', 510, 200, 'result', 'Request outcome')
    ];
    // Initialize with default data so templates render properly on first load
    nodeList[0].addInfo = {
        type: 'request', title: 'Equipment request', status: 'draft', statusText: 'Draft',
        primaryLabel: 'Item', primaryValue: 'Ergonomic monitors',
        secondaryLabel: 'Total', secondaryValue: '$2,520', message: '6 × $420'
    };
    nodeList[1].addInfo = {
        type: 'manager', title: 'Manager review', status: 'waiting', statusText: 'Waiting',
        primaryLabel: 'Requested by', primaryValue: 'Maya Chen',
        secondaryLabel: 'Amount', secondaryValue: '$2,520', message: 'Replace outdated design-team displays'
    };
    nodeList[2].addInfo = {
        type: 'budget', title: 'Budget check', status: 'waiting', statusText: 'Waiting',
        primaryLabel: 'Available', primaryValue: '$5,000',
        secondaryLabel: 'Requested', secondaryValue: '$2,520', message: 'Within available budget'
    };
    nodeList[3].addInfo = {
        type: 'purchase', title: 'Purchase order', status: 'waiting', statusText: 'Waiting',
        primaryLabel: 'Quantity', primaryValue: '6',
        secondaryLabel: 'Order value', secondaryValue: '$2,520', message: 'Created after all approvals'
    };
    nodeList[4].addInfo = {
        type: 'result', title: 'Request outcome', status: 'waiting', statusText: 'Waiting',
        primaryLabel: 'Outcome', primaryValue: 'Pending',
        secondaryLabel: '', secondaryValue: '', message: 'Waiting for workflow completion'
    };
    return nodeList;
})();
var connectors = [
    createConnector('request-budget', 'request', 'budget', 'request-right', 'budget-left'),
    createConnector('budget-manager', 'budget', 'manager', 'budget-bottom', 'manager-left'),
    createConnector('manager-purchase', 'manager', 'purchase', 'manager-right', 'purchase-left'),
    createConnector('purchase-result', 'purchase', 'result'),
    createConnector('manager-result', 'manager', 'result', 'manager-bottom', 'result-bottom'),
    createConnector('budget-result', 'budget', 'result', 'budget-right', 'result-left')
];
var managerHandles = [
    { name: 'approve', side: 'Bottom', offset: 0.32, size: 36, margin: { bottom: 13 }, visible: false, tooltip: { content: 'Approve request' }, disableConnectors: true },
    { name: 'reject', side: 'Bottom', offset: 0.68, size: 36, margin: { bottom: 13 }, visible: false, tooltip: { content: 'Reject request' }, disableConnectors: true }
];
var SAMPLE_CSS = "\n.approval-sample { width:100%; height:560px; border:1px solid #e2e8f0; border-radius:12px; overflow:hidden; background:#f8fafc; }\n.approval-sample .approval-layout { display:grid; grid-template-columns:minmax(0,1fr) 220px; height:100%; }\n.approval-sample .diagram-pane { min-width:0; background:#f8fafc; }\n.approval-sample #diagram { width:100%; height:100%; }\n.approval-sample .properties { padding:14px; overflow:auto; border-left:1px solid #e2e8f0; background:#fff; color:#1e293b; }\n.approval-sample .properties h3 { margin:0 0 4px; font-size:17px; }\n.approval-sample .properties .intro { margin:0 0 14px; color:#64748b; font-size:10px; line-height:1.4; }\n.approval-sample .field { display:block; margin-top:10px; }\n.approval-sample .field span { display:block; margin-bottom:4px; color:#475569; font-size:10px; font-weight:650; }\n.approval-sample .field input,.approval-sample .field textarea { box-sizing:border-box; width:100%; border:1px solid #cbd5e1; border-radius:8px; padding:8px 9px; color:#1e293b; background:#fff; font:inherit; font-size:11px; font-weight:400; }\n.approval-sample .field textarea { min-height:56px; resize:vertical; }\n.approval-sample .field input:disabled,.approval-sample .field textarea:disabled { color:#64748b; background:#f1f5f9; }\n.approval-sample .field-row { display:grid; grid-template-columns:1fr 1fr; gap:8px; }\n.approval-sample .actions { display:grid; grid-template-columns:1fr auto; gap:7px; margin-top:13px; }\n.approval-sample .actions button { min-height:36px; border-radius:8px; padding:8px 11px; cursor:pointer; font-size:11px; font-weight:700; }\n.approval-sample .actions .primary { border:0; color:#fff; background:#4f46e5; }\n.approval-sample .actions .secondary { border:1px solid #cbd5e1; color:#334155; background:#fff; }\n.approval-sample .actions button:disabled { cursor:default; opacity:.55; }\n.approval-sample .validation { margin-top:10px; padding:8px; border-radius:7px; color:#991b1b; background:#fef2f2; font-size:10px; line-height:1.4; }\n.approval-sample .workflow-message { margin-top:12px; padding:9px; border-radius:8px; color:#475569; background:#f1f5f9; font-size:10px; line-height:1.45; }\n.approval-sample .node-card { box-sizing:border-box; width:100%; height:100%; padding:11px 12px; overflow:hidden; border:1px solid #dbe3ec; border-radius:13px; color:#1e293b; background:#fff; box-shadow:0 7px 20px rgba(15,23,42,.07); text-align:left; }\n.approval-sample .node-card.state-active { border-color:#818cf8; box-shadow:0 7px 22px rgba(79,70,229,.15); }\n.approval-sample .node-card.state-approved,.approval-sample .node-card.state-completed { border-color:#a7f3d0; }\n.approval-sample .node-card.state-rejected { border-color:#fecaca; }\n.approval-sample .node-kicker { color:#64748b; font-size:8px; font-weight:750; text-transform:uppercase; letter-spacing:.07em; }\n.approval-sample .node-title { margin-top:3px; font-size:12px; font-weight:750; }\n.approval-sample .node-metrics { display:grid; grid-template-columns:1fr 1fr; gap:6px; margin-top:9px; }\n.approval-sample .node-metrics span { min-width:0; padding:7px; border-radius:7px; background:#f8fafc; }\n.approval-sample .node-metrics small,.approval-sample .node-metrics b { display:block; overflow:hidden; text-overflow:ellipsis; white-space:nowrap; }\n.approval-sample .node-metrics small { color:#94a3b8; font-size:8px; }\n.approval-sample .node-metrics b { margin-top:2px; font-size:10px; }\n.approval-sample .node-message { margin-top:7px; overflow:hidden; color:#64748b; font-size:8.5px; line-height:1.35; display:-webkit-box; -webkit-box-orient:vertical; -webkit-line-clamp:2; }\n.approval-sample .type-result { display:grid; align-content:center; text-align:center; }\n.approval-sample .type-result .node-metrics { grid-template-columns:1fr; margin-top:7px; }\n.approval-sample .type-result .node-metrics span:nth-child(2) { display:none; }\n.approval-sample .node-note { display:inline-flex; align-items:center; justify-content:center; min-width:92px; height:22px; padding:0 8px; border:1px solid #dbe3ec; border-radius:99px; color:#64748b; background:#fff; box-shadow:0 2px 7px rgba(15,23,42,.06); font-size:8px; font-weight:700; }\n.approval-sample .node-note.state-active { color:#4338ca; border-color:#c7d2fe; background:#eef2ff; }\n.approval-sample .node-note.state-approved,.approval-sample .node-note.state-completed { color:#047857; border-color:#a7f3d0; background:#ecfdf5; }\n.approval-sample .node-note.state-rejected { color:#b91c1c; border-color:#fecaca; background:#fef2f2; }\n.approval-sample .user-action { display:grid; place-items:center; width:100%; height:100%; border:2px solid #fff; border-radius:50%; color:#fff; box-shadow:0 4px 12px rgba(15,23,42,.2); font-size:17px; font-weight:800; cursor:pointer; }\n.approval-sample .action-approve { background:#059669; }\n.approval-sample .action-reject { background:#dc2626; }\n.approval-sample .e-diagram-endpoint-handle.e-disabled,.approval-sample .e-diagram-bezier-control-handle.e-disabled,.approval-sample .e-diagram-resize-handle.e-disabled { opacity:0; }\n@media (max-width:850px) { .approval-sample .approval-layout { grid-template-columns:1fr; grid-template-rows:420px auto; } .approval-sample { height:auto; } .approval-sample .properties { border-top:1px solid #e2e8f0; border-left:0; } }\n";
var PurchaseApprovalWorkflow = /** @class */ (function (_super) {
    __extends(PurchaseApprovalWorkflow, _super);
    function PurchaseApprovalWorkflow() {
        var _this = _super !== null && _super.apply(this, arguments) || this;
        _this.stage = 'draft';
        _this.runToken = 0;
        _this.actionLocked = false;
        _this.request = {
            item: 'Ergonomic monitors', requester: 'Maya Chen',
            reason: 'Replace outdated design-team displays', quantity: 6,
            unitPrice: 420, budget: 5000
        };
        _this.updateManagerHandles = function () {
            var _a, _b;
            var selected = (_a = _this.diagramInstance.selectedItems.nodes) === null || _a === void 0 ? void 0 : _a[0];
            var show = (selected === null || selected === void 0 ? void 0 : selected.id) === 'manager' && _this.stage === 'manager' && !_this.actionLocked;
            (_b = _this.diagramInstance.selectedItems.userHandles) === null || _b === void 0 ? void 0 : _b.forEach(function (handle) { handle.visible = show; });
            _this.diagramInstance.dataBind();
        };
        _this.submitRequest = function () { return __awaiter(_this, void 0, void 0, function () {
            var errors, token;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0:
                        errors = this.validateRequest();
                        this.showValidation(errors);
                        if (errors.length)
                            return [2 /*return*/];
                        this.clearPendingWork();
                        this.setInputsDisabled(true);
                        this.setStatus('request', 'approved', 'Submitted');
                        this.setConnector('request-budget', 'active');
                        this.setStatus('budget', 'active', 'Checking budget');
                        this.byId('submitRequest').disabled = true;
                        this.byId('resetWorkflow').disabled = false;
                        this.byId('workflowMessage').textContent = 'Checking the available budget before requesting manager approval…';
                        token = ++this.runToken;
                        return [4 /*yield*/, this.delay(700, token)];
                    case 1:
                        if (!(_a.sent()))
                            return [2 /*return*/];
                        if (this.total() > this.request.budget) {
                            this.stage = 'rejected';
                            this.rejectionReason = 'budget';
                            this.setStatus('budget', 'rejected', 'Insufficient budget');
                            this.setConnector('request-budget', 'rejected');
                            this.setConnector('budget-result', 'rejected');
                            this.setStatus('result', 'rejected');
                            this.refreshAllContent();
                            this.diagramInstance.select([this.getNode('result')]);
                            this.byId('workflowMessage').textContent = 'Request rejected because the purchase exceeds the available budget.';
                            return [2 /*return*/];
                        }
                        this.stage = 'manager';
                        this.setStatus('budget', 'approved', 'Budget approved');
                        this.setConnector('request-budget', 'completed');
                        this.setConnector('budget-manager', 'active');
                        this.setStatus('manager', 'active', 'Decision required');
                        this.diagramInstance.select([this.getNode('manager')]);
                        this.updateManagerHandles();
                        this.byId('workflowMessage').textContent = 'Budget approved. Manager decision required. Use Approve or Reject below the Manager Review node.';
                        return [2 /*return*/];
                }
            });
        }); };
        _this.approveRequest = function () { return __awaiter(_this, void 0, void 0, function () {
            var token;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0:
                        token = ++this.runToken;
                        this.setStatus('manager', 'approved');
                        this.setConnector('budget-manager', 'completed');
                        this.setConnector('manager-purchase', 'active');
                        this.stage = 'purchase';
                        this.setStatus('purchase', 'active', 'Creating order');
                        this.byId('workflowMessage').textContent = 'Budget approved. Creating the purchase order…';
                        return [4 /*yield*/, this.delay(800, token)];
                    case 1:
                        if (!(_a.sent()))
                            return [2 /*return*/];
                        this.setStatus('purchase', 'completed', 'Order created');
                        this.setConnector('manager-purchase', 'completed');
                        this.setConnector('purchase-result', 'completed');
                        this.stage = 'completed';
                        this.setStatus('result', 'completed', 'Successful');
                        this.refreshAllContent();
                        this.diagramInstance.select([this.getNode('result')]);
                        this.byId('workflowMessage').textContent = 'Purchase approved and the order was created successfully.';
                        this.actionLocked = false;
                        return [2 /*return*/];
                }
            });
        }); };
        _this.resetWorkflow = function () {
            _this.clearPendingWork();
            _this.stage = 'draft';
            _this.rejectionReason = undefined;
            _this.setInputsDisabled(false);
            _this.showValidation([]);
            ['request', 'manager', 'budget', 'purchase', 'result'].forEach(function (id) { return _this.setStatus(id, id === 'request' ? 'draft' : 'waiting'); });
            connectorIds.forEach(function (id) { return _this.setConnector(id, 'default'); });
            _this.refreshAllContent();
            _this.diagramInstance.select([_this.getNode('request')]);
            _this.updateManagerHandles();
            _this.byId('submitRequest').disabled = false;
            _this.byId('resetWorkflow').disabled = true;
            _this.byId('workflowMessage').textContent = 'Enter the request details, then submit it for manager approval.';
        };
        _this.readForm = function () {
            _this.request.item = _this.byId('propertyItem').value;
            _this.request.requester = _this.byId('propertyRequester').value;
            _this.request.reason = _this.byId('propertyReason').value;
            _this.request.quantity = Number(_this.byId('propertyQuantity').value);
            _this.request.unitPrice = Number(_this.byId('propertyUnitPrice').value);
            _this.showValidation([]);
            _this.refreshAllContent();
        };
        _this.onCreated = function () {
            _this.diagramInstance.zoomTo({ zoomFactor: 0.45 });
            _this.diagramInstance.fitToPage();
            _this.refreshAllContent();
            _this.resetWorkflow();
        };
        _this.onUserHandleMouseDown = function (args) {
            var _a;
            _this.handleManagerDecision(((_a = args.element) === null || _a === void 0 ? void 0 : _a.name) || '');
        };
        return _this;
    }
    PurchaseApprovalWorkflow.prototype.componentWillUnmount = function () {
        this.clearPendingWork();
    };
    PurchaseApprovalWorkflow.prototype.byId = function (id) {
        return document.getElementById(id);
    };
    PurchaseApprovalWorkflow.prototype.total = function () {
        return this.request.quantity * this.request.unitPrice;
    };
    PurchaseApprovalWorkflow.prototype.getNode = function (id) {
        return this.diagramInstance.getObject(id);
    };
    PurchaseApprovalWorkflow.prototype.setNode = function (id, changes) {
        var node = this.getNode(id);
        node.addInfo = __assign(__assign({}, node.addInfo), changes);
        this.diagramInstance.refreshTemplate(node);
    };
    PurchaseApprovalWorkflow.prototype.setStatus = function (id, status, text) {
        if (text === void 0) { text = statusLabels[status]; }
        var node = this.getNode(id);
        this.setNode(id, { status: status, statusText: text });
        var note = node.annotations[0];
        note.addInfo = { text: text, status: status };
        this.diagramInstance.refreshTemplate(note, node);
    };
    PurchaseApprovalWorkflow.prototype.setConnector = function (id, status) {
        var connector = this.diagramInstance.getObject(id);
        var color = status === 'active' ? '#4f46e5' : status === 'completed' ? '#059669' : status === 'rejected' ? '#dc2626' : '#94a3b8';
        connector.style = { strokeColor: color, strokeWidth: status === 'default' ? 1.6 : 2.2 };
        if (connector.targetDecorator && connector.targetDecorator.style) {
            connector.targetDecorator.style.fill = color;
            connector.targetDecorator.style.strokeColor = color;
        }
        this.diagramInstance.dataBind();
    };
    PurchaseApprovalWorkflow.prototype.refreshAllContent = function () {
        var amount = this.total();
        this.setNode('request', { primaryLabel: 'Item', primaryValue: this.request.item, secondaryLabel: 'Total', secondaryValue: money.format(amount), message: "".concat(this.request.quantity, " \u00D7 ").concat(money.format(this.request.unitPrice)) });
        this.setNode('manager', { primaryLabel: 'Requested by', primaryValue: this.request.requester, secondaryLabel: 'Amount', secondaryValue: money.format(amount), message: this.request.reason });
        this.setNode('budget', { primaryLabel: 'Available', primaryValue: money.format(this.request.budget), secondaryLabel: 'Requested', secondaryValue: money.format(amount), message: amount <= this.request.budget ? 'Within available budget' : 'Budget limit exceeded' });
        this.setNode('purchase', { primaryLabel: 'Quantity', primaryValue: String(this.request.quantity), secondaryLabel: 'Order value', secondaryValue: money.format(amount), message: 'Created after all approvals' });
        this.setNode('result', {
            primaryLabel: 'Outcome',
            primaryValue: this.stage === 'completed' ? 'Purchase successful' : this.stage === 'rejected' ? 'Purchase rejected' : 'Pending',
            secondaryLabel: '', secondaryValue: '',
            message: this.stage === 'completed' ? "".concat(this.request.quantity, " items approved for ").concat(money.format(amount)) : this.rejectionReason === 'budget' ? 'The request exceeds the available budget' : this.rejectionReason === 'manager' ? 'The request was declined by the manager' : 'Waiting for workflow completion'
        });
    };
    PurchaseApprovalWorkflow.prototype.validateRequest = function () {
        var errors = [];
        if (!this.request.item.trim())
            errors.push('Enter an equipment name.');
        if (!this.request.requester.trim())
            errors.push('Enter a requester name.');
        if (!this.request.reason.trim())
            errors.push('Enter a business reason.');
        if (!Number.isFinite(this.request.quantity) || this.request.quantity < 1)
            errors.push('Quantity must be at least 1.');
        if (!Number.isFinite(this.request.unitPrice) || this.request.unitPrice <= 0)
            errors.push('Unit price must be greater than 0.');
        return errors;
    };
    PurchaseApprovalWorkflow.prototype.showValidation = function (errors) {
        var box = this.byId('validationMessage');
        box.hidden = errors.length === 0;
        box.textContent = errors.join(' ');
    };
    PurchaseApprovalWorkflow.prototype.clearPendingWork = function () {
        this.runToken++;
        if (this.pendingTimer !== undefined) {
            window.clearTimeout(this.pendingTimer);
            this.pendingTimer = undefined;
        }
        this.actionLocked = false;
    };
    PurchaseApprovalWorkflow.prototype.delay = function (ms, token) {
        var _this = this;
        return new Promise(function (resolve) {
            _this.pendingTimer = window.setTimeout(function () {
                _this.pendingTimer = undefined;
                resolve(token === _this.runToken);
            }, ms);
        });
    };
    PurchaseApprovalWorkflow.prototype.setInputsDisabled = function (disabled) {
        var _this = this;
        ['propertyItem', 'propertyRequester', 'propertyReason', 'propertyQuantity', 'propertyUnitPrice'].forEach(function (id) {
            _this.byId(id).disabled = disabled;
        });
    };
    PurchaseApprovalWorkflow.prototype.handleManagerDecision = function (action) {
        if (this.stage !== 'manager' || this.actionLocked)
            return;
        this.actionLocked = true;
        this.updateManagerHandles();
        if (action === 'approve')
            void this.approveRequest();
        if (action === 'reject')
            this.rejectRequest();
    };
    PurchaseApprovalWorkflow.prototype.rejectRequest = function () {
        this.clearPendingWork();
        this.stage = 'rejected';
        this.rejectionReason = 'manager';
        this.setStatus('manager', 'rejected', 'Declined');
        this.setConnector('budget-manager', 'completed');
        this.setConnector('manager-result', 'rejected');
        this.setStatus('result', 'rejected');
        this.refreshAllContent();
        this.diagramInstance.select([this.getNode('result')]);
        this.byId('workflowMessage').textContent = 'The manager declined the request. No budget check or purchase order was created.';
    };
    PurchaseApprovalWorkflow.prototype.render = function () {
        var _this = this;
        return (React.createElement("div", { className: "control-pane" },
            React.createElement("style", null, SAMPLE_CSS),
            React.createElement("script", { id: "node-template", type: "text/x-template" }, "<div class=\"node-card type-${addInfo.type} state-${addInfo.status}\">\n                        <div class=\"node-kicker\">${addInfo.type}</div>\n                        <div class=\"node-title\">${addInfo.title}</div>\n                        <div class=\"node-metrics\">\n                            <span><small>${addInfo.primaryLabel}</small><b>${addInfo.primaryValue}</b></span>\n                            <span><small>${addInfo.secondaryLabel}</small><b>${addInfo.secondaryValue}</b></span>\n                        </div>\n                        <div class=\"node-message\">${addInfo.message}</div>\n                    </div>"),
            React.createElement("script", { id: "annotation-template", type: "text/x-template" }, "<div class=\"node-note state-${addInfo.status}\">${addInfo.text}</div>"),
            React.createElement("script", { id: "user-handle-template", type: "text/x-template" }, "<div class=\"user-action action-${name}\" title=\"${if(name === 'approve')}Approve request${else}Reject request${/if}\">\n                        <svg width=\"20\" height=\"20\" viewBox=\"0 0 20 20\" aria-hidden=\"true\" focusable=\"false\">\n                            ${if(name === 'approve')}<path d=\"M4 10.5l3.5 3.5L16 5.5\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></path>${else}<path d=\"M5.5 5.5l9 9M14.5 5.5l-9 9\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.2\" stroke-linecap=\"round\"></path>${/if}\n                        </svg>\n                    </div>"),
            React.createElement("div", { className: "control-section" },
                React.createElement("div", { className: "approval-sample" },
                    React.createElement("div", { className: "approval-layout" },
                        React.createElement("div", { className: "diagram-pane" },
                            React.createElement(ej2_react_diagrams_1.DiagramComponent, { id: "diagram", ref: function (diagram) { return (_this.diagramInstance = diagram); }, width: "100%", height: "100%", nodes: nodes, connectors: connectors, nodeTemplate: "#node-template", annotationTemplate: "#annotation-template", userHandleTemplate: "#user-handle-template", selectedItems: { userHandles: managerHandles }, tool: ej2_react_diagrams_1.DiagramTools.SingleSelect | ej2_react_diagrams_1.DiagramTools.ZoomPan, snapSettings: { gridType: 'Dots' }, created: this.onCreated, selectionChange: function () { return window.setTimeout(_this.updateManagerHandles, 0); }, getNodeDefaults: function (node) {
                                    node.constraints = ej2_react_diagrams_1.NodeConstraints.Default & ~(ej2_react_diagrams_1.NodeConstraints.Resize | ej2_react_diagrams_1.NodeConstraints.Rotate | ej2_react_diagrams_1.NodeConstraints.Drag);
                                    return node;
                                }, onUserHandleMouseDown: this.onUserHandleMouseDown })),
                        React.createElement("aside", { className: "properties", "aria-label": "Purchase request details" },
                            React.createElement("h3", null, "Purchase request"),
                            React.createElement("p", { className: "intro" }, "Submit a valid equipment request. The budget is checked first, then the workflow pauses at Manager Review for approval."),
                            React.createElement("label", { className: "field" },
                                React.createElement("span", null, "Equipment"),
                                React.createElement("input", { id: "propertyItem", defaultValue: "Ergonomic monitors", onInput: this.readForm })),
                            React.createElement("label", { className: "field" },
                                React.createElement("span", null, "Requester"),
                                React.createElement("input", { id: "propertyRequester", defaultValue: "Maya Chen", onInput: this.readForm })),
                            React.createElement("label", { className: "field" },
                                React.createElement("span", null, "Business reason"),
                                React.createElement("textarea", { id: "propertyReason", defaultValue: "Replace outdated design-team displays", onInput: this.readForm })),
                            React.createElement("div", { className: "field-row" },
                                React.createElement("label", { className: "field" },
                                    React.createElement("span", null, "Quantity"),
                                    React.createElement("input", { id: "propertyQuantity", type: "number", min: "1", defaultValue: "6", onInput: this.readForm })),
                                React.createElement("label", { className: "field" },
                                    React.createElement("span", null, "Unit price"),
                                    React.createElement("input", { id: "propertyUnitPrice", type: "number", min: "1", defaultValue: "420", onInput: this.readForm }))),
                            React.createElement("div", { id: "validationMessage", className: "validation", hidden: true }),
                            React.createElement("div", { className: "actions" },
                                React.createElement("button", { id: "submitRequest", className: "primary", onClick: this.submitRequest }, "Submit request"),
                                React.createElement("button", { id: "resetWorkflow", className: "secondary", onClick: this.resetWorkflow, disabled: true }, "Reset")),
                            React.createElement("div", { id: "workflowMessage", className: "workflow-message" }, "Enter the request details, then submit it for manager approval."))))),
            React.createElement("div", { id: "action-description" },
                React.createElement("p", null,
                    "This sample demonstrates an equipment purchase approval workflow using the ",
                    React.createElement("a", { href: "https://www.syncfusion.com/react-components/react-diagram", target: "_blank" }, "React Diagram"),
                    ". It visualizes the end-to-end process, from request submission and budget validation to manager approval, purchase order creation, and final outcome tracking.")),
            React.createElement("div", { id: "description" },
                React.createElement("p", null,
                    "This sample showcases an interactive equipment purchase approval workflow using the ",
                    React.createElement("a", { href: "https://www.syncfusion.com/react-components/react-diagram", target: "_blank" }, "React Diagram"),
                    ". HTML nodes display purchase details for each stage, while connectors represent the workflow path and annotation templates display the current status of each stage. The ",
                    React.createElement("code", null, "refreshTemplate"),
                    " API updates the node and annotation templates at runtime."),
                React.createElement("p", null,
                    "The workflow validates the equipment name, requester, business reason, quantity, and unit price before allowing a request to be submitted. When the user clicks the ",
                    React.createElement("b", null, "Submit Request"),
                    " button, the workflow first checks the available budget. If the request is within the available budget, the workflow pauses at ",
                    React.createElement("b", null, "Manager Review"),
                    " and displays ",
                    React.createElement("b", null, "Approve"),
                    " and ",
                    React.createElement("b", null, "Reject"),
                    " handles on the selected manager node. Approval creates a purchase order and moves the request toward completion, while rejection or an insufficient budget follows the red path to a rejected outcome. The ",
                    React.createElement("b", null, "Reset"),
                    " option clears the workflow and prepares it for a new request."))));
    };
    return PurchaseApprovalWorkflow;
}(sample_base_1.SampleBase));
exports.PurchaseApprovalWorkflow = PurchaseApprovalWorkflow;
