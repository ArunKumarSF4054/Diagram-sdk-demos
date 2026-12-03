<template>
  <div
    :class="['user-action', name === 'approve' ? 'action-approve' : 'action-reject']"
    :title="name === 'approve' ? 'Approve request' : 'Reject request'"
  >
    <svg width="20" height="20" viewBox="0 0 20 20" aria-hidden="true" focusable="false">
      <path
        v-if="name === 'approve'"
        d="M4 10.5l3.5 3.5L16 5.5"
        fill="none"
        stroke="currentColor"
        stroke-width="2.2"
        stroke-linecap="round"
        stroke-linejoin="round"
      />
      <path
        v-else
        d="M5.5 5.5l9 9M14.5 5.5l-9 9"
        fill="none"
        stroke="currentColor"
        stroke-width="2.2"
        stroke-linecap="round"
      />
    </svg>
  </div>
</template>

<script>
export default {
  name: "PurchaseApprovalHandleTemplate",
  props: ["name"]
};
</script>
