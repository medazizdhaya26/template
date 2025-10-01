import Packages_circuits from '~/components/packages_circuits.vue';
<template>
  <!-- <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
    crossorigin="anonymous"
  /> -->

  <!-- Header Start -->
  <div class="container-fluid bg-breadcrumb p-2">
    <div class="container text-center py-5" style="max-width: 900px">
      <h3 class="text-white display-5 mb-4">Circuits Touristiques</h3>
      <h5 class="text-white">
        Découvrez de nouveaux endroits et profitez d'expériences inoubliables.
      </h5>
      <ol class="breadcrumb justify-content-center mb-0">
        <li class="breadcrumb-item"><NuxtLink to="/">Home</NuxtLink></li>
        <li class="breadcrumb-item"><NuxtLink to="#">Pages</NuxtLink></li>
        <li class="breadcrumb-item active text-white">Circuits</li>
      </ol>
    </div>
  </div>
  <!-- Header End -->
  <div
    class="container-fluid search-bar position-relative"
    style="top: -50%; transform: translateY(-50%)"
  >
    <div class="container">
      <div class="position-relative rounded-pill w-100 mx-auto p-5 bg-gray">
        <input
          class="form-control border-0 rounded-pill w-100 py-3 ps-4 pe-5"
          type="text"
          placeholder="Recherche"
        />
      </div>
    </div>
  </div>

  <div>
    <PackagesCard
      packageType="Sites archeologique"
      packageDate="Nouveau"
      packagePrice="$349.00"
      location="Kairouan"
      duration="12 hours"
      :numberOfPersons="25"
    />
  </div>
</template>
<script>
import PackagesCard from "@/components/PackagesCard.vue";

export default {
  components: {
    PackagesCard,
  },
};
</script>
<style>
/* @import "@/assets/css/bootstrap.min.css"; */
/* @import "@/public/lib/owlcarousel/assets/owl.carousel.min.css";
@import "@/public/lib/lightbox/css/lightbox.min.css"; */
/* @import "@/assets/css/style.css"; */
</style>
