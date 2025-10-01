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
                  to="#fill1"
                  @click.enter="selectTab('fill1')"
                  class="nav-link btn active"
                  id="home-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#home"
                  type="button"
                  role="tab"
                  aria-controls="home"
                  aria-selected="true"
                  >Profil Agence</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#fill2"
                  @click.enter="selectTab('fill2')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Mes Filiales ( Agences )</a
                >
              </li>
              <li class="nav-link">
                <a
                  to="#fill3"
                  @click.enter="selectTab('fill3')"
                  class="nav-link btn"
                  id="profile-tab"
                  data-bs-toggle="tab"
                  data-bs-target="#profile"
                  type="button"
                  role="tab"
                  aria-controls="profile"
                  aria-selected="false"
                  >Ajouter Entreprise</a
                >
              </li>
            </ul>
          </div>
          <div class="row m-0 w-100">
            <div class="col-md-12">
              <div class="">
                <div class="">
                  <div class="form">
                    <div class="lingallery w-100">
                      <div v-if="selectedTab === 'fill1'" class="mx-3">
                        <div>
                          <p style="padding: 20px; color: red">
                            Actuellement, vous ne disposez d'aucun pack.
                          </p>
                        </div>
                      </div>
                      <div v-else-if="selectedTab === 'fill2'" class="mx-3">
                        <div>
                          <div class="text-danger">
                            Pour commencer à ajouter des packs, veuillez
                            enregistrer votre entreprise ou agence via
                            l'interface Ajouter Entreprise.
                            <div class="card-header">
                              <ul class="nav nav-tabs card-header-tabs">
                                <li class="nav-item">
                                  <a
                                    role="tab"
                                    aria-selected="true"
                                    aria-setsize="1"
                                    aria-posinset="1"
                                    href="#"
                                    target="_self"
                                    class="nav-link active"
                                    >Ajouter Entreprise</a
                                  >
                                </li>
                              </ul>
                            </div>
                          </div>
                        </div>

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
                      <div v-else-if="selectedTab === 'fill3'">
                        <div class="row m-0 w-100 mx-3">
                          <div class="col-md-12 text-left mb-3">
                            <label
                              >Présentation
                              <span class="text-danger"> *</span>
                            </label>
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
  </div>
</template>
<script>
export default {
  data() {
    return {
      isVisible: false,
      selectedTab: "fill1",
    };
  },
  methods: {
    selectTab(fill) {
      this.selectedTab = fill;
    },
  },
};
</script>
