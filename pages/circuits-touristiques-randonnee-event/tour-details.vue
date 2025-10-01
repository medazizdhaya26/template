<template>
  <div class="row">
    <div class="col-lg-7">
      <div
        class="container m-20 p-3 border border-light"
        style="max-width: 800px; margin-top: 80px; margin-right: 10px"
      >
        <div class="container text-center">
          <div class="container mt-4 border-bottom pb-0">
            <div class="row">
              <div class="col-sm-12 col-md-4 mb-3">
                <h1 class="mb-1" style="font-size: 16px">
                  <strong>Excursion à Dar Zaghouan</strong>
                </h1>
                <sup>Ville de Départ :<strong> Tunis, Tunisie</strong></sup>
              </div>
              <div class="col">
                <span
                  class="badge badge-success"
                  style="background-color: green; font-size: 10px"
                  >Nouveau Circuit</span
                >
              </div>
              <div class="col" style="font-size: 14px">
                <p class="d-flex align-items-center">
                  <strong>45.00DT</strong>
                  <sup class="m-1">/Personne</sup>
                </p>
              </div>
              <div class="col">
                <p class="mb-1 d-flex align-items-center">
                  <img
                    src="~assets/people.png"
                    alt="people"
                    class="custom-img"
                    style="width: 20px"
                  />
                  <strong> 20</strong><sup> Disponible</sup>
                </p>
              </div>
            </div>
          </div>

          <div class="container text-center border-bottom pb-2 m-3">
            <div class="row">
              <div class="col-sm-12 col-md-4 mb-3">
                <div class="d-flex align-items-center">
                  <p class="text-underlined mb-0" style="font-size: 12px">
                    <strong>Type de l'expérience:</strong>
                  </p>
                  <h6 class="mt-2 m-1" style="font-size: 12px">
                    <strong>Randonnée</strong>
                  </h6>
                </div>
              </div>
              <div class="col" style="font-size: 14px">
                <img
                  src="~assets/hour.png"
                  alt="clock"
                  style="width: 15px"
                /><strong>12 Heures </strong>
              </div>
              <div class="col">
                <p
                  class="mb-1 d-flex align-items-center"
                  style="font-size: 14px"
                >
                  <img
                    src="~assets/calander.png"
                    alt="calendar"
                    class="custom-img"
                    style="width: 20px"
                  />
                  <strong>2024-07-21</strong>
                </p>
              </div>
              <div class="col">
                <p
                  class="mb-1 d-flex align-items-center"
                  style="font-size: 14px"
                >
                  <img
                    src="~assets/mood.png"
                    alt="mood"
                    class="custom-img"
                    style="width: 20px"
                  />
                  <strong>Moyen</strong>
                </p>
              </div>
            </div>
          </div>
        </div>
        <div class="border-bottom pb-3 d-flex justify-content-center">
          <img
            src="~assets/zaghouen.webp"
            alt="Excursion Image"
            class="img-fluid mb-3"
            style="width: 600px"
          />
        </div>
        <!-- Description Section -->
        <div class="row">
          <div class="col text-left border-bottom pb-3">
            <h6 class="mb-3 border-bottom border-danger pb-2">Description</h6>

            <p>
              <small
                >Le Dimanche, 15 Octobre 2023: Excursion à Dar Zaghouan,
                Montagne de Zaghouan, Le temple des Eaux, Lac Sidi Medyen,
                Médina de Zaghouan</small
              >
            </p>
          </div>
        </div>

        <!-- Programme Section -->
        <div class="row mt-4">
          <div class="col text-left border-bottom pb-3">
            <h6 class="mb-3 border-bottom border-danger pb-2">Programme</h6>
            <div>
              <h6>Excursion à Dar Zaghouan</h6>
              <!-- <small>
                {{
                  showLessText
                    ? text.substring(0, maxLength) + (showEllipsis ? "" : "...")
                    : text
                }}
              </small> -->
            </div>
            <!-- <span
              v-if="showEllipsis"
              @click="toggleText"
              class="expand-text text-underlined"
            >
              {{ showLessText ? "Voir plus" : "Voir moins" }}...
            </span> -->
          </div>
        </div>

        <!-- Logements Section -->
        <div class="row mt-4">
          <div class="col text-left border-bottom pb-3">
            <h6 class="mb-3 border-bottom border-danger pb-2">
              Logements inclus dans ce pack
            </h6>
            <p>
              Pas de logement pour le moment! Verifier la page Etnafes Libre
              pour voir d'autre.
            </p>
          </div>
        </div>

        <!-- Produits Artisanaux Section -->
        <div class="row mt-4">
          <div class="col text-left">
            <h6 class="mb-3 border-bottom border-danger pb-2">
              Les produits Artisanaux relatifs aux zones touristiques
            </h6>
            <p>
              Pas de produit pour le moment! D'autres articles artisanaux sont
              disponibles sur la page.
              <NuxtLink to="/guest">Artisans</NuxtLink>
            </p>
          </div>
        </div>
        <!-- Produits Artisanaux Section -->
        <div class="row mt-4">
          <div class="col text-left">
            <h6 class="mb-3 border-bottom border-danger pb-2">
              Les zones touristiques incluses dans ce pack
            </h6>
          </div>
        </div>
        <div class="row mt-4">
          <div class="col text-left">
            <h6 class="mb-3 border-bottom border-danger pb-2">Assurance</h6>
            <p>Frais d'assurance</p>
          </div>
        </div>
        <button
          class="btn btn-sm btn-success btn-lg mx-auto d-lg-none d-md-block fixed-bottom"
        >
          Je passe au payment <i class="bi bi-arrow-right-circle"></i>
        </button>
      </div>
    </div>
    <div class="col-lg-5">
      <div class="col-12">
        <div class="container" style="max-width: 800px; margin-top: 120px">
          <div
            style="
              justify-content: center;
              align-items: center;
              display: flex;
              text-align: center;
            "
            class="border-bottom pb-4 m-4"
          >
            <NuxtLink to="/organisateur-voyage-circuit-randonnee-event">
              <img src="~assets/hedi.jpg" alt="hedi" style="width: 60px" />
            </NuxtLink>
            <div
              style="display: flex; flex-direction: column; margin-left: 8px"
            >
              <span>
                <sup>رحلات هادى للسياحة</sup>
              </span>
              <span>
                <sup class="text-color-blue">membre depuis:23-09-22</sup>
              </span>
            </div>
          </div>

          <div
            style="justify-content: center; align-items: center; display: flex"
          >
            <button class="btn btn-success d-flex justify-content-center">
              Je passe ma commande
            </button>
          </div>
          <div>
            <Map />
          </div>
        </div>
      </div>
      <ImgModal />
    </div>
  </div>
</template>
<script lang="ts">
import { defineComponent } from "vue";

export default defineComponent({
  data() {
    return {
      showLessText: false,
    };
  },
  methods: {
    toggleText() {
      this.showLessText = !this.showLessText;
    },
  },
});
</script>
<style scoped>
.text-underlined {
  text-decoration: underline;
}

.expand-text {
  color: rgb(9, 80, 14);
  cursor: pointer;
}
</style>
