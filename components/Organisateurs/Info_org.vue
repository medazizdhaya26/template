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
                  to="#tabb1"
                  @click.enter="selectTab('tabb1')"
                  class="nav-link btn active"
                  id="home-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#home"
                  type="button"
                  role="tab"
                  aria-controls="home"
                  aria-selected="true"
                  >Profile Agence</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tabb2"
                  @click.enter="selectTab('tabb2')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Ajouter un pack</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tabb3"
                  @click.enter="selectTab('tabb3')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Ajouter une agence</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tabb4"
                  @click.enter="selectTab('tabb4')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Mes Packs<span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >0</span
                  ></a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tabb5"
                  @click.enter="selectTab('tabb5')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Mes Agences<span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >0</span
                  ></a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tabb6"
                  @click.enter="selectTab('tabb6')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Mes réservations<span
                    class="d-inline-block p-1 fw-bold lh-1 text-center nowrap align-baseline rounded bg-danger text-white"
                    >0</span
                  ></a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#tabb7"
                  @click.enter="selectTab('tabb7')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Statistiques</a
                >
              </li>
            </ul>
          </div>
          <div class="row m-0 w-100">
            <div class="col-md-12">
              <div class="">
                <div class="card-body">
                  <div class="form">
                    <div class="lingallery w-100">
                      <div v-if="selectedTab === 'tabb1'">
                        <div class="row m-0 w-100 mx-3">
                          <div class="col-md-12 text-left mb-3">
                            <label
                              >Présentation
                              <span class="text-danger"> *</span>
                            </label>
                            <textarea
                              placeholder="Ecrire quelques lignes de présentation qui apparaitront sur votre page dédiée"
                              name="présentation"
                              class="w-100 h-100 max-height-80 p-2 border border-0 border-dark resize-none lh-2 border-bottom"
                            ></textarea>
                          </div>
                        </div>
                        <div class="row mx-0 mt-4 w-100">
                          <div class="col-md-4">
                            <div>
                              <label>
                                Image de profil
                                <span class="text-danger"> *</span>
                              </label>
                              <div>
                                <img
                                  loading="lazy"
                                  width="100%"
                                  src="~assets/carte-professionnel-vide-etnafes-tn.png"
                                  alt="profile-image"
                                  role="button"
                                  tabindex="0"
                                />
                              </div>
                            </div>
                            <button
                              type="submit"
                              fill=""
                              class="btn btn-primary my-3"
                            >
                              Modifier
                            </button>
                          </div>
                        </div>
                      </div>
                      <div v-else-if="selectedTab === 'tabb2'" class="mx-3">
                        <input
                          class="form-control rounded-pill custom-input-width mt-2 ps-3 h-50 w-25 mb-3"
                          type="text"
                          placeholder="Chercher par hébergement , date :2021-12-10 ,code ..."
                        />
                        <span class="ms-2"
                          >Aucune réservation pour le moment</span
                        >
                      </div>
                      <div v-else-if="selectedTab === 'tabb3'" class="mx-3">
                        <div class="">
                          <div>
                            Remarque( <span class="text-danger"> *</span> :
                            Champ obligatoire.)
                          </div>
                          <div class="row m-0 w-100">
                            <div class="col-md-4 pr-md-1 text-left">
                              <label>
                                Agence/Entreprise
                                <span class="text-danger"> *</span>
                              </label>
                              <div class="form-group">
                                <input
                                  aria-describedby="addon-right addon-left"
                                  placeholder="Nom agence/entreprise"
                                  class="form-control"
                                />
                              </div>
                            </div>

                            <div class="col-md-4 pr-md-1 text-left">
                              <label>
                                Adresse <span class="text-danger"> *</span>
                              </label>
                              <div class="form-group">
                                <input
                                  aria-describedby="addon-right addon-left"
                                  placeholder="Nom agence/entreprise"
                                  class="form-control"
                                />
                              </div>
                            </div>
                            <div class="col-md-4 pr-md-1 text-left">
                              <label>
                                Téléphone <span class="text-danger"> *</span>
                              </label>
                              <div class="form-group">
                                <input
                                  aria-describedby="addon-right addon-left"
                                  placeholder="Téléphone"
                                  class="form-control"
                                />
                              </div>
                            </div>
                          </div>
                          <div class="row m-0 w-100 mt-2">
                            <div class="col-md-4 pr-md-1 text-left">
                              <label>
                                Email <span class="text-danger"> *</span>
                              </label>
                              <div class="form-group">
                                <input
                                  aria-describedby="addon-right addon-left"
                                  placeholder="Email"
                                  class="form-control"
                                />
                              </div>
                            </div>
                            <div class="col-md-4 pr-md-1 text-left">
                              <label>
                                Ville <span class="text-danger"> *</span>
                              </label>
                              <div class="form-group">
                                <input
                                  aria-describedby="addon-right addon-left"
                                  placeholder="Ville"
                                  class="form-control"
                                />
                              </div>
                            </div>
                            <div class="col-md-4 pr-md-1 text-left">
                              <label class="custom-file-upload">
                                logo <span class="text-danger"> *</span>
                                <br class="mb-2" />
                                <input
                                  aria-label="label"
                                  name="logo"
                                  type="file"
                                  accept="image/x-png, image/gif, image/jpeg, image/webp"
                                  class="input-file d-none"
                                />
                                <img
                                  src="~assets/add-image.png"
                                  alt=""
                                  class="hideWeb"
                                />
                              </label>
                            </div>
                          </div>
                          <div class="d-none d-lg-block w-25">
                            <div class="row m-0 w-50 my-3">
                              <button
                                type="submit"
                                fill=""
                                class="btn btn-primary"
                                style="margin-left: 10px; border-radius: 6px"
                              >
                                Suivant
                              </button>
                            </div>
                          </div>
                          <div class="d-lg-none">
                            <div class="row m-0 w-50 my-3">
                              <button
                                type="submit"
                                fill=""
                                class="btn btn-primary"
                                style="margin-left: 10px; border-radius: 6px"
                              >
                                Suivant
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div v-else-if="selectedTab === 'tabb4'" class="mx-3">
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
                      <div v-else-if="selectedTab === 'tabb5'" class="mx-3">
                        <span class="ms-2"
                          >Suite a votre inscription vous avez 400 points
                          bonus.</span
                        >
                        <div>
                          <p style="padding: 20px; color: red">
                            Pas de notification pour le moment
                          </p>
                        </div>
                      </div>
                      <div v-else-if="selectedTab === 'tabb6'" class="mx-3">
                        <span class="ms-2"
                          >Suite a votre inscription vous avez 600 points
                          bonus.</span
                        >
                        <div>
                          <p style="padding: 20px; color: red">
                            Pas de notification pour le moment
                          </p>
                        </div>
                      </div>
                      <div v-else-if="selectedTab === 'tabb7'" class="mx-3">
                        <span class="ms-2"
                          >Suite a votre inscription vous avez 700 points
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
      selectedTab: "tabb1",
    };
  },
  methods: {
    selectTab(tabb) {
      this.selectedTab = tabb;
    },
  },
};
</script>
