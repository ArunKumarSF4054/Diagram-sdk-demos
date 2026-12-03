"use strict";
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
var React = require("react");
var ej2_react_diagrams_1 = require("@syncfusion/ej2-react-diagrams");
var sample_base_1 = require("../common/sample-base");
var money = new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency: 'USD',
    maximumFractionDigits: 0
});
var statusLabels = {
    draft: 'Draft',
    waiting: 'Waiting',
    active: 'Action required',
    approved: 'Approved',
    completed: 'Completed',
    rejected: 'Rejected'
};
var connectorIds = [
    'request-budget',
    'budget-manager',
    'manager-purchase',
    'purchase-result',
    'manager-result',
    'budget-result'
];
var connectorStyle = { strokeColor: '#94a3b8', strokeWidth: 1.6 };
function nodeInfo(type, title) {
    return {
        type: type,
        title: title,
        status: type === 'request' ? 'draft' : 'waiting',
        statusText: type === 'request' ? 'Draft' : 'Waiting',
        primaryLabel: '',
        primaryValue: '',
        secondaryLabel: '',
        secondaryValue: '',
        message: ''
    };
}
function createNode(id, x, y, type, title) {
    return {
        id: id,
        offsetX: x,
        offsetY: y,
        width: 160,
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
                id: "".concat(id, "-status"),
                annotationType: 'Template',
                content: '',
                offset: { x: 0.5, y: -0.11 },
                width: 85,
                height: 26,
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
        type: 'Orthogonal',
        cornerRadius: 12,
        constraints: ej2_react_diagrams_1.ConnectorConstraints.Default & ~ej2_react_diagrams_1.ConnectorConstraints.Select,
        style: __assign({}, connectorStyle),
        targetDecorator: {
            shape: 'Arrow',
            width: 9,
            height: 9,
            style: { fill: '#94a3b8', strokeColor: '#94a3b8' }
        }
    };
}
var initialNodes = (function () {
    var nodes = [
        createNode('request', 100, 100, 'request', 'Equipment request'),
        createNode('manager', 100, 300, 'manager', 'Manager review'),
        createNode('budget', 300, 100, 'budget', 'Budget check'),
        createNode('purchase', 300, 300, 'purchase', 'Purchase order'),
        createNode('result', 510, 200, 'result', 'Request outcome')
    ];
    // Initialize with default data so templates render properly on first load
    nodes[0].addInfo = {
        type: 'request',
        title: 'Equipment request',
        status: 'draft',
        statusText: 'Draft',
        primaryLabel: 'Item',
        primaryValue: 'Ergonomic monitors',
        secondaryLabel: 'Total',
        secondaryValue: '$2,520',
        message: '6 × $420'
    };
    nodes[1].addInfo = {
        type: 'manager',
        title: 'Manager review',
        status: 'waiting',
        statusText: 'Waiting',
        primaryLabel: 'Requested by',
        primaryValue: 'Maya Chen',
        secondaryLabel: 'Amount',
        secondaryValue: '$2,520',
        message: 'Replace outdated design-team displays'
    };
    nodes[2].addInfo = {
        type: 'budget',
        title: 'Budget check',
        status: 'waiting',
        statusText: 'Waiting',
        primaryLabel: 'Available',
        primaryValue: '$5,000',
        secondaryLabel: 'Requested',
        secondaryValue: '$2,520',
        message: 'Within available budget'
    };
    nodes[3].addInfo = {
        type: 'purchase',
        title: 'Purchase order',
        status: 'waiting',
        statusText: 'Waiting',
        primaryLabel: 'Quantity',
        primaryValue: '6',
        secondaryLabel: 'Order value',
        secondaryValue: '$2,520',
        message: 'Created after all approvals'
    };
    nodes[4].addInfo = {
        type: 'result',
        title: 'Request outcome',
        status: 'waiting',
        statusText: 'Waiting',
        primaryLabel: 'Outcome',
        primaryValue: 'Pending',
        secondaryLabel: '',
        secondaryValue: '',
        message: 'Waiting for workflow completion'
    };
    return nodes;
})();
var initialConnectors = [
    createConnector('request-budget', 'request', 'budget', 'request-right', 'budget-left'),
    createConnector('budget-manager', 'budget', 'manager', 'budget-bottom', 'manager-left'),
    createConnector('manager-purchase', 'manager', 'purchase', 'manager-right', 'purchase-left'),
    createConnector('purchase-result', 'purchase', 'result'),
    createConnector('manager-result', 'manager', 'result', 'manager-bottom', 'result-bottom'),
    createConnector('budget-result', 'budget', 'result', 'budget-right', 'result-left')
];
var managerHandles = [
    {
        name: 'approve',
        side: 'Bottom',
        offset: 0.32,
        size: 36,
        margin: { bottom: 13 },
        visible: false,
        tooltip: { content: 'Approve request' },
        disableConnectors: true
    },
    {
        name: 'reject',
        side: 'Bottom',
        offset: 0.68,
        size: 36,
        margin: { bottom: 13 },
        visible: false,
        tooltip: { content: 'Reject request' },
        disableConnectors: true
    }
];
var SAMPLE_CSS = "\n.approval-sample { width: 100%; height: 560px; border: 1px solid #e2e8f0; border-radius: 12px; overflow: hidden; background: #f8fafc; }\n.approval-sample .approval-layout { display: grid; grid-template-columns: minmax(0, 1fr) 220px; height: 100%; }\n.approval-sample .diagram-pane { min-width: 0; background: #f8fafc; }\n.approval-sample #diagram { width: 100%; height: 100%; }\n.approval-sample .properties { padding: 14px; overflow: auto; border-left: 1px solid #e2e8f0; background: #fff; color: #1e293b; }\n.approval-sample .properties h3 { margin: 0 0 4px; font-size: 17px; }\n.approval-sample .properties .intro { margin: 0 0 14px; color: #64748b; font-size: 10px; line-height: 1.4; }\n.approval-sample .field { display: block; margin-top: 10px; }\n.approval-sample .field span { display: block; margin-bottom: 4px; color: #475569; font-size: 10px; font-weight: 650; }\n.approval-sample .field input, .approval-sample .field textarea { box-sizing: border-box; width: 100%; border: 1px solid #cbd5e1; border-radius: 8px; padding: 8px 9px; color: #1e293b; background: #fff; font: inherit; font-size: 11px; font-weight: 400; }\n.approval-sample .field textarea { min-height: 56px; resize: vertical; }\n.approval-sample .field input:disabled, .approval-sample .field textarea:disabled { color: #64748b; background: #f1f5f9; }\n.approval-sample .field-row { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; }\n.approval-sample .actions { display: grid; grid-template-columns: 1fr auto; gap: 7px; margin-top: 13px; }\n.approval-sample .actions button { min-height: 36px; border-radius: 8px; padding: 8px 11px; cursor: pointer; font-size: 11px; font-weight: 700; }\n.approval-sample .actions .primary { border: 0; color: #fff; background: #4f46e5; }\n.approval-sample .actions .secondary { border: 1px solid #cbd5e1; color: #334155; background: #fff; }\n.approval-sample .actions button:disabled { cursor: default; opacity: .55; }\n.approval-sample .validation { margin-top: 10px; padding: 8px; border-radius: 7px; color: #991b1b; background: #fef2f2; font-size: 10px; line-height: 1.4; }\n.approval-sample .workflow-message { margin-top: 12px; padding: 9px; border-radius: 8px; color: #475569; background: #f1f5f9; font-size: 10px; line-height: 1.45; }\n.approval-sample .node-card { box-sizing: border-box; width: 100%; height: 100%; padding: 11px 12px; overflow: hidden; border: 1px solid #dbe3ec; border-radius: 13px; color: #1e293b; background: #fff; box-shadow: 0 7px 20px rgba(15, 23, 42, .07); text-align: left; }\n.approval-sample .node-card.state-active { border-color: #818cf8; box-shadow: 0 7px 22px rgba(79, 70, 229, .15); }\n.approval-sample .node-card.state-approved, .approval-sample .node-card.state-completed { border-color: #a7f3d0; }\n.approval-sample .node-card.state-rejected { border-color: #fecaca; }\n.approval-sample .node-kicker { color: #64748b; font-size: 8px; font-weight: 750; text-transform: uppercase; letter-spacing: .07em; }\n.approval-sample .node-title { margin-top: 3px; font-size: 12px; font-weight: 750; }\n.approval-sample .node-metrics { display: grid; grid-template-columns: 1fr 1fr; gap: 6px; margin-top: 9px; }\n.approval-sample .node-metrics span { min-width: 0; padding: 7px; border-radius: 7px; background: #f8fafc; }\n.approval-sample .node-metrics small, .approval-sample .node-metrics b { display: block; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }\n.approval-sample .node-metrics small { color: #94a3b8; font-size: 8px; }\n.approval-sample .node-metrics b { margin-top: 2px; font-size: 10px; }\n.approval-sample .node-message { margin-top: 7px; overflow: hidden; color: #64748b; font-size: 8.5px; line-height: 1.35; display: -webkit-box; -webkit-box-orient: vertical; -webkit-line-clamp: 2; }\n.approval-sample .type-result { display: grid; align-content: center; text-align: center; }\n.approval-sample .type-result .node-metrics { grid-template-columns: 1fr; margin-top: 7px; }\n.approval-sample .type-result .node-metrics span:nth-child(2) { display: none; }\n.approval-sample .node-note { display: inline-flex; align-items: center; justify-content: center; min-width: 92px; height: 22px; padding: 0 8px; border: 1px solid #dbe3ec; border-radius: 99px; color: #64748b; background: #fff; box-shadow: 0 2px 7px rgba(15,23,42,.06); font-size: 8px; font-weight: 700; }\n.approval-sample .node-note.state-active { color: #4338ca; border-color: #c7d2fe; background: #eef2ff; }\n.approval-sample .node-note.state-approved, .approval-sample .node-note.state-completed { color: #047857; border-color: #a7f3d0; background: #ecfdf5; }\n.approval-sample .node-note.state-rejected { color: #b91c1c; border-color: #fecaca; background: #fef2f2; }\n.approval-sample .user-action { display: grid; place-items: center; width: 100%; height: 100%; border: 2px solid #fff; border-radius: 50%; color: #fff; box-shadow: 0 4px 12px rgba(15,23,42,.2); font-size: 17px; font-weight: 800; cursor: pointer; }\n.approval-sample .action-approve { background: #059669; }\n.approval-sample .action-reject { background: #dc2626; }\n.approval-sample .e-diagram-endpoint-handle.e-disabled, .approval-sample .e-diagram-bezier-control-handle.e-disabled, .approval-sample .e-diagram-resize-handle.e-disabled { opacity: 0; }\n@media (max-width: 850px) {\n    .approval-sample .approval-layout { grid-template-columns: 1fr; grid-template-rows: 420px auto; }\n    .approval-sample { height: auto; }\n    .approval-sample .properties { border-top: 1px solid #e2e8f0; border-left: 0; }\n}";
function PurchaseApprovalWorkflow() {
    var diagramRef = React.useRef(null);
    var stageRef = React.useRef('draft');
    var rejectionReasonRef = React.useRef(undefined);
    var runTokenRef = React.useRef(0);
    var pendingTimerRef = React.useRef(undefined);
    var actionLockedRef = React.useRef(false);
    var requestRef = React.useRef({
        item: 'Ergonomic monitors',
        requester: 'Maya Chen',
        reason: 'Replace outdated design-team displays',
        quantity: 6,
        unitPrice: 420,
        budget: 5000
    });
    React.useEffect(function () {
        (0, sample_base_1.updateSampleSection)();
        return function () {
            runTokenRef.current++;
            if (pendingTimerRef.current !== undefined) {
                window.clearTimeout(pendingTimerRef.current);
            }
        };
    }, []);
    function diagram() {
        return diagramRef.current;
    }
    function byId(id) {
        return document.getElementById(id);
    }
    function total() {
        var request = requestRef.current;
        return request.quantity * request.unitPrice;
    }
    function getNode(id) {
        return diagram().getObject(id);
    }
    function setNode(id, changes) {
        var node = getNode(id);
        node.addInfo = __assign(__assign({}, node.addInfo), changes);
        diagram().refreshTemplate(node);
    }
    function setStatus(id, status, text) {
        if (text === void 0) { text = statusLabels[status]; }
        var node = getNode(id);
        setNode(id, { status: status, statusText: text });
        var note = node.annotations[0];
        note.addInfo = { text: text, status: status };
        diagram().refreshTemplate(note, node);
    }
    function setConnector(id, status) {
        var _a;
        var connector = diagram().getObject(id);
        var color = status === 'active'
            ? '#4f46e5'
            : status === 'completed'
                ? '#059669'
                : status === 'rejected'
                    ? '#dc2626'
                    : '#94a3b8';
        connector.style = { strokeColor: color, strokeWidth: status === 'default' ? 1.6 : 2.2 };
        if ((_a = connector.targetDecorator) === null || _a === void 0 ? void 0 : _a.style) {
            connector.targetDecorator.style.fill = color;
            connector.targetDecorator.style.strokeColor = color;
        }
        diagram().dataBind();
    }
    function refreshAllContent() {
        var request = requestRef.current;
        var amount = total();
        var stage = stageRef.current;
        var rejectionReason = rejectionReasonRef.current;
        setNode('request', {
            primaryLabel: 'Item', primaryValue: request.item,
            secondaryLabel: 'Total', secondaryValue: money.format(amount),
            message: "".concat(request.quantity, " \u00D7 ").concat(money.format(request.unitPrice))
        });
        setNode('manager', {
            primaryLabel: 'Requested by', primaryValue: request.requester,
            secondaryLabel: 'Amount', secondaryValue: money.format(amount),
            message: request.reason
        });
        setNode('budget', {
            primaryLabel: 'Available', primaryValue: money.format(request.budget),
            secondaryLabel: 'Requested', secondaryValue: money.format(amount),
            message: amount <= request.budget ? 'Within available budget' : 'Budget limit exceeded'
        });
        setNode('purchase', {
            primaryLabel: 'Quantity', primaryValue: String(request.quantity),
            secondaryLabel: 'Order value', secondaryValue: money.format(amount),
            message: 'Created after all approvals'
        });
        setNode('result', {
            primaryLabel: 'Outcome',
            primaryValue: stage === 'completed' ? 'Purchase successful' : stage === 'rejected' ? 'Purchase rejected' : 'Pending',
            secondaryLabel: '',
            secondaryValue: '',
            message: stage === 'completed'
                ? "".concat(request.quantity, " items approved for ").concat(money.format(amount))
                : rejectionReason === 'budget'
                    ? 'The request exceeds the available budget'
                    : rejectionReason === 'manager'
                        ? 'The request was declined by the manager'
                        : 'Waiting for workflow completion'
        });
    }
    function validateRequest() {
        var request = requestRef.current;
        var errors = [];
        if (!request.item.trim())
            errors.push('Enter an equipment name.');
        if (!request.requester.trim())
            errors.push('Enter a requester name.');
        if (!request.reason.trim())
            errors.push('Enter a business reason.');
        if (!Number.isFinite(request.quantity) || request.quantity < 1)
            errors.push('Quantity must be at least 1.');
        if (!Number.isFinite(request.unitPrice) || request.unitPrice <= 0)
            errors.push('Unit price must be greater than 0.');
        return errors;
    }
    function showValidation(errors) {
        var box = byId('validationMessage');
        box.hidden = errors.length === 0;
        box.textContent = errors.join(' ');
    }
    function clearPendingWork() {
        runTokenRef.current++;
        if (pendingTimerRef.current !== undefined) {
            window.clearTimeout(pendingTimerRef.current);
            pendingTimerRef.current = undefined;
        }
        actionLockedRef.current = false;
    }
    function delay(ms, token) {
        return new Promise(function (resolve) {
            pendingTimerRef.current = window.setTimeout(function () {
                pendingTimerRef.current = undefined;
                resolve(token === runTokenRef.current);
            }, ms);
        });
    }
    function updateManagerHandles() {
        var _a, _b;
        if (!diagramRef.current)
            return;
        var selected = (_a = diagram().selectedItems.nodes) === null || _a === void 0 ? void 0 : _a[0];
        var show = (selected === null || selected === void 0 ? void 0 : selected.id) === 'manager' && stageRef.current === 'manager' && !actionLockedRef.current;
        (_b = diagram().selectedItems.userHandles) === null || _b === void 0 ? void 0 : _b.forEach(function (handle) {
            handle.visible = show;
        });
        diagram().dataBind();
    }
    function setInputsDisabled(disabled) {
        ['propertyItem', 'propertyRequester', 'propertyReason', 'propertyQuantity', 'propertyUnitPrice'].forEach(function (id) {
            byId(id).disabled = disabled;
        });
    }
    function submitRequest() {
        return __awaiter(this, void 0, void 0, function () {
            var errors, token;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0:
                        errors = validateRequest();
                        showValidation(errors);
                        if (errors.length)
                            return [2 /*return*/];
                        clearPendingWork();
                        setInputsDisabled(true);
                        setStatus('request', 'approved', 'Submitted');
                        setConnector('request-budget', 'active');
                        setStatus('budget', 'active', 'Checking budget');
                        byId('submitRequest').disabled = true;
                        byId('resetWorkflow').disabled = false;
                        byId('workflowMessage').textContent = 'Checking the available budget before requesting manager approval…';
                        token = ++runTokenRef.current;
                        return [4 /*yield*/, delay(700, token)];
                    case 1:
                        if (!(_a.sent()))
                            return [2 /*return*/];
                        if (total() > requestRef.current.budget) {
                            stageRef.current = 'rejected';
                            rejectionReasonRef.current = 'budget';
                            setStatus('budget', 'rejected', 'Insufficient budget');
                            setConnector('request-budget', 'rejected');
                            setConnector('budget-result', 'rejected');
                            setStatus('result', 'rejected');
                            refreshAllContent();
                            diagram().select([getNode('result')]);
                            byId('workflowMessage').textContent = 'Request rejected because the purchase exceeds the available budget.';
                            return [2 /*return*/];
                        }
                        stageRef.current = 'manager';
                        setStatus('budget', 'approved', 'Budget approved');
                        setConnector('request-budget', 'completed');
                        setConnector('budget-manager', 'active');
                        setStatus('manager', 'active', 'Decision required');
                        diagram().select([getNode('manager')]);
                        updateManagerHandles();
                        byId('workflowMessage').textContent = 'Budget approved. Manager decision required. Use Approve or Reject below the Manager Review node.';
                        return [2 /*return*/];
                }
            });
        });
    }
    function handleManagerDecision(action) {
        if (stageRef.current !== 'manager' || actionLockedRef.current)
            return;
        actionLockedRef.current = true;
        updateManagerHandles();
        if (action === 'approve')
            void approveRequest();
        if (action === 'reject')
            rejectRequest();
    }
    function approveRequest() {
        return __awaiter(this, void 0, void 0, function () {
            var token;
            return __generator(this, function (_a) {
                switch (_a.label) {
                    case 0:
                        token = ++runTokenRef.current;
                        setStatus('manager', 'approved');
                        setConnector('budget-manager', 'completed');
                        setConnector('manager-purchase', 'active');
                        stageRef.current = 'purchase';
                        setStatus('purchase', 'active', 'Creating order');
                        byId('workflowMessage').textContent = 'Budget approved. Creating the purchase order…';
                        return [4 /*yield*/, delay(800, token)];
                    case 1:
                        if (!(_a.sent()))
                            return [2 /*return*/];
                        setStatus('purchase', 'completed', 'Order created');
                        setConnector('manager-purchase', 'completed');
                        setConnector('purchase-result', 'completed');
                        stageRef.current = 'completed';
                        setStatus('result', 'completed', 'Successful');
                        refreshAllContent();
                        diagram().select([getNode('result')]);
                        byId('workflowMessage').textContent = 'Purchase approved and the order was created successfully.';
                        actionLockedRef.current = false;
                        return [2 /*return*/];
                }
            });
        });
    }
    function rejectRequest() {
        clearPendingWork();
        stageRef.current = 'rejected';
        rejectionReasonRef.current = 'manager';
        setStatus('manager', 'rejected', 'Declined');
        setConnector('budget-manager', 'completed');
        setConnector('manager-result', 'rejected');
        setStatus('result', 'rejected');
        refreshAllContent();
        diagram().select([getNode('result')]);
        byId('workflowMessage').textContent = 'The manager declined the request. No budget check or purchase order was created.';
    }
    function resetWorkflow() {
        clearPendingWork();
        stageRef.current = 'draft';
        rejectionReasonRef.current = undefined;
        setInputsDisabled(false);
        showValidation([]);
        ['request', 'manager', 'budget', 'purchase', 'result'].forEach(function (id) {
            return setStatus(id, id === 'request' ? 'draft' : 'waiting');
        });
        connectorIds.forEach(function (id) { return setConnector(id, 'default'); });
        refreshAllContent();
        diagram().select([getNode('request')]);
        updateManagerHandles();
        byId('submitRequest').disabled = false;
        byId('resetWorkflow').disabled = true;
        byId('workflowMessage').textContent = 'Enter the request details, then submit it for manager approval.';
    }
    function readForm() {
        var request = requestRef.current;
        request.item = byId('propertyItem').value;
        request.requester = byId('propertyRequester').value;
        request.reason = byId('propertyReason').value;
        request.quantity = Number(byId('propertyQuantity').value);
        request.unitPrice = Number(byId('propertyUnitPrice').value);
        showValidation([]);
        refreshAllContent();
    }
    return (React.createElement("div", { className: "control-pane" },
        React.createElement("style", null, SAMPLE_CSS),
        React.createElement("script", { id: "node-template", type: "text/x-template" }, "<div class=\"node-card type-${addInfo.type} state-${addInfo.status}\">\n                    <div class=\"node-kicker\">${addInfo.type}</div>\n                    <div class=\"node-title\">${addInfo.title}</div>\n                    <div class=\"node-metrics\">\n                        <span><small>${addInfo.primaryLabel}</small><b>${addInfo.primaryValue}</b></span>\n                        <span><small>${addInfo.secondaryLabel}</small><b>${addInfo.secondaryValue}</b></span>\n                    </div>\n                    <div class=\"node-message\">${addInfo.message}</div>\n                </div>"),
        React.createElement("script", { id: "annotation-template", type: "text/x-template" }, "<div class=\"node-note state-${addInfo.status}\">${addInfo.text}</div>"),
        React.createElement("script", { id: "user-handle-template", type: "text/x-template" }, "<div class=\"user-action action-${name}\" title=\"${if(name === 'approve')}Approve request${else}Reject request${/if}\">\n                    <svg width=\"20\" height=\"20\" viewBox=\"0 0 20 20\" aria-hidden=\"true\" focusable=\"false\">\n                        ${if(name === 'approve')}<path d=\"M4 10.5l3.5 3.5L16 5.5\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></path>${else}<path d=\"M5.5 5.5l9 9M14.5 5.5l-9 9\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.2\" stroke-linecap=\"round\"></path>${/if}\n                    </svg>\n                </div>"),
        React.createElement("div", { className: "control-section" },
            React.createElement("div", { className: "approval-sample" },
                React.createElement("div", { className: "approval-layout" },
                    React.createElement("div", { className: "diagram-pane" },
                        React.createElement(ej2_react_diagrams_1.DiagramComponent, { id: "diagram", ref: function (value) { diagramRef.current = value; }, width: "100%", height: "100%", nodes: initialNodes, connectors: initialConnectors, nodeTemplate: "#node-template", annotationTemplate: "#annotation-template", userHandleTemplate: "#user-handle-template", selectedItems: { userHandles: managerHandles }, tool: ej2_react_diagrams_1.DiagramTools.SingleSelect | ej2_react_diagrams_1.DiagramTools.ZoomPan, snapSettings: { gridType: 'Dots' }, created: function () {
                                diagram().zoomTo({ zoomFactor: 0.45 });
                                diagram().fitToPage();
                                refreshAllContent();
                                resetWorkflow();
                            }, selectionChange: function () { return window.setTimeout(updateManagerHandles, 0); }, getNodeDefaults: function (node) {
                                node.constraints = ej2_react_diagrams_1.NodeConstraints.Default &
                                    ~(ej2_react_diagrams_1.NodeConstraints.Resize | ej2_react_diagrams_1.NodeConstraints.Rotate | ej2_react_diagrams_1.NodeConstraints.Drag);
                                return node;
                            }, onUserHandleMouseDown: function (args) { var _a; return handleManagerDecision(((_a = args.element) === null || _a === void 0 ? void 0 : _a.name) || ''); } })),
                    React.createElement("aside", { className: "properties", "aria-label": "Purchase request details" },
                        React.createElement("h3", null, "Purchase request"),
                        React.createElement("p", { className: "intro" }, "Submit a valid equipment request. The budget is checked first, then the workflow pauses at Manager Review for approval."),
                        React.createElement("label", { className: "field" },
                            React.createElement("span", null, "Equipment"),
                            React.createElement("input", { id: "propertyItem", defaultValue: "Ergonomic monitors", onInput: readForm })),
                        React.createElement("label", { className: "field" },
                            React.createElement("span", null, "Requester"),
                            React.createElement("input", { id: "propertyRequester", defaultValue: "Maya Chen", onInput: readForm })),
                        React.createElement("label", { className: "field" },
                            React.createElement("span", null, "Business reason"),
                            React.createElement("textarea", { id: "propertyReason", defaultValue: "Replace outdated design-team displays", onInput: readForm })),
                        React.createElement("div", { className: "field-row" },
                            React.createElement("label", { className: "field" },
                                React.createElement("span", null, "Quantity"),
                                React.createElement("input", { id: "propertyQuantity", type: "number", min: "1", defaultValue: "6", onInput: readForm })),
                            React.createElement("label", { className: "field" },
                                React.createElement("span", null, "Unit price"),
                                React.createElement("input", { id: "propertyUnitPrice", type: "number", min: "1", defaultValue: "420", onInput: readForm }))),
                        React.createElement("div", { id: "validationMessage", className: "validation", hidden: true }),
                        React.createElement("div", { className: "actions" },
                            React.createElement("button", { id: "submitRequest", className: "primary", onClick: function () { return void submitRequest(); } }, "Submit request"),
                            React.createElement("button", { id: "resetWorkflow", className: "secondary", onClick: resetWorkflow, disabled: true }, "Reset")),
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
}
exports.default = PurchaseApprovalWorkflow;
