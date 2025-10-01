<template>
  <!-- Utilisation de Bootstrap 5 pour la mise en page -->
  <!-- Ajout du lien vers Bootstrap CDN -->
  <!-- <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
    crossorigin="anonymous"
  /> -->
  <!-- Contenu principal avec grille Bootstrap -->
  <div class="container mt-md-5">
    <div class="row m-0">
      <div class="col-md-8 my-3">
        <!-- Carte Bootstrap pour afficher les détails -->
        <div class="card border-1">
          <div class="card-body p-0">
            <!-- Titre -->
            <h2 class="card-title ms-4 mt-5 text-primary">
              Dar Hassine Allani <span>/par chambre</span>
            </h2>
            <!-- Infos sur les chambres -->
            <p class="card-text ms-3">
              9 Voyageurs -- 9 places disponibles -- 1 chambre à deux -- 2 chambre à trois -- <strong>299.000 DT/Nuit</strong>
            </p>

            <!-- Onglets Bootstrap -->
            <div >
              <div class="">
                <ul class="nav nav-tabs nav-justified row col-lg-4">
                  <div class="col-ms-3"></div>
                  <li class="nav-link col-sm-3">
                    <Nuxtlink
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
                      >Photos</Nuxtlink>
                  </li>
                  <li class="nav-link col-sm-3">
                    <Nuxtlink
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
                      >360°</Nuxtlink>
                  </li>
                  <li class="nav-item col-sm-3">
                    <Nuxtlink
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
                      >Vidéo</Nuxtlink>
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

      <!-- Carte Bootstrap pour la carte interactive (à droite sur les grandes écrans) -->
      <div
        class="col-md-4 d-none d-lg-block bottom-0 end-0 position-fixed z-index-1"
        style="top: 10px; margin-top: 80px"
      >
        <div
          class="card border border-2 border-secondary sticky-top"
          style="top: 60px"
        >
          <div class="card-body">
            <!-- Formulaire de réservation -->
            <form>
              <p class="row m-0 w-100 fw-bolder">
                Dar Hassine Allani : Réservation par chambre
              </p>
              <p class="ml-3 ms-4">Aucune chambre sélectionnée...</p>
              <div class="mb-3">
                <label for="dateRange" class="form-label"
                  >Sélectionner la période</label
                >
                <input
                  type="text"
                  class="form-control"
                  id="dateRange"
                  v-model="dateRange"
                  @focus="showDatePicker"
                  @input="handleChange"
                  placeholder="Sélectionner la période"
                />
                <!-- Affichage du sélecteur de date si nécessaire -->
                <div v-if="isDatePickerVisible" class="date-picker">
                  <input
                    type="date"
                    class="form-control"
                    v-model="startDate"
                    @change="setStartDate"
                  />
                  <input
                    type="date"
                    class="form-control"
                    v-model="endDate"
                    @change="setEndDate"
                  />
                </div>
              </div>
              <!-- Bouton de réservation    -->
              <button
                @click="fonctionDuDeuxiemeBouton"
                :disabled="!deuxiemeBoutonActif"
                type="button"
                class="btn btn-success btn-block mt-3"
              >
                Continuer
              </button>
            </form>

            <!-- Total et détails de la réservation -->
            <hr class="hr hr-secondary" />
            <div class="mt-4">
              <h3 class="text-dark">Total: 0.00 TND</h3>
              <p>Détails: 0 nuits, 0 Personnes</p>
            </div>
          </div>
        </div>
      </div>
      <div
        class="col-md-4 d-none d-lg-block bottom-0 end-0 position-fixed z-index-1"
        style="top: 540px"
      >
        <div class="sticky-top" style="top: 430px">
          <div class="">
            <h4 class="dark-grey-text text-center">
              <img
                loading="lazy"
                src="~/assets/maison_dhote/profil/prof-dar-hssine.jpg"
                alt="photo-hebergement"
                class="rounded-circle"
                style="width: 15%"
              />
              <strong>Hébergé par allani hassine </strong>
              <br />
              <div class="row mt-2">
                <div class="col-sm-12 col-xs-3">
                  <center>
                    <label
                      style="color: black; font-size: 13px; font-weight: normal"
                      >Statut du profil</label
                    >
                    <span>
                      <i
                        class="tim-icons icon-check-2"
                        style="color: rgb(98, 176, 98)"
                      ></i>
                      <span style="color: rgb(98, 176, 98)">Vérifié</span>
                    </span>
                  </center>
                </div>
              </div>
            </h4>
          </div>
        </div>
      </div>
      <!-- Code pour désactiver la position fixe sur les écrans mobiles -->
      <div class="container d-lg-none">
        <!-- Carte de l'hébergement -->
        <div class="card border border-0 mb-2 border-secondary">
          <div class="card-body">
            <h4 class="dark-grey-text text-center">
              <img
                loading="lazy"
                src="~/assets/maison_dhote/profil/prof-dar-hssine.jpg"
                alt="photo-hebergement"
                class="rounded-circle"
                style="width: 15%"
              />
              <strong>Hébergé par allani hassine </strong>
              <br />
              <div class="row mt-2">
                <div class="col-sm-12 col-xs-3">
                  <center>
                    <label
                      style="color: black; font-size: 13px; font-weight: normal"
                      >Statut du profil</label
                    >
                    <span>
                      <i
                        class="tim-icons icon-check-2"
                        style="color: rgb(98, 176, 98)"
                      ></i>
                      <span style="color: rgb(98, 176, 98)">Vérifié</span>
                    </span>
                  </center>
                </div>
              </div>
            </h4>
          </div>
        </div>
      </div>

      <button
        @click="ouvrirFenetreFlottante"
        :disabled="!deuxiemeBoutonActif"
        class="btn btn-sm btn-success btn-lg mx-auto d-lg-none d-md-block fixed-bottom"
        id="rservation"
        data-bs-toggle="modal"
        data-bs-target="#modal-form"
      >
        Réservation maintenant
        <i class="bi bi-arrow-right-circle"></i>
      </button>
      <!-- Fenêtre flottante -->
      <Reservation_maison />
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
      deuxiemeBoutonActif: false,
      fenetreFlottanteOuverte: false,
      isFullscreen: false,
      componentToRender: null,
    };
  },
  methods: {
    toggleFullscreen() {
      this.isFullscreen = !this.isFullscreen;
      this.componentToRender = tour; // Remplacez par le nom de votre composant
    },
    // Méthode pour activer le deuxième bouton
    activerDeuxiemeBouton() {
      this.deuxiemeBoutonActif = true;
    },
    // Méthode pour ouvrir la fenêtre flottante
    ouvrirFenetreFlottante() {
      if (this.deuxiemeBoutonActif) {
        this.fenetreFlottanteOuverte = true;
      }
    },
    // Méthode à exécuter lorsque vous voulez réserver
    reserver() {
      // Ajoutez ici toute logique que vous souhaitez exécuter lors de la réservation
      console.log("Réservation effectuée !");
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


document.addEventListener("DOMContentLoaded", function() {
    const pages = document.querySelectorAll('.page-item');
    const contents = document.querySelectorAll('.content');
    let currentPage = 2;

    function showPage(page) {
        currentPage = page;
        contents.forEach((content, index) => {
            if (index === page - 1) {
                content.classList.add('active');
            } else {
                content.classList.remove('active');
            }
        });
        pages.forEach((pageItem, index) => {
            if (index === page || (index === 0 && page === 1) || (index === pages.length - 1 && page === pages.length - 2)) {
                pageItem.classList.add('active');
            } else {
                pageItem.classList.remove('active');
            }
        });
    }

    pages.forEach((pageItem, index) => {
        if (index > 0 && index < pages.length - 1) {
            pageItem.addEventListener('click', function() {
                showPage(index);
            });
        }
    });

    document.getElementById('prev-page').addEventListener('click', function() {
        if (currentPage > 1) {
            showPage(currentPage - 1);
        }
    });

    document.getElementById('next-page').addEventListener('click', function() {
        if (currentPage < contents.length) {
            showPage(currentPage + 1);
        }
    });

    showPage(2); // Show the first page by default
});



</script>
<style>
/* @import "@/assets/css/bootstrap.min.css"; */
@import "@/public/lib/owlcarousel/assets/owl.carousel.min.css";
@import "@/public/lib/lightbox/css/lightbox.min.css";
/* @import "@/assets/css/style.css"; */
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
