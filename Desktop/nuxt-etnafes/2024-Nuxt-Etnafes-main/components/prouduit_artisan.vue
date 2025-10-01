<template>
  <!-- Contenu Continu -->
  <div class="container mt-4">
    <div class="row">
      <div class="col-md-12">
        <button
          type="button"
          class="btn btn-outline-success my-3"
          style="border-radius: 18px 0px"
          @click="goToAjoutProduit"
        >
          + Nouveau Produit
        </button>
        <div class="card">
          <div class="tab">
            <ul class="nav nav-tabs">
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
                  >Mes produits
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger"
                    >0
                    </span
                  ></a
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
                  >Réservations Produits
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger"
                    >0</span
                  ></a
                >
              </li>
            </ul>
          </div>
          <div class="card-body w-100">
            <div class="tab-content">
              <div class="">
                <div class="imgheb">
                  <div class="lingalleryContainer">
                    <div class="lingallery w-100">
                      <div v-if="selectedTab === 'tab1'" class="mx-3">
                        <!--span class="ms-2" style="padding: 20px; color: red"
                          >Vous n'avez aucun produit disponible pour le
                          moment.</span
                        -->
                        <Table_produit/>
                      </div>
                      <div v-else-if="selectedTab === 'tab2'" class="mx-3">
                        <input
                          class="form-control rounded-pill custom-input-width mt-2 ps-3 h-50 w-25 mb-3"
                          type="text"
                          placeholder="Chercher par hébergement , date :2021-12-10 ,code ..."
                        />
                        <span class="ms-2" style="padding: 20px; color: red"
                          >Aucune réservation pour le moment</span
                        >
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
<script>
export default {
  data() {
    return {
      isVisible: false,
      selectedTab: "tab1",
    };
  },
  methods: {
    selectTab(tab) {
      this.selectedTab = tab;
    },
    goToAjoutProduit() {
      this.$router.push('/components/ajout-produit-artisan'); // Modify the route path according to your setup
    },
  },
};
</script>
