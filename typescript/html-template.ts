import { loadCultureFiles } from '../common/culture-loader';
import {
  AnnotationModel,
  ConnectorModel,
  Diagram,
  DiagramConstraints,
  DiagramTools,
  NodeConstraints,
  NodeModel,
  UserHandleEventsArgs,
  UserHandleModel,
} from "@syncfusion/ej2-diagrams";

(window as any).default = (): void => {
    loadCultureFiles();

    type Status = "waiting" | "running" | "approved" | "rejected" | "completed";
    type NodeType = "request" | "approval" | "action" | "result";
    interface Info {
      type: NodeType;
      title: string;
      owner: string;
      initials: string;
      role: string;
      icon: string;
      status: Status;
      statusText: string;
      priority: string;
      description?: string;
      quantity: number;
      unitPrice: number;
      subtotal: number;
      total: number;
      totalText: string;
      expedited: boolean;
      autoAssign: boolean;
      deliveryText: string;
      metricLabel: string;
      metricValue: string;
      resultIcon: string;
      resultMessage: string;
    }
    interface NoteInfo {
      kind: "node" | "flow";
      text: string;
      status: Status;
    }
    interface FlowAnimation {
      raf: number;
      offset: number;
    }

    const statusLabels: Record<Status, string> = {
      waiting: "Waiting",
      running: "In progress",
      approved: "Approved",
      rejected: "Rejected",
      completed: "Completed",
    };
    const currency = new Intl.NumberFormat("en-US", {
      style: "currency",
      currency: "USD",
      maximumFractionDigits: 0,
    });
    const connectorIds = [
      "request-manager",
      "manager-finance",
      "finance-fulfillment",
      "fulfillment-complete",
    ];
    const defaultConnectorStyle = {
      strokeColor: "#94a3b8",
      strokeWidth: 1.6,
      strokeDashArray: "",
    };

    function initials(value: string): string {
      return (
        value
          .trim()
          .split(/\s+/)
          .slice(0, 2)
          .map((part) => part.charAt(0).toUpperCase())
          .join("") || "NA"
      );
    }
    function makeInfo(
      type: NodeType,
      title: string,
      owner: string,
      role: string,
      icon: string,
    ): Info {
      return {
        type,
        title,
        owner,
        initials: initials(owner),
        role,
        icon,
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
    const initial: Record<string, Info> = {
      request: {
        ...makeInfo(
          "request",
          "Design software licenses",
          "Maya Chen",
          "Purchase request",
          "◫",
        ),
        priority: "High",
        description: "Annual licenses for the product design team.",
        statusText: "Editable",
      },
      manager: {
        ...makeInfo(
          "approval",
          "Manager review",
          "Daniel Kim",
          "Business approval",
          "✓",
        ),
        metricLabel: "Team size",
        metricValue: "12 users",
      },
      finance: {
        ...makeInfo(
          "approval",
          "Budget validation",
          "Priya Shah",
          "Finance approval",
          "$",
        ),
        metricLabel: "Budget remaining",
        metricValue: "$4,712",
      },
      fulfillment: {
        ...makeInfo(
          "action",
          "Purchase and assign",
          "IT Operations",
          "Fulfillment",
          "→",
        ),
        description: "Purchase and assign the approved licenses.",
      },
      complete: {
        ...makeInfo("result", "Purchase summary", "System", "Outcome", "✓"),
        resultIcon: "…",
        resultMessage: "Awaiting workflow completion",
      },
    };

    function createNode(id: string, x: number, y: number, height = 250): NodeModel {
      return {
        id,
        offsetX: x,
        offsetY: y,
        width: 260,
        height,
        shape: { type: "HTML" },
        ports: [
          {
            id: `${id}-left`,
            offset: { x: 0, y: 0.5 },
            shape: "Square",
            width: 10,
            height: 10,
            style: { fill: "#6366f1", strokeColor: "#6366f1" },
          },
          {
            id: `${id}-right`,
            offset: { x: 1, y: 0.5 },
            shape: "Square",
            width: 10,
            height: 10,
            style: { fill: "#6366f1", strokeColor: "#6366f1" },
          },
        ],
        addInfo: { ...initial[id] },
        style: { fill: "transparent", strokeColor: "transparent" },
        annotations: [
          {
            id: `${id}-status`,
            annotationType: "Template",
            content: "",
            offset: { x: 0.5, y: -0.09 },
            width: 132,
            height: 30,
            addInfo: {
              kind: "node",
              text: id === "request" ? "Ready to edit" : "Not started",
              status: "waiting",
            } as NoteInfo,
          },
        ],
      };
    }
    function createConnector(
      id: string,
      sourceID: string,
      targetID: string,
      sourcePortID?: string,
      targetPortID?: string,
    ): ConnectorModel {
      return {
        id,
        sourceID,
        targetID,
        sourcePortID,
        targetPortID,
        type: "Orthogonal",
        cornerRadius: 14,
        style: { ...defaultConnectorStyle },
        targetDecorator: {
          shape: "Arrow",
          width: 9,
          height: 9,
          style: { fill: "#94a3b8", strokeColor: "#94a3b8" },
        },
        annotations: [
          {
            id: `${id}-note`,
            annotationType: "Template",
            content: "",
            offset: 0.5,
            width: 112,
            height: 28,
            addInfo: {
              kind: "flow",
              text: "Waiting",
              status: "waiting",
            } as NoteInfo,
          },
        ],
      };
    }

    const nodes: NodeModel[] = [
        createNode("request", 170, 210),
        createNode("manager", 510, 210),
        createNode("complete", 850, 210, 190),
        createNode("finance", 340, 550),
        createNode("fulfillment", 680, 550),
    ];
    const connectors = [
      createConnector("request-manager", "request", "manager", "request-right", "manager-left"),
      createConnector("manager-finance", "manager", "finance", "manager-right", "finance-left"),
      createConnector("finance-fulfillment", "finance", "fulfillment", "finance-right", "fulfillment-left"),
      createConnector("fulfillment-complete", "fulfillment", "complete", "fulfillment-right", "complete-left"),
    ];
    const handles: UserHandleModel[] = [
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

    const diagram: Diagram = new Diagram({
      width: "100%",
      height: "100%",
      nodes,
      connectors,
      nodeTemplate: "#node-template",
      annotationTemplate: "#annotation-template",
      userHandleTemplate: "#user-handle-template",
      selectedItems: { userHandles: handles },
      tool: DiagramTools.SingleSelect | DiagramTools.ZoomPan,
      created: () =>
        diagram.fitToPage(),
      snapSettings: { gridType: 'Dots' },
      selectionChange: () => loadProperties(),
      getNodeDefaults: (item: NodeModel) => {
        item.constraints =
          NodeConstraints.Default &
          ~(NodeConstraints.HideThumbs | NodeConstraints.Resize | NodeConstraints.Rotate);
      },
      onUserHandleMouseDown: (args: UserHandleEventsArgs) =>
        handleAction(args.element?.name || ""),
    });
    diagram.appendTo("#diagram");

    function byId<T extends HTMLElement>(id: string): T {
      return document.getElementById(id) as T;
    }
    function getNode(id: string): NodeModel {
      return diagram.getObject(id) as NodeModel;
    }
    function getConnector(id: string): ConnectorModel {
      return diagram.getObject(id) as ConnectorModel;
    }
    function info(id: string): Info {
      return getNode(id).addInfo as Info;
    }
    function selected(): NodeModel | undefined {
      return diagram.selectedItems.nodes[0] as NodeModel | undefined;
    }
    function visible(id: string, show: boolean): void {
      byId<HTMLElement>(id).hidden = !show;
    }

    const controls = {
      title: byId<HTMLInputElement>("propertyTitle"),
      owner: byId<HTMLInputElement>("propertyOwner"),
      status: byId<HTMLSelectElement>("propertyStatus"),
      quantity: byId<HTMLInputElement>("propertyQuantity"),
      expedited: byId<HTMLInputElement>("propertyExpedited"),
      autoAssign: byId<HTMLInputElement>("propertyAutoAssign"),
    };

    function patchNode(id: string, changes: Partial<Info>): void {
      const node = getNode(id);
      const current = node.addInfo as Info;
      const status = changes.status ?? current.status;
      node.addInfo = {
        ...current,
        ...changes,
        status,
        statusText: changes.statusText ?? statusLabels[status],
      };
      diagram.refreshTemplate(node);
    }
    function patchNodeNote(id: string, text: string, status: Status): void {
      const node = getNode(id);
      const note = node.annotations![0] as AnnotationModel;
      note.addInfo = { kind: "node", text, status } as NoteInfo;
      diagram.refreshTemplate(note, node);
    }
    function patchFlow(id: string, text: string, status: Status): void {
      const connector = getConnector(id);
      const note = connector.annotations![0] as AnnotationModel;
      note.addInfo = { kind: "flow", text, status } as NoteInfo;
      diagram.refreshTemplate(note, connector);
    }

    const animations: Record<string, FlowAnimation> = {};
    function startFlow(id: string): void {
      stopFlow(id);
      const connector = getConnector(id);
      let offset = 0;
      connector.style = {
        ...defaultConnectorStyle,
        strokeColor: "#6366f1",
        strokeWidth: 2.4,
        strokeDashArray: "8 6",
      };
      const tick = () => {
        offset = (offset + 1) % 28;
        (connector.style as any).strokeDashOffset = String(-offset);
        diagram.dataBind();
        animations[id].raf = requestAnimationFrame(tick);
      };
      animations[id] = { raf: requestAnimationFrame(tick), offset };
    }
    function stopFlow(id: string): void {
      if (animations[id]) {
        cancelAnimationFrame(animations[id].raf);
        delete animations[id];
      }
      const connector = getConnector(id);
      if (!connector) return;
      connector.style = { ...defaultConnectorStyle };
      delete (connector.style as any).strokeDashOffset;
      if (connector.targetDecorator?.style) {
        connector.targetDecorator.style.fill = "#94a3b8";
        connector.targetDecorator.style.strokeColor = "#94a3b8";
      }
      diagram.dataBind();
    }
    function stopAllFlows(): void {
      connectorIds.forEach(stopFlow);
    }

    function recalculate(): void {
      const request = info("request");
      const subtotal = request.quantity * request.unitPrice;
      const total = Math.round(subtotal * (request.expedited ? 1.1 : 1));
      const totalText = currency.format(total);
      const shared = { quantity: request.quantity, subtotal, total, totalText };
      patchNode("request", shared);
      patchNode("manager", { ...shared, metricValue: `${request.quantity} users` });
      patchNode("finance", {
        ...shared,
        metricValue: currency.format(Math.max(0, 5000 - total)),
      });
      patchNode("fulfillment", {
        ...shared,
        deliveryText: request.expedited ? "Same business day" : "2 business days",
      });
      patchNode("complete", shared);
    }

    function onTemplateControl(event: Event): void {
      const control = event.target as HTMLInputElement;
      const id = control.dataset.nodeId;
      const action = control.dataset.action;
      if (!id || !action) return;
      if (action === "quantity")
        patchNode(id, {
          quantity: Math.max(1, Math.min(50, Number(control.value) || 1)),
        });
      if (action === "expedited")
        patchNode(id, {
          expedited: control.checked,
          priority: control.checked ? "Urgent" : "High",
        });
      if (action === "autoAssign") patchNode(id, { autoAssign: control.checked });
      recalculate();
      if (selected()?.id === id) loadProperties();
    }
    byId<HTMLElement>("diagram").addEventListener("input", onTemplateControl);
    byId<HTMLElement>("diagram").addEventListener("change", onTemplateControl);

    function loadProperties(): void {
      const node = selected();
      if (!node) return;
      const data = node.addInfo as Info;
      byId<HTMLElement>("propertyHeading").textContent = data.title;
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
      diagram.selectedItems.userHandles!.forEach((handle: UserHandleModel) =>
        diagram.refreshTemplate(handle),
      );
    }
    function updateCommonProperties(): void {
      const node = selected();
      if (!node) return;
      patchNode(node.id!, {
        title: controls.title.value,
        owner: controls.owner.value,
        initials: initials(controls.owner.value),
        status: controls.status.value as Status,
      });
      patchNodeNote(
        node.id!,
        statusLabels[controls.status.value as Status],
        controls.status.value as Status,
      );
    }
    [
      controls.title,
      controls.owner,
      controls.status,
    ].forEach((control) =>
      control.addEventListener("input", updateCommonProperties),
    );
    controls.quantity.addEventListener("input", () => {
      const node = selected();
      if (!node) return;
      patchNode(node.id!, {
        quantity: Math.max(1, Number(controls.quantity.value) || 1),
      });
      recalculate();
      loadProperties();
    });
    controls.expedited.addEventListener("change", () => {
      patchNode("request", {
        expedited: controls.expedited.checked,
        priority: controls.expedited.checked ? "Urgent" : "High",
      });
      recalculate();
      loadProperties();
    });
    controls.autoAssign.addEventListener("change", () => {
      patchNode("fulfillment", { autoAssign: controls.autoAssign.checked });
      loadProperties();
    });

    function handleAction(name: string): void {
      const node = selected();
      if (!node) return;
      if (name === "approve") approve(node.id!);
      else if (name === "reject") {
        patchNode(node.id!, { status: "rejected" });
        patchNodeNote(node.id!, "Rejected", "rejected");
      } else if (name === "retry") {
        patchNode(node.id!, { status: "running" });
        patchNodeNote(node.id!, "Retrying", "running");
      }
      loadProperties();
    }
    function approve(id: string): void {
      const next: Record<string, [string, string]> = {
        request: ["manager", "request-manager"],
        manager: ["finance", "manager-finance"],
        finance: ["fulfillment", "finance-fulfillment"],
        fulfillment: ["complete", "fulfillment-complete"],
      };
      patchNode(id, { status: id === "fulfillment" ? "completed" : "approved" });
      patchNodeNote(
        id,
        id === "fulfillment" ? "Completed" : "Approved",
        id === "fulfillment" ? "completed" : "approved",
      );
      if (!next[id]) return;
      const [nextId, flowId] = next[id];
      stopFlow(flowId);
      patchFlow(flowId, "Completed", "completed");
      patchNode(nextId, {
        status: nextId === "complete" ? "completed" : "running",
      });
      patchNodeNote(
        nextId,
        nextId === "complete" ? "Workflow complete" : "In progress",
        nextId === "complete" ? "completed" : "running",
      );
    }

    let runToken = 0;
    function wait(ms: number): Promise<void> {
      return new Promise((resolve) => setTimeout(resolve, ms));
    }
    async function runStage(
      token: number,
      id: string,
      flowId: string,
      nextId: string,
      label: string,
    ): Promise<boolean> {
      if (token !== runToken) return false;
      patchNode(id, { status: "running" });
      patchNodeNote(id, label, "running");
      patchFlow(flowId, "Processing", "running");
      startFlow(flowId);
      await wait(850);
      if (token !== runToken) return false;
      stopFlow(flowId);
      patchNode(id, { status: id === "fulfillment" ? "completed" : "approved" });
      patchNodeNote(
        id,
        id === "fulfillment" ? "Provisioned" : "Approved",
        id === "fulfillment" ? "completed" : "approved",
      );
      patchFlow(
        flowId,
        id === "fulfillment" ? "Provisioned" : "Approved",
        id === "fulfillment" ? "completed" : "approved",
      );
      patchNode(nextId, {
        status: nextId === "complete" ? "completed" : "running",
      });
      patchNodeNote(
        nextId,
        nextId === "complete" ? "Workflow complete" : "In progress",
        nextId === "complete" ? "completed" : "running",
      );
      return true;
    }
    async function runWorkflow(): Promise<void> {
      resetWorkflow();
      const token = ++runToken;
      patchNode("request", { status: "completed" });
      patchNodeNote("request", "Request submitted", "completed");
      if (
        !(await runStage(
          token,
          "manager",
          "request-manager",
          "finance",
          "Manager reviewing",
        ))
      )
        return;
      if (info("request").total > 5000) {
        patchNode("finance", { status: "rejected" });
        patchNodeNote("finance", "Budget exceeded", "rejected");
        return;
      }
      if (
        !(await runStage(
          token,
          "finance",
          "manager-finance",
          "fulfillment",
          "Validating budget",
        ))
      )
        return;
      if (
        !(await runStage(
          token,
          "fulfillment",
          "finance-fulfillment",
          "complete",
          "Purchasing licenses",
        ))
      )
        return;

      patchNode("complete", { status: "running" });
      patchNodeNote("complete", "Finalizing purchase", "running");
      patchFlow("fulfillment-complete", "Processing", "running");
      startFlow("fulfillment-complete");
      await wait(650);
      if (token !== runToken) return;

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
    }
    function resetWorkflow(): void {
      runToken++;
      stopAllFlows();
      Object.keys(initial).forEach((id) => {
        const node = getNode(id);
        node.addInfo = { ...initial[id] };
        diagram.refreshTemplate(node);
        patchNodeNote(
          id,
          id === "request" ? "Ready to edit" : "Not started",
          "waiting",
        );
      });
      connectorIds.forEach((id) => {
        stopFlow(id);
        patchFlow(id, "Waiting", "waiting");
      });
      recalculate();
      diagram.select([getNode("request")]);
      loadProperties();
    }

    byId<HTMLButtonElement>("runWorkflow").addEventListener(
      "click",
      () => void runWorkflow(),
    );
    byId<HTMLButtonElement>("resetWorkflow").addEventListener(
      "click",
      resetWorkflow,
    );
    diagram.select([getNode("request")]);
    recalculate();
    loadProperties();
};
