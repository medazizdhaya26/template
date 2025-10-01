<template>
  <!-- <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
    crossorigin="anonymous"
  /> -->
  <!-- Header Start -->
  <div class="container-fluid p-5">
    <div class="container text-center py-3">
      <h1 class="text-dark display-4 mb-2" style="font-size: 2.5rem">
        Hébergement et Maison d'hote selon votre destination
      </h1>
      <h2 class="text-dark" style="font-size: 1.6rem">Etnafes Libre</h2>
    </div>
  </div>

  <!-- Header End -->
  <div
    class="rounded-pill w-60 p-5"
    style="transform: translateY(-70%); height: 90px"
  >
    <div class="hero">
      <div class="container">
        <div
          class="grid text-center d-flex justify-content-center"
          style="--bs-columns: 4; --bs-gap: 5rem"
        >
          <div class="g-col-3">
            <label for="standard-select">Pays</label>
            <div class="select">
              <select id="standard-select" class="form-control">
                <option value="Option 1">Option 1</option>
                <option value="Option 2">Option 2</option>
                <option value="Option 3">Option 3</option>
                <option value="Option 4">Option 4</option>
                <option value="Option 5">Option 5</option>
                <option value="Option length">
                  Option that has too long of a value to fit
                </option>
              </select>
              <span class="focus"></span>
            </div>
          </div>
          <div class="g-col-3 ms-4">
            <label for="standard-select">Gouvernorat</label>
            <div class="select">
              <select id="standard-select" class="form-control">
                <option value="Option 1">Option 1</option>
                <option value="Option 2">Option 2</option>
                <option value="Option 3">Option 3</option>
                <option value="Option 4">Option 4</option>
                <option value="Option 5">Option 5</option>
                <option value="Option length">
                  Option that has too long of a value to fit
                </option>
              </select>
              <span class="focus"></span>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
  <hr />
  <div class="row m-0 w-100">
    <div class="col-lg-6">
      <h3 class="d-flex ms-5">Logements: Tunisie</h3>
      <div
        class="position-relative rounded-pill d-flex flex-row w-100 mx-auto py-1 ps-5"
      >
        <p class="mt-2 me-2">Tunisie</p>

        <input
          class="form-control rounded-pill custom-input-width mt-2 ps-3 h-50"
          type="text"
          placeholder="Recherche"
        />
      </div>
      <div class="border rounded">
        <div>
          <div class="card">
            <div class="row mx-3 mt-3">
              <!-- carousel -->
              <div class="col-md-4">
                <img
                  src="~assets/carousel-1.jpg"
                  class="img-fluid"
                  alt="Image"
                />
                <hr />
                <small
                  class="text-muted"
                  style="color: rgb(113, 113, 113); font-size: 13px"
                >
                  <i class="bi bi-person ms-2"> 9 Voyageurs</i>
                  <span class="ms-4">
                    <i class="bi bi-lightbulb"> 3 chambre(s)</i>
                  </span>
                  <br />
                  <span class="ms-2">
                    <img
                      loading="lazy"
                      class="my-2"
                      src="~assets/maison_dhote/type-hote-icon.png"
                      alt="type-maison-hote"
                    />
                    Logement entier
                  </span>
                  <span class="">
                    <i class="bi bi-tag"> 299.00 DT</i>
                  </span>
                </small>
                <br />
                <span class="ms-2">
                  <img
                    loading="lazy"
                    src="~assets/maison_dhote/icon-position_maison.png"
                    alt="Ville"
                    style="width: 12px"
                  />
                  Kairouan
                </span>
              </div>
              <div class="col-md-8 col-sm-12">
                <div class="card-body">
                  <p class="text-dark fw-light mb-3">
                    <span style="font-weight: bold; letter-spacing: 1px"
                      >Dar Hassine Allani</span
                    >
                    <NuxtLink
                      to="hebergement-maison-hote/maison_hote_secondaire"
                      style="float: right"
                    >
                      <button class="btn btn-success btn1">+ De détails</button>
                    </NuxtLink>
                  </p>
                  <hr />
                  <!-- Description -->
                  <div class="my-2 text-black mt2">
                    <span class="text-justify">
                      <TexteLimite />
                    </span>
                  </div>
                  <hr />
                  <!-- icons les options-->
                  <p>
                    <span>
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/bath.png"
                        title="Salle de bain"
                        alt="Salle de bain"
                      />
                    </span>
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/tumble-dry.png"
                        title="Lave linge"
                        alt="Lave linge"
                      />
                    </span>
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/heating.png"
                        title="Chauffage"
                        alt="Chauffage"
                      />
                    </span>
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/air-conditioner.png"
                        title="Climatisation"
                        alt="Climatisation"
                      />
                    </span>
                    <span class="ms-2">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/water-heater.png"
                        title="Eau chaude"
                        alt="Eau chaude"
                      />
                    </span>
                    <span class="ms-2">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/computer.png"
                        title="Espace de travail"
                        alt="Espace de travail"
                      />
                    </span>
                    <span class="ms-2">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/Espace-enfant.png"
                        title="Espace enfant"
                        alt="Espace enfant"
                      />
                    </span>
                    <span class="ms-2">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/wifi.png"
                        title="wifi"
                        alt="wifi"
                      />
                    </span>
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/kitchen.png"
                        title="Cuisine"
                        alt="Cuisine"
                      />
                    </span>
                    <span class="ms-2">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/visible.png"
                        title="Nombre des vues"
                        alt="Nombre des vues"
                        style="height: auto; width: 35px"
                      />40
                    </span>
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <ul class="pagination">
        <li class="page-item pagination-page-nav active"></li>
        <li class="page-item pagination-page-nav active"></li>
        <li class="page-item pagination-page-nav active"></li>
        <li class="page-item pagination-page-nav active"></li>
        <li class="page-item pagination-page-nav active"></li>
      </ul>
    </div>
    <div class="col-lg-6">
      <h2>Zones touristiques</h2>
      Voyagez et Découvrez de nouveaux endroits
      <div class="row mt-2 p-2" style="transform: translateY(2%)">
        <div class="col-md-6 border border-2 rounded">
          <div
            role="region "
            style="
              margin-top: 20px;
              background: rgb(171, 171, 171);
              text-shadow: rgb(51, 51, 51) 1px 1px 2px;
            "
          >
            <img src="~assets/carousel-1.jpg" class="img-fluid" alt="Image" />
          </div>
          <br />
          <center>
            <div>Mosquée Okba ibn nafaa</div>
            <a href="">
              <NuxtLink type="button" class="my-2 text-dark"
                >Voir détails</NuxtLink
              >
            </a>
          </center>
        </div>
        <div class="col-md-6 border border-2 rounded">
          <!-- carousel -->
          <div
            role="region"
            style="
              margin-top: 20px;
              background: rgb(171, 171, 171);
              text-shadow: rgb(51, 51, 51) 1px 1px 2px;
            "
          >
            <img src="~assets/carousel-1.jpg" class="img-fluid" alt="Image" />
          </div>
          <br />
          <center>
            <div>Mosquée Okba ibn nafaa</div>
            <a href="">
              <NuxtLink type="button" class="my-1 text-dark"
                >Voir détails</NuxtLink
              >
            </a>
          </center>
        </div>
      </div>
    </div>
  </div>
</template>
<script>
import PackagesCard from "@/components/PackagesCard.vue";

export default {
  components: {
    PackagesCard,
  },
};
</script>
<style>
/* @import "@/assets/css/bootstrap.min.css"; */
@import "@/public/lib/owlcarousel/assets/owl.carousel.min.css";
@import "@/public/lib/lightbox/css/lightbox.min.css";
/* @import "@/assets/css/style.css"; */
/* Bootstrap 5 Responsive Display Classes */
@media (max-width: 576px) {
  .form-control.custom-input-width {
    max-width: 100%;
  }
}
@media (min-width: 1200px) {
  .form-control.custom-input-width {
    max-width: 50%;
  }
}
</style>
