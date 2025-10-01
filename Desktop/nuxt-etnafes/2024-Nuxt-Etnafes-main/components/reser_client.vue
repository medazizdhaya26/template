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
                  >Reservation aux circuits
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >0</span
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
                  >Réservations aux hébergements
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >0</span
                  ></a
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
                  >Réservations Produits
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >0</span
                  ></a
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
                  >Mes points bonus
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >500 Pts</span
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
                        <input
                          class="form-control rounded-pill custom-input-width mt-2 ps-3 h-50 w-25 mb-3"
                          type="text"
                          placeholder="Chercher par hébergement , date :2021-12-10 ,code ..."
                        />
                        <div class="mb-3">
                          <div
                            class="overflow-auto text-start pb-2 border border-1 border-secondary"
                          >
                            <table class="table table-hover">
                              <thead>
                                <tr>
                                  <th scope="col">code</th>
                                  <th scope="col">Type Paiment</th>
                                  <th scope="col">Date</th>
                                  <th scope="col">Circuit</th>
                                  <th scope="col">Statut</th>
                                  <th scope="col">Prix</th>
                                  <th scope="col">Actions</th>
                                </tr>
                              </thead>
                              <tbody>
                                <tr>
                                  <th scope="row">1</th>
                                  <td>Mark</td>
                                  <td>Otto</td>
                                  <td>@mdo</td>
                                  <td>@mdo</td>
                                  <td>@mdo</td>
                                  <td>@mdo</td>
                                </tr>
                                <tr>
                                  <th scope="row">2</th>
                                  <td>Jacob</td>
                                  <td>Thornton</td>
                                  <td>@fat</td>
                                  <td>Jacob</td>
                                  <td>Thornton</td>
                                  <td>@fat</td>
                                </tr>
                                <tr>
                                  <th scope="row">3</th>
                                  <td colspan="2">Larry the Bird</td>
                                  <td>@twitter</td>
                                  <td colspan="2">Larry the Bird</td>
                                  <td>@twitter</td>
                                </tr>
                              </tbody>
                            </table>
                          </div>
                        </div>
                        <span class="ms-2"
                          >Aucune réservation pour le moment</span
                        >
                      </div>
                      <div v-else-if="selectedTab === 'tab2'" class="mx-3">
                        <input
                          class="form-control rounded-pill custom-input-width mt-2 ps-3 h-50 w-25 mb-3"
                          type="text"
                          placeholder="Chercher par hébergement , date :2021-12-10 ,code ..."
                        />
                        <span class="ms-2"
                          >Aucune réservation pour le moment</span
                        >
                      </div>
                      <div v-else-if="selectedTab === 'tab3'" class="mx-3">
                        <input
                          class="form-control rounded-pill custom-input-width mt-2 ps-3 h-50 w-25 mb-3"
                          type="text"
                          placeholder="Chercher par hébergement , date :2021-12-10 ,code ..."
                        />
                        <span class="ms-2"
                          >Aucune réservation produit pour le moment</span
                        >
                      </div>
                      <div v-else-if="selectedTab === 'tab4'" class="mx-3">
                        <span class="ms-2"
                          >Suite a votre inscription vous avez 500 points
                          bonus.</span
                        >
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
