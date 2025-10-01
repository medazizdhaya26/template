<template>
  <!-- <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
    crossorigin="anonymous"
  /> -->
  <!-- Header Start -->
 
<div class="container-fluid p-5">
  <div class="text-center my-4">
        <h1 class="display-6">Etnafes Libre</h1>
        <hr class="mx-auto" style="border-top: 3px solid rgb(255,147,31); width: 20%;">
        <h2 class="text-warning my-3" style="letter-spacing: 2px;">Hébergement et Maison d'hôte selon votre destination</h2>
    </div>
</div>
  

  <!-- Header End -->
  <div class="row mb-0 mb-5">
    <div class="col-sm-12 col-xs-3">
      <div class="row">

        <div class="col-md-3"></div>
        <div class="col-md-3">
        <label for="standard-select" class="mx-3"><b>Pays</b></label>
        <div class="select mx-3">
          <select id="standard-select" class="form-control">
            <option value="" disabled="disabled" selected="selected">choisissez votre pays</option>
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

      <div class="col-md-3">
        <label for="standard-select" class="mx-3"><b>Gouvernorat</b></label>
        <div class="select mx-3">
          <select id="standard-select" class="form-control">
            <option value="" disabled="disabled" selected="selected">choisissez votre destination</option>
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
  <div class="row m-0 w-100">
    <div class="col-lg-6">
      <h3 class="d-flex ms-5">Logements: Tunisie</h3>
      <div
        class="position-relative rounded-pill d-flex flex-row w-100 mx-auto py-1 ps-5"
      >
        <p class="mt-2 me-2">>>Tunisie</p>

        <input
          class="form-control rounded-pill w-100 w-50 mt-2 ps-3 h-50"
          type="text"
          placeholder="chercher..."
        />
      </div>
      <div class="border rounded">
        <div>
          <div class="card">
            <div class="row mx-2 mt-3">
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
                  style="color: rgb(113, 113, 113);"
                >
                  <i class="bi bi-person">9 Voyageurs</i>
                  <span class="ms-3">
                    <i class="bi bi-lightbulb">3 chambre(s)</i>
                  </span>
                  <br />
                  
                    <img
                      loading="lazy"
                      class="my-2"
                      src="~assets/maison_dhote/type-hote-icon.png"
                      alt="type-maison-hote"
                    />
                    Logement entier

                    <i class="bi bi-tag text-dark">299.00 DT</i>
                  
                </small>
                <br />
                <span>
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
                    <span class="fw-bold"
                      >Dar Hassine Allani</span
                    >
                    <NuxtLink
                      to="hebergement-maison-hote/maison_hote_secondaire"
                      class="float-end mt-n2"
                    >
                      <button class="btn btn-success">+ De détails</button>
                    </NuxtLink>
                  </p>
                  <hr />
                  <!-- Description -->
                  <div class="my-2 mt2">
                    <span>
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
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/water-heater.png"
                        title="Eau chaude"
                        alt="Eau chaude"
                      />
                    </span>
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/computer.png"
                        title="Espace de travail"
                        alt="Espace de travail"
                      />
                    </span>
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/Espace-enfant.png"
                        title="Espace enfant"
                        alt="Espace enfant"
                      />
                    </span>
                    <span class="ms-3">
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
                    <span class="ms-3">
                      <img
                        loading="lazy"
                        src="~assets/maison_dhote/visible.png"
                        title="Nombre des vues"
                        alt="Nombre des vues"
                        width="35px"
                      />40
                    </span>
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>


      <div id="app">
        <ul class="pagination mt-2">
            <li 
                class="page-item" 
                :class="{ disabled: currentPage === 1 }"
            >
                <NuxtLink target="_self" v-if="currentPage > 1" :to="pageLink(currentPage - 1)" aria-label="Previous" class="page-link" @click.native.prevent="changePage(currentPage - 1)">
                    <span aria-hidden="true">«</span>
                    <span class="sr-only">Previous</span>
                </NuxtLink>
                <span v-else class="page-link">
                    <span aria-hidden="true">«</span>
                    <span class="sr-only">Previous</span>
                </span>
            </li>
            <li 
                class="page-item" 
                v-for="page in totalPages" 
                :key="page" 
                :class="{ active: page === currentPage }"
            >
                <NuxtLink :to="pageLink(page)" target="_self" class="page-link" @click.native.prevent="changePage(page)">
                    {{ page }}
                </NuxtLink>
            </li>
            <li 
                class="page-item" 
                :class="{ disabled: currentPage === totalPages }"
            >
                <NuxtLink  target="_self" v-if="currentPage < totalPages" :to="pageLink(currentPage + 1)" aria-label="Next" class="page-link" @click.native.prevent="changePage(currentPage + 1)">
                    <span aria-hidden="true">»</span>
                    <span class="sr-only">Next</span>
                </NuxtLink>
                <span v-else class="page-link">
                    <span aria-hidden="true">»</span>
                    <span class="sr-only">Next</span>
                </span>
            </li>
        </ul>
    </div>
    </div>
    <!---->
    <div class="col-lg-6">
      <h2>Zones touristiques</h2>
      Voyagez et Découvrez de nouveaux endroits
      <div class="row mt-3 p-2">
        <div class="col-md-6 border border-2 rounded">
          <div class="mt-3"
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
          class="mt-3"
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
el: '#app',
    data() 
  {
        return {
            currentPage: 1,  // La page actuelle
            totalPages: 4,  // Nombre total de pages, ajustez-le en fonction de vos données
            pageLinks: 
            {     // Map des pages avec leurs URLs spécifiques
                1: '/hebergement-maison-hote/?page=1',
                2: '/hebergement-maison-hote/?page=2',
                3: '/hebergement-maison-hote/?page=3',
                4: '/hebergement-maison-hote/?page=4',
            
            },
            selectedCountry: '',
            selectedGovernorate: '',
            searchQuery :'',
            countries: ['Tunisie', 'Algérie', 'Germany', 'Option 4', 'Option 5'],
            governorates: {
                'Tunisie': ['Ariana', 'Bizerte', 'Kairouan'],
                'Germany':['Dresden','Berlin']
                // Ajoutez d'autres pays et leurs gouvernorats respectifs ici
            },
           
        }; 
    },
    
    computed: 
    {
    filteredGovernorates() {
      return this.governorates[this.selectedCountry] || [];
    },
  },
    methods: {
      updateGovernorates() 
        {
      this.selectedGovernorate = '';
       },
        pageLink(page) 
        {
            // Retourne le lien de la page
            return this.pageLinks[page] || '/default-path';
        },
        changePage(page) 
        {
            if (page >= 1 && page <= this.totalPages) {
                this.currentPage = page;
                // Ajoutez ici la logique pour charger les données de la nouvelle page si nécessaire
            }
        },
   }

};
</script>
<style>
/* @import "@/assets/css/bootstrap.min.css"; */
@import "@/public/lib/owlcarousel/assets/owl.carousel.min.css";
@import "@/public/lib/lightbox/css/lightbox.min.css";
/* @import "@/assets/css/style.css"; */
/* Bootstrap 5 Responsive Display Classes */
/*
@media (max-width: 576px) 
{
  .form-control.custom-input-width
  {
    max-width: 100%;
  }
}
@media (min-width: 1200px) {
  .form-control.custom-input-width {
    max-width: 50%;
  }
}*/
</style>
