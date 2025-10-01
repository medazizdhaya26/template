<template>
  <!-- Utilisation de Bootstrap 5 pour la mise en page -->
  <!-- Ajout du lien vers Bootstrap CDN -->
  <!-- <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
    crossorigin="anonymous"
  /> -->

  <!-- Utilisation des composants Bootstrap -->

  <!-- Contenu principal avec grille Bootstrap -->
  <div class="container mt-md-5">
    <div class="row m-0">
      <div class="col-md-8 my-3">
        <!-- Carte Bootstrap pour afficher les détails -->
        <div class="card border-0">
          <div class="card-body p-0">
            <!-- Titre -->
            <h2 class="card-title ms-4" style="color: rgb(44, 62, 80)">
              Dar Hassine Allani <span>/par chambre</span>
            </h2>
            <!-- Infos sur les chambres -->
            <p class="card-text ms-3">
              9 Voyageurs -- 9 places disponibles 1 chambre à deux
              <span>2 chambre à trois</span>
            </p>
            <!-- Prix par nuit -->
            <p class="card-text ms-3">299.000 DT/Nuit</p>
            <!-- Onglets Bootstrap -->
            <div class="tab">
              <div>
                <ul class="nav nav-tabs nav-justified">
                  <li class="nav-link">
                    <a
                      to="#tab1"
                      @click.enter="selectTab('tab1')"
                      class="nav-link btn active"
                      id="home-tab"
                      data-bs-toggle="tab"
                      data-bs-target="#home"
                      type="button"
                      role="tab"
                      aria-controls="home"
                      aria-selected="true"
                      >Photos</a
                    >
                  </li>
                  <li class="nav-link">
                    <a
                      to="#tab2"
                      @click.enter="selectTab('tab2')"
                      class="nav-link btn"
                      id="profile-tab"
                      data-bs-toggle="tab"
                      data-bs-target="#profile"
                      type="button"
                      role="tab"
                      aria-controls="profile"
                      aria-selected="false"
                      >360°</a
                    >
                  </li>
                  <li class="nav-item">
                    <a
                      to="#tab2"
                      @click.enter="selectTab('tab3')"
                      class="nav-link btn"
                      id="profile-tab"
                      data-bs-toggle="tab"
                      data-bs-target="#profile"
                      type="button"
                      role="tab"
                      aria-controls="profile"
                      aria-selected="false"
                      >Vidéo</a
                    >
                  </li>
                </ul>
              </div>
              <div class="tab-content">
                <div class="">
                  <div class="imgheb">
                    <div class="lingalleryContainer">
                      <div class="lingallery mt-3" style="width: 100%">
                        <figure class="align-content-center">
                          <div v-if="selectedTab === 'tab1'" class="mx-3">
                            <Slide />
                          </div>
                          <div
                            v-else-if="selectedTab === 'tab2'"
                            class="mx-3 my-2"
                          >
                            <tours />

                            <button @click="toggleFullscreen">
                              Afficher le composant en plein écran
                            </button>
                            <component
                              :is="componentToRender"
                              class="component"
                              :class="{ fullscreen: isFullscreen }"
                            ></component>
                          </div>
                          <div
                            v-else-if="selectedTab === 'tab3'"
                            class="mx-3 my-2"
                          >
                            <Video />
                          </div>
                        </figure>
                      </div>
                    </div>
                  </div>
                  <p
                    v-if="selectedTab === 'tab1'"
                    style="
                      margin-top: 15px;
                      padding-left: 20px;
                      padding-right: 20px;
                      padding-bottom: 20px;
                    "
                  >
                    Dar Hassine Allani est une magnifique demeure en Tunisie,
                    représentant un bel exemple de l'architecture
                    arabo-musulmane du XVIIIe siècle. Transformée en musée, elle
                    offre aux visiteurs une expérience unique au cœur du circuit
                    touristique de la Médina de Kairouan. Avec son histoire
                    riche et ses détails architecturaux impressionnants, le
                    Musée Dar Hassine Allani transporte les visiteurs dans le
                    passé glorieux de la région, offrant ainsi une expérience
                    culturelle inoubliable.
                  </p>
                </div>
              </div>
            </div>
            <div class="container">
              <!-- Autres détails de la chambre -->
              <div
                class="row mt-4"
                style="
                  border: 1px solid rgb(203, 202, 202);
                  margin-bottom: 10px;
                "
              >
                <div class="col-md-4">
                  <!-- Miniature de la chambre -->
                  <Slide_mini />
                </div>
                <div class="col-md-4">
                  <!-- Infos sur la chambre -->
                  <p>
                    <img
                      loading="lazy"
                      src="~assets/maison_dhote/bed-etnafes.png"
                      alt=""
                    />
                    2 lit(s)
                  </p>
                  <p>
                    <img
                      loading="lazy"
                      src="~assets/maison_dhote/person-male-etnafes.png"
                      alt="nombre-personnes"
                    />
                  </p>
                  <p>Suite Zakia</p>
                </div>
                <div class="col-md-4">
                  <!-- Bouton de réservation -->
                  <button
                    @click="activerDeuxiemeBouton"
                    type="submit"
                    class="btn rounded-pill text-white"
                    style="background-color: #14452f"
                  >
                    Réserver chambre
                  </button>
                  <br />
                  <i
                    class="bi bi-tag mt-2"
                    style="color: #14452f; font-size: 1.5em"
                  ></i>
                  <span class="ms-2">299.00 DT</span>
                </div>
              </div>
            </div>

            <!-- Équipements de la chambre -->
            <div class="row mt-4">
              <div class="col-md-12">
                <h5>Equipements</h5>
                <span
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/bath.png"
                    title="Salle de bain"
                    alt="Salle de bain"
                  />
                  Salle de bain</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/tumble-dry.png"
                    title="Lave linge"
                    alt="Lave linge"
                  />
                  Lave linge</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/heating.png"
                    title="Chauffage"
                    alt="Chauffage"
                  />
                  Chauffage</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/air-conditioner.png"
                    title="Climatisation"
                    alt="Climatisation"
                  />
                  Climatisation</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/water-heater.png"
                    title="Eau chaude"
                    alt="Eau chaude"
                  />
                  Eau chaude</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/computer.png"
                    title="Espace de travail"
                    alt="Espace de travail"
                  />
                  Espace de travail pour ordinateur</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/Espace-enfant.png"
                    title="Espace enfant"
                    alt="Espace enfant"
                  />
                  Espace pour enfant</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/wifi.png"
                    title="wifi"
                    alt="wifi"
                  />
                  Wi-fi</span
                >
                <span class="ms-3"
                  ><img
                    loading="lazy"
                    src="~assets/maison_dhote/kitchen.png"
                    title="Cuisine"
                    alt="Cuisine"
                  />
                  Cuisine</span
                >
              </div>
            </div>
          </div>
          <div class="mx-2 my-4">
            <Map />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import PackagesCard from "@/components/PackagesCard.vue";
