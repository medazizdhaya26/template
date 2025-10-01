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
                  >Pack</a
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
                  >Hébergement</a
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
                  >Produit</a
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
                        <span class="ms-2">Aucun pack sur votre favoris </span>
                      </div>
                      <div v-else-if="selectedTab === 'tab2'" class="mx-3">
                        <span class="ms-2"
                          >Aucun hébérgement sur votre favoris</span
                        >
                      </div>
                      <div v-else-if="selectedTab === 'tab3'" class="mx-3">
                        <span class="ms-2"
                          >Aucun Produit sur votre favoris</span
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
  },
};
</script>
