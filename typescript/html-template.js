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
define(["require", "exports", "../common/culture-loader", "@syncfusion/ej2-diagrams"], function (require, exports, culture_loader_1, ej2_diagrams_1) {
    "use strict";
    Object.defineProperty(exports, "__esModule", { value: true });
    window.default = function () {
        (0, culture_loader_1.loadCultureFiles)();
        var statusLabels = {
            waiting: "Waiting",
            running: "In progress",
            approved: "Approved",
            rejected: "Rejected",
            completed: "Completed",
        };
        var currency = new Intl.NumberFormat("en-US", {
            style: "currency",
            currency: "USD",
            maximumFractionDigits: 0,
        });
        var connectorIds = [
            "request-manager",
            "manager-finance",
            "finance-fulfillment",
            "fulfillment-complete",
        ];
        var defaultConnectorStyle = {
            strokeColor: "#94a3b8",
            strokeWidth: 1.6,
            strokeDashArray: "",
        };
        function initials(value) {
            return (value
                .trim()
                .split(/\s+/)
                .slice(0, 2)
                .map(function (part) { return part.charAt(0).toUpperCase(); })
                .join("") || "NA");
        }
        function makeInfo(type, title, owner, role, icon) {
            return {
                type: type,
                title: title,
                owner: owner,
                initials: initials(owner),
                role: role,
                icon: icon,
                status: "waiting",
                statusText: "Waiting",
                priority: "Normal",
                quantity: 12,
                unitPrice: 24,
                subtotal: 288,
                total: 288,
                totalText: "$288",
                expedited: false,
                autoAssign: true,
                deliveryText: "2 business days",
                metricLabel: "Budget remaining",
                metricValue: "$4,712",
                resultIcon: "…",
                resultMessage: "Purchase not started",
            };
        }
        var initial = {
            request: __assign(__assign({}, makeInfo("request", "Design software licenses", "Maya Chen", "Purchase request", "◫")), { priority: "High", description: "Annual licenses for the product design team.", statusText: "Editable" }),
            manager: __assign(__assign({}, makeInfo("approval", "Manager review", "Daniel Kim", "Business approval", "✓")), { metricLabel: "Team size", metricValue: "12 users" }),
            finance: __assign(__assign({}, makeInfo("approval", "Budget validation", "Priya Shah", "Finance approval", "$")), { metricLabel: "Budget remaining", metricValue: "$4,712" }),
            fulfillment: __assign(__assign({}, makeInfo("action", "Purchase and assign", "IT Operations", "Fulfillment", "→")), { description: "Purchase and assign the approved licenses." }),
            complete: __assign(__assign({}, makeInfo("result", "Purchase summary", "System", "Outcome", "✓")), { resultIcon: "…", resultMessage: "Awaiting workflow completion" }),
        };
        function createNode(id, x, y, height) {
            if (height === void 0) { height = 250; }
            return {
                id: id,
                offsetX: x,
                offsetY: y,
                width: 260,
                height: height,
                shape: { type: "HTML" },
                ports: [
                    {
                        id: "".concat(id, "-left"),
                        offset: { x: 0, y: 0.5 },
                        shape: "Square",
                        width: 10,
                        height: 10,
                        style: { fill: "#6366f1", strokeColor: "#6366f1" },
                    },
                    {
                        id: "".concat(id, "-right"),
                        offset: { x: 1, y: 0.5 },
                        shape: "Square",
                        width: 10,
                        height: 10,
                        style: { fill: "#6366f1", strokeColor: "#6366f1" },
                    },
                ],
                addInfo: __assign({}, initial[id]),
                style: { fill: "transparent", strokeColor: "transparent" },
                annotations: [
                    {
                        id: "".concat(id, "-status"),
                        annotationType: "Template",
                        content: "",
                        offset: { x: 0.5, y: -0.09 },
                        width: 132,
                        height: 30,
                        addInfo: {
                            kind: "node",
                            text: id === "request" ? "Ready to edit" : "Not started",
                            status: "waiting",
                        },
                    },
                ],
            };
        }
        function createConnector(id, sourceID, targetID, sourcePortID, targetPortID) {
            return {
                id: id,
                sourceID: sourceID,
                targetID: targetID,
                sourcePortID: sourcePortID,
                targetPortID: targetPortID,
                type: "Orthogonal",
                cornerRadius: 14,
                style: __assign({}, defaultConnectorStyle),
                targetDecorator: {
                    shape: "Arrow",
                    width: 9,
                    height: 9,
                    style: { fill: "#94a3b8", strokeColor: "#94a3b8" },
                },
                annotations: [
                    {
                        id: "".concat(id, "-note"),
                        annotationType: "Template",
                        content: "",
                        offset: 0.5,
                        width: 112,
                        height: 28,
                        addInfo: {
                            kind: "flow",
                            text: "Waiting",
                            status: "waiting",
                        },
                    },
                ],
            };
        }
        var nodes = [
            createNode("request", 170, 210),
            createNode("manager", 510, 210),
            createNode("complete", 850, 210, 190),
            createNode("finance", 340, 550),
            createNode("fulfillment", 680, 550),
        ];
        var connectors = [
            createConnector("request-manager", "request", "manager", "request-right", "manager-left"),
            createConnector("manager-finance", "manager", "finance", "manager-right", "finance-left"),
            createConnector("finance-fulfillment", "finance", "fulfillment", "finance-right", "fulfillment-left"),
            createConnector("fulfillment-complete", "fulfillment", "complete", "fulfillment-right", "complete-left"),
        ];
        var handles = [
            {
                name: "approve",
                side: "Bottom",
                offset: 0.22,
                size: 38,
                margin: { bottom: 10 },
                tooltip: { content: "Approve step" },
                disableConnectors: true,
            },
            {
                name: "reject",
                side: "Bottom",
                offset: 0.5,
                size: 38,
                margin: { bottom: 10 },
                tooltip: { content: "Reject step" },
                disableConnectors: true,
            },
            {
                name: "retry",
                side: "Bottom",
                offset: 0.78,
                size: 38,
                margin: { bottom: 10 },
                tooltip: { content: "Retry step" },
                disableConnectors: true,
            },
        ];
        var diagram = new ej2_diagrams_1.Diagram({
            width: "100%",
            height: "100%",
            nodes: nodes,
            connectors: connectors,
            nodeTemplate: "#node-template",
            annotationTemplate: "#annotation-template",
            userHandleTemplate: "#user-handle-template",
            selectedItems: { userHandles: handles },
            tool: ej2_diagrams_1.DiagramTools.SingleSelect | ej2_diagrams_1.DiagramTools.ZoomPan,
            created: function () {
                return diagram.fitToPage();
            },
            snapSettings: { gridType: 'Dots' },
            selectionChange: function () { return loadProperties(); },
            getNodeDefaults: function (item) {
                item.constraints =
                    ej2_diagrams_1.NodeConstraints.Default &
                        ~(ej2_diagrams_1.NodeConstraints.HideThumbs | ej2_diagrams_1.NodeConstraints.Resize | ej2_diagrams_1.NodeConstraints.Rotate);
            },
            onUserHandleMouseDown: function (args) { var _a; return handleAction(((_a = args.element) === null || _a === void 0 ? void 0 : _a.name) || ""); },
        });
        diagram.appendTo("#diagram");
        function byId(id) {
            return document.getElementById(id);
        }
        function getNode(id) {
            return diagram.getObject(id);
        }
        function getConnector(id) {
            return diagram.getObject(id);
        }
        function info(id) {
            return getNode(id).addInfo;
        }
        function selected() {
            return diagram.selectedItems.nodes[0];
        }
        function visible(id, show) {
            byId(id).hidden = !show;
        }
        var controls = {
            title: byId("propertyTitle"),
            owner: byId("propertyOwner"),
            status: byId("propertyStatus"),
            quantity: byId("propertyQuantity"),
            expedited: byId("propertyExpedited"),
            autoAssign: byId("propertyAutoAssign"),
        };
        function patchNode(id, changes) {
            var _a, _b;
            var node = getNode(id);
            var current = node.addInfo;
            var status = (_a = changes.status) !== null && _a !== void 0 ? _a : current.status;
            node.addInfo = __assign(__assign(__assign({}, current), changes), { status: status, statusText: (_b = changes.statusText) !== null && _b !== void 0 ? _b : statusLabels[status] });
            diagram.refreshTemplate(node);
        }
        function patchNodeNote(id, text, status) {
            var node = getNode(id);
            var note = node.annotations[0];
            note.addInfo = { kind: "node", text: text, status: status };
            diagram.refreshTemplate(note, node);
        }
        function patchFlow(id, text, status) {
            var connector = getConnector(id);
            var note = connector.annotations[0];
            note.addInfo = { kind: "flow", text: text, status: status };
            diagram.refreshTemplate(note, connector);
        }
        var animations = {};
        function startFlow(id) {
            stopFlow(id);
            var connector = getConnector(id);
            var offset = 0;
            connector.style = __assign(__assign({}, defaultConnectorStyle), { strokeColor: "#6366f1", strokeWidth: 2.4, strokeDashArray: "8 6" });
            var tick = function () {
                offset = (offset + 1) % 28;
                connector.style.strokeDashOffset = String(-offset);
                diagram.dataBind();
                animations[id].raf = requestAnimationFrame(tick);
            };
            animations[id] = { raf: requestAnimationFrame(tick), offset: offset };
        }
        function stopFlow(id) {
            var _a;
            if (animations[id]) {
                cancelAnimationFrame(animations[id].raf);
                delete animations[id];
            }
            var connector = getConnector(id);
            if (!connector)
                return;
            connector.style = __assign({}, defaultConnectorStyle);
            delete connector.style.strokeDashOffset;
            if ((_a = connector.targetDecorator) === null || _a === void 0 ? void 0 : _a.style) {
                connector.targetDecorator.style.fill = "#94a3b8";
                connector.targetDecorator.style.strokeColor = "#94a3b8";
            }
            diagram.dataBind();
        }
        function stopAllFlows() {
            connectorIds.forEach(stopFlow);
        }
        function recalculate() {
            var request = info("request");
            var subtotal = request.quantity * request.unitPrice;
            var total = Math.round(subtotal * (request.expedited ? 1.1 : 1));
            var totalText = currency.format(total);
            var shared = { quantity: request.quantity, subtotal: subtotal, total: total, totalText: totalText };
            patchNode("request", shared);
            patchNode("manager", __assign(__assign({}, shared), { metricValue: "".concat(request.quantity, " users") }));
            patchNode("finance", __assign(__assign({}, shared), { metricValue: currency.format(Math.max(0, 5000 - total)) }));
            patchNode("fulfillment", __assign(__assign({}, shared), { deliveryText: request.expedited ? "Same business day" : "2 business days" }));
            patchNode("complete", shared);
        }
        function onTemplateControl(event) {
            var _a;
            var control = event.target;
            var id = control.dataset.nodeId;
            var action = control.dataset.action;
            if (!id || !action)
                return;
            if (action === "quantity")
                patchNode(id, {
                    quantity: Math.max(1, Math.min(50, Number(control.value) || 1)),
                });
            if (action === "expedited")
                patchNode(id, {
                    expedited: control.checked,
                    priority: control.checked ? "Urgent" : "High",
                });
            if (action === "autoAssign")
                patchNode(id, { autoAssign: control.checked });
            recalculate();
            if (((_a = selected()) === null || _a === void 0 ? void 0 : _a.id) === id)
                loadProperties();
        }
        byId("diagram").addEventListener("input", onTemplateControl);
        byId("diagram").addEventListener("change", onTemplateControl);
        function loadProperties() {
            var node = selected();
            if (!node)
                return;
            var data = node.addInfo;
            byId("propertyHeading").textContent = data.title;
            controls.title.value = data.title;
            controls.owner.value = data.owner;
            controls.status.value = data.status;
            controls.quantity.value = String(data.quantity);
            controls.expedited.checked = data.expedited;
            controls.autoAssign.checked = data.autoAssign;
            visible("quantityProp", data.type === "request");
            visible("expeditedProp", data.type === "request");
            visible("autoAssignProp", data.type === "action");
            visible("ownerProp", data.type !== "result");
            diagram.selectedItems.userHandles.forEach(function (handle) {
                return diagram.refreshTemplate(handle);
            });
        }
        function updateCommonProperties() {
            var node = selected();
            if (!node)
                return;
            patchNode(node.id, {
                title: controls.title.value,
                owner: controls.owner.value,
                initials: initials(controls.owner.value),
                status: controls.status.value,
            });
            patchNodeNote(node.id, statusLabels[controls.status.value], controls.status.value);
        }
        [
            controls.title,
            controls.owner,
            controls.status,
        ].forEach(function (control) {
            return control.addEventListener("input", updateCommonProperties);
        });
        controls.quantity.addEventListener("input", function () {
            var node = selected();
            if (!node)
                return;
            patchNode(node.id, {
                quantity: Math.max(1, Number(controls.quantity.value) || 1),
            });
            recalculate();
            loadProperties();
        });
        controls.expedited.addEventListener("change", function () {
            patchNode("request", {
                expedited: controls.expedited.checked,
                priority: controls.expedited.checked ? "Urgent" : "High",
            });
            recalculate();
            loadProperties();
        });
        controls.autoAssign.addEventListener("change", function () {
            patchNode("fulfillment", { autoAssign: controls.autoAssign.checked });
            loadProperties();
        });
        function handleAction(name) {
            var node = selected();
            if (!node)
                return;
            if (name === "approve")
                approve(node.id);
            else if (name === "reject") {
                patchNode(node.id, { status: "rejected" });
                patchNodeNote(node.id, "Rejected", "rejected");
            }
            else if (name === "retry") {
                patchNode(node.id, { status: "running" });
                patchNodeNote(node.id, "Retrying", "running");
            }
            loadProperties();
        }
        function approve(id) {
            var next = {
                request: ["manager", "request-manager"],
                manager: ["finance", "manager-finance"],
                finance: ["fulfillment", "finance-fulfillment"],
                fulfillment: ["complete", "fulfillment-complete"],
            };
            patchNode(id, { status: id === "fulfillment" ? "completed" : "approved" });
            patchNodeNote(id, id === "fulfillment" ? "Completed" : "Approved", id === "fulfillment" ? "completed" : "approved");
            if (!next[id])
                return;
            var _a = next[id], nextId = _a[0], flowId = _a[1];
            stopFlow(flowId);
            patchFlow(flowId, "Completed", "completed");
            patchNode(nextId, {
                status: nextId === "complete" ? "completed" : "running",
            });
            patchNodeNote(nextId, nextId === "complete" ? "Workflow complete" : "In progress", nextId === "complete" ? "completed" : "running");
        }
        var runToken = 0;
        function wait(ms) {
            return new Promise(function (resolve) { return setTimeout(resolve, ms); });
        }
        function runStage(token, id, flowId, nextId, label) {
            return __awaiter(this, void 0, void 0, function () {
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            if (token !== runToken)
                                return [2, false];
                            patchNode(id, { status: "running" });
                            patchNodeNote(id, label, "running");
                            patchFlow(flowId, "Processing", "running");
                            startFlow(flowId);
                            return [4, wait(850)];
                        case 1:
                            _a.sent();
                            if (token !== runToken)
                                return [2, false];
                            stopFlow(flowId);
                            patchNode(id, { status: id === "fulfillment" ? "completed" : "approved" });
                            patchNodeNote(id, id === "fulfillment" ? "Provisioned" : "Approved", id === "fulfillment" ? "completed" : "approved");
                            patchFlow(flowId, id === "fulfillment" ? "Provisioned" : "Approved", id === "fulfillment" ? "completed" : "approved");
                            patchNode(nextId, {
                                status: nextId === "complete" ? "completed" : "running",
                            });
                            patchNodeNote(nextId, nextId === "complete" ? "Workflow complete" : "In progress", nextId === "complete" ? "completed" : "running");
                            return [2, true];
                    }
                });
            });
        }
        function runWorkflow() {
            return __awaiter(this, void 0, void 0, function () {
                var token;
                return __generator(this, function (_a) {
                    switch (_a.label) {
                        case 0:
                            resetWorkflow();
                            token = ++runToken;
                            patchNode("request", { status: "completed" });
                            patchNodeNote("request", "Request submitted", "completed");
                            return [4, runStage(token, "manager", "request-manager", "finance", "Manager reviewing")];
                        case 1:
                            if (!(_a.sent()))
                                return [2];
                            if (info("request").total > 5000) {
                                patchNode("finance", { status: "rejected" });
                                patchNodeNote("finance", "Budget exceeded", "rejected");
                                return [2];
                            }
                            return [4, runStage(token, "finance", "manager-finance", "fulfillment", "Validating budget")];
                        case 2:
                            if (!(_a.sent()))
                                return [2];
                            return [4, runStage(token, "fulfillment", "finance-fulfillment", "complete", "Purchasing licenses")];
                        case 3:
                            if (!(_a.sent()))
                                return [2];
                            patchNode("complete", { status: "running" });
                            patchNodeNote("complete", "Finalizing purchase", "running");
                            patchFlow("fulfillment-complete", "Processing", "running");
                            startFlow("fulfillment-complete");
                            return [4, wait(650)];
                        case 4:
                            _a.sent();
                            if (token !== runToken)
                                return [2];
                            stopFlow("fulfillment-complete");
                            patchNode("complete", {
                                status: "completed",
                                resultIcon: "✓",
                                resultMessage: info("fulfillment").autoAssign
                                    ? "Purchase complete and licenses assigned"
                                    : "Purchase complete and ready to assign",
                            });
                            patchNodeNote("complete", "Workflow complete", "completed");
                            patchFlow("fulfillment-complete", "Completed", "completed");
                            diagram.select([getNode("complete")]);
                            loadProperties();
                            return [2];
                    }
                });
            });
        }
        function resetWorkflow() {
            runToken++;
            stopAllFlows();
            Object.keys(initial).forEach(function (id) {
                var node = getNode(id);
                node.addInfo = __assign({}, initial[id]);
                diagram.refreshTemplate(node);
                patchNodeNote(id, id === "request" ? "Ready to edit" : "Not started", "waiting");
            });
            connectorIds.forEach(function (id) {
                stopFlow(id);
                patchFlow(id, "Waiting", "waiting");
            });
            recalculate();
            diagram.select([getNode("request")]);
            loadProperties();
        }
        byId("runWorkflow").addEventListener("click", function () { return void runWorkflow(); });
        byId("resetWorkflow").addEventListener("click", resetWorkflow);
        diagram.select([getNode("request")]);
        recalculate();
        loadProperties();
    };
});
