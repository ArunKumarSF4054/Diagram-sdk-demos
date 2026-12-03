<template>
  <div :class="['node-card', 'type-' + addInfo.type, 'state-' + addInfo.status]">
    <div class="node-kicker">{{ addInfo.type }}</div>
    <div class="node-title">{{ addInfo.title }}</div>
    <div class="node-metrics">
      <span>
        <small>{{ addInfo.primaryLabel }}</small>
        <b>{{ addInfo.primaryValue }}</b>
      </span>
      <span>
        <small>{{ addInfo.secondaryLabel }}</small>
        <b>{{ addInfo.secondaryValue }}</b>
      </span>
    </div>
    <div class="node-message">{{ addInfo.message }}</div>
  </div>
</template>

<script>
export default {
  name: "PurchaseApprovalNodeTemplate",
  props: ["addInfo"]
};
</script>
