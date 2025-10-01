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
                  to="#hebr1"
                  @click.enter="selectTab('hebr1')"
                  class="nav-link btn active"
                  id="home-tab"
                  data-bs-toggle="hebr"
                  data-bs-target="#home"
                  type="button"
                  role="hebr"
                  aria-controls="home"
                  aria-selected="true"
                  >Reservation Pack
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >0</span
                  ></a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#hebr2"
                  @click.enter="selectTab('hebr2')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="hebr"
                  data-bs-target="#profile"
                  type="button"
                  role="hebr"
                  aria-controls="profile"
                  aria-selected="false"
                  >Réservations aux hébergements
                  <span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >1</span
                  ></a
                >
              </li>
            </ul>
          </div>
          <div class="card-body w-100">
            <div class="tab-content">
              <div class="imgheb">
                <div class="lingalleryContainer">
                  <div class="lingallery w-100">
                    <div v-if="selectedTab === 'hebr1'" class="mx-3">
                      <span class="ms-2"
                        >Vous n'avez aucune réservation jusqu'au moment.</span
                      >
                    </div>
                    <div v-else-if="selectedTab === 'hebr2'" class="mx-3">
                      <div class="tabpanel">
                        <div class="row">
                          <div class="col-md-12">
                            <input
                              aria-label="label"
                              type="text"
                              placeholder="Chercher une réservation: exemple par date: 2020-10-01"
                              style="
                                border: 1px solid rgb(235, 235, 235);
                                width: 100%;
                                height: 30px;
                                margin-top: 15px;
                              "
                            />
                          </div>
                          <br />
                          <div
                            v-if="numberOfPayement > 0"
                            class="table-responsive text-left border border-1 border-dark"
                          >
                            <table class="table table-hover">
                              <thead>
                                <tr>
                                  <th scope="col">Code</th>
                                  <th scope="col">HÉBERGEMENT</th>
                                  <th scope="col">Date</th>
                                  <th scope="col">Voyageur</th>
                                  <th scope="col">Prix</th>
                                  <th scope="col"><center>Actions</center></th>
                                  <th scope="col">Payée</th>
                                </tr>
                              </thead>
                              <tbody>
                                <tr>
                                  <td>RLjbY23v</td>
                                  <td>Palais Harran قصر الحران</td>
                                  <td>2023-07-18</td>
                                  <td>med ali</td>
                                  <td>300</td>
                                  <td>
                                    <a href="">
                                      <i
                                        title="Consulter l'hébergement"
                                        class="fab fa-telegram-plane me-3 text-success"
                                      ></i>
                                    </a>
                                  </td>
                                  <td>
                                    <i
                                      title="Réservation payée"
                                      class="bi bi-check2"
                                      style="color: rgb(98, 176, 98)"
                                    ></i>
                                  </td>
                                </tr>
                              </tbody>
                            </table>
                          </div>
                          <div v-else-if="numberOfPayement === 0">
                            <span class="ms-2"
                              >Vous n'avez aucune réservation jusqu'au
                              moment..........</span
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
        <div class="container">
          <div class="col-md-12">
            <i
              title="Delete reservation"
              class="bi bi-trash"
              style="opacity: 0.4; color: rgb(253, 93, 147)"
            ></i>
            <span style="color: rgb(112, 126, 148); font-size: 13px"
              >La suppression d'une réservation sera impossible si le voyageur a
              déja payé.</span
            >
            <br />
            <br />
            <i
              title="Réservation payée"
              class="bi bi-check2"
              style="color: rgb(98, 176, 98)"
            ></i>
            <span style="color: rgb(112, 126, 148); font-size: 13px"
              >Le voyageur a payé sa réservation.</span
            >
            <br />
            <br />
            <i class="bi bi-exclamation-circle"></i>
            <span style="color: rgb(112, 126, 148); font-size: 13px"
              >Le voyageur n'a pas encore payé sa réservation.</span
            >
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
      selectedTab: "hebr1",
      numberOfPayement: 3,
    };
  },
  methods: {
    selectTab(hebr) {
      this.selectedTab = hebr;
    },
  },
};
</script>
