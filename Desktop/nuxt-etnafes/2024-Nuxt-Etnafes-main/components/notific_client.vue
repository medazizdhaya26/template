<template>
  <!-- Contenu Continu -->
  <div class="container mt-4">
    <div class="row">
      <div class="col-md-12">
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
                  >Nouvelles agences</a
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
                  >Nouveaux hébergements</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tab3"
                  @click.enter="selectTab('tab3')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Nouveaux packs</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tab4"
                  @click.enter="selectTab('tab4')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Réservations packs</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tab5"
                  @click.enter="selectTab('tab5')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Réservations hébergements</a
                >
              </li>
            </ul>
          </div>
          <div class="card-body">
            <div class="tab-content">
              <div class="">
                <div class="imgheb">
                  <div class="lingalleryContainer">
                    <div class="lingallery w-100">
                      <div v-if="selectedTab === 'tab1'" class="mx-3">
                        <span class="ms-2"
                          >Nouvelles Agences à proximité de chez vous
                        </span>
                      </div>
                      <div v-else-if="selectedTab === 'tab2'" class="mx-3">
                        <span class="ms-2"
                          >Nouveaux Hebergements à proximité de chez vous</span
                        >
                      </div>
                      <div v-else-if="selectedTab === 'tab3'" class="mx-3">
                        <span class="ms-2">Nouveaux Packs à ne pas rater</span>
                      </div>
                      <div v-else-if="selectedTab === 'tab4'" class="mx-3">
                        <span class="ms-2"
                          >Liste de vos réservations aux packs disponibles</span
                        >
                      </div>
                      <div v-else-if="selectedTab === 'tab5'" class="mx-3">
                        <span class="ms-2"
                          >Liste de vos réservations aux hébergements
                          disponibles</span
                        >
                      </div>
                    </div>
                    <div>
                      <p style="padding: 20px; color: red">
                        Pas de notification pour le moment
                      </p>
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
  },
};
</script>
