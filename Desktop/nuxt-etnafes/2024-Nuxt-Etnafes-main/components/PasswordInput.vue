<template>
  <div class="position-relative mx-auto">
    <input
      :type="passwordFieldType"
      class="form-control"
      id="password"
      v-model="password"
      placeholder="Entrez votre mot de passe"
      required
    />
    <span class="position-absolute top-0 end-0 py-2 px-1">
      <button
        style="margin-top: -2px"
        class="btn btn-light"
        type="button"
        @click="togglePasswordVisibility"
      >
        <i class="bi" :class="passwordVisibilityIcon"></i></button
    ></span>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from "vue";

const password = ref<string>("");
const isPasswordVisible = ref<boolean>(false);

const passwordFieldType = computed(() =>
  isPasswordVisible.value ? "text" : "password"
);

const passwordVisibilityIcon = computed(() =>
  isPasswordVisible.value ? "bi-eye-slash" : "bi-eye"
);

const togglePasswordVisibility = () => {
  isPasswordVisible.value = !isPasswordVisible.value;
};
</script>
