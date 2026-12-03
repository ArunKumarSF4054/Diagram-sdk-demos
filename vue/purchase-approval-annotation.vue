<template>
  <div :class="['node-note', 'state-' + addInfo.status]">{{ addInfo.text }}</div>
</template>

<script>
export default {
  name: "PurchaseApprovalAnnotationTemplate",
  props: ["addInfo"]
};
</script>
