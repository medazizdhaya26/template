<template>
  <!-- Contenu Continu -->
  <div class="container mt-4">
    <div class="row m-0 mb-2 w-100">
      <div class="col-sm-12">
        <div class="big-picture text-center">
          <div class="bg-picture-overlay"></div>
          <div class="position-relative">
            <img
              loading="lazy"
              src="~assets/avatar.png"
              alt="profile-image"
              class="photo style_img_cvGuide mt-5"
            />
            <h2 class="my-3 text-dark">Mohamed trablesi</h2>
          </div>
        </div>
      </div>
    </div>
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
                  >A_Propos</a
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
                  >Profil</a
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
                  >Formation</a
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
                  >Expériences</a
                >
              </li>
            </ul>
          </div>
          <div class="">
            <div class="tab-content">
              <div class="">
                <div class="imgheb">
                  <div class="lingalleryContainer">
                    <div class="row m-0 w-100">
                      <div class="col-lg-12">
                        <div class="tab-content profile-tab-content">
                          <div class="tab-panne active">
                            <div class="row m-0 w-100">
                              <div class="col-md-4">
                                <div
                                  class="panel panel-default panel-fill"
                                  style="background-color: rgb(255, 255, 255)"
                                >
                                  <div class="panel-heading">
                                    <h3
                                      class="panel-title ms-2"
                                      style="color: rgb(0, 0, 0)"
                                    >
                                      Information Personnel
                                    </h3>
                                  </div>
                                  <div class="panel-body ms-2">
                                    <div class="about-info-p">
                                      <strong>Nom et Prénom</strong>
                                      <br />
                                      <p class="text-muted">guebsi mahmoud</p>
                                    </div>
                                    <div class="about-info-p">
                                      <strong>Téléphone</strong>
                                      <br />
                                      <p class="text-muted">25090644</p>
                                    </div>
                                    <div class="about-info-p">
                                      <strong>Email</strong>
                                      <br />
                                      <p class="text-muted">
                                        mahm2655@gmail.com
                                      </p>
                                    </div>
                                    <div class="about-info-p">
                                      <strong>Adresse</strong>
                                      <br />
                                      <p class="text-muted">Kairouan</p>
                                    </div>
                                  </div>
                                </div>
                                <div
                                  class="panel panel-default panel-fill"
                                  style="background-color: rgb(255, 255, 255)"
                                >
                                  <div class="panel-heading">
                                    <h3
                                      class="panel-title ms-2"
                                      style="color: rgb(0, 0, 0)"
                                    >
                                      Languages
                                      <i
                                        title="Modifier les langues"
                                        class="bi bi-pencil"
                                        style="color: rgb(98, 176, 98)"
                                        role="button"
                                      ></i>
                                    </h3>
                                    <div class="panel-body">
                                      <p class="color-black"></p>
                                    </div>
                                  </div>
                                </div>
                              </div>
                              <div class="col-md-8">
                                <div class="panel panel-default panel-fill">
                                  <div class="panel-heading">
                                    <h3 class="panel-title ms-2">
                                      présentation
                                      <i
                                        title="Modifier la présentation"
                                        class="bi bi-pencil"
                                        style="color: rgb(98, 176, 98)"
                                        role="button"
                                      ></i>
                                    </h3>
                                    <div class="panel-body">
                                      <p class="color-black"></p>
                                    </div>
                                  </div>
                                  <div class="panel-body">
                                    <p></p>
                                  </div>
                                </div>
                                <div class="panel panel-default panel-fill">
                                  <div class="panel-heading">
                                    <h3 class="panel-title ms-2 color-black">
                                      Formations et diplomes
                                    </h3>
                                    <div class="panel-body">
                                      <p></p>
                                    </div>
                                  </div>
                                </div>
                                <div class="panel panel-default panel-fill">
                                  <div class="panel-heading">
                                    <h3 class="panel-title ms-2">
                                      Expériences Professionnels
                                    </h3>
                                    <div class="panel-body">
                                      <p></p>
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
<style>
.style_img_cvGuide {
  width: 100px;
  height: 100px;
  object-fit: cover;
  border-radius: 14rem;
}
.big-picture,
.bg-picture-overlay {
  position: relative;
  padding: 1px 0;
  margin-top: -15px;
  background: #f0ffdf;
  background-size: cover;
  background-repeat: no-repeat;
  background-position: 50%;
  -webkit-background-size: cover;
}
.tab-content {
  border-radius: 0 0 15px 0;
}
.tab-content {
  box-shadow: 0 1px 1px rgba(0, 0, 0, 0.05);
  color: #777;
}
.profile-tab-content {
  background-color: transparent;
  box-shadow: none;
  margin-top: 35px;
}
.panel {
  border-radius: 0;
  border: none;
  box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}
.panel-fill {
  border-radius: 3px;
}
.panel-fill.panel-default .panel-heading {
  background-color: transparent;
  color: #333;
  border-bottom: 1px solid rgba(0, 0, 0, 0.1) !important;
}
.panel-title {
  font-size: 14px;
  font-weight: 600;
  margin-bottom: 0;
  margin-top: 0;
  text-transform: uppercase;
}
.panel-fill.panel-default .panel-body {
  color: #666;
}
.about-info-p {
  margin-bottom: 20px;
}
</style>