import Video from "~/components/360Video.vue";
import VR from "~/components/ImageVR.vue";
import tour from "~/components/tours.vue";

export default {
  components: {
    PackagesCard,
    Video,
    VR,
  },
  data() {
    return {
      dateRange: "",
      startDate: "",
      endDate: "",
      isDatePickerVisible: false,
      isVisible: false,
      selectedTab: "tab1",
      dateDepart: null,
      dateArrivee: null,
      selectedPays: null,
      paysList: [],

      isFullscreen: false,
      componentToRender: null,
    };
  },
  methods: {
    toggleFullscreen() {
      this.isFullscreen = !this.isFullscreen;
      this.componentToRender = tour; // Remplacez par le nom de votre composant
    },
    showDatePicker() {
      this.isDatePickerVisible = true;
    },
    hideDatePicker() {
      this.isDatePickerVisible = false;
    },
    handleChange() {
      this.dateRange = `${this.startDate} - ${this.endDate}`;
    },
    setStartDate(event) {
      this.startDate = event.target.value;
      this.dateRange = `${this.startDate} - ${this.endDate}`;
    },
    setEndDate(event) {
      this.endDate = event.target.value;
      this.dateRange = `${this.startDate} - ${this.endDate}`;
    },
    selectTab(tab) {
      this.selectedTab = tab;
    },
    onSubmit() {
      if (this.$refs.form.validate()) {
        // Envoyer les données à la base de données
        const data = {
          dateDepart: this.dateDepart,
          dateArrivee: this.dateArrivee,
        };

        // Axios ou une autre bibliothèque HTTP
        axios
          .post("/api/users", data)
          .then(() => {
            // Succès
            this.$router.push("/users");
          })
          .catch((error) => {
            // Erreur
            console.log(error);
          });
      }
      // Envoyer les données à la base de données
      const data = {
        pays: this.selectedPays,
      };
    },
  },
  mounted() {
    // Rendre le div visible une fois la page chargée
    this.isVisible = true;
  },
};
</script>
<style>
@import "@/assets/css/bootstrap.min.css";
@import "@/public/lib/owlcarousel/assets/owl.carousel.min.css";
@import "@/public/lib/lightbox/css/lightbox.min.css";

.component {
  display: none;
}

.fullscreen {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 1000;
  padding: 20px;
}
</style>
