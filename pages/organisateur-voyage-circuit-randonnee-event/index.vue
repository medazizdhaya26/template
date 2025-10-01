<template>
  <div>
    <div
      class="row mb-5"
      style="
        justify-content: center;
        align-items: center;
        align-items: center;
        display: flex;
      "
    >
      <div class="col-lg-3" style="margin-top: 100px">
        <div class="container" style="justify-content: center">
          <div class="container text-center">
            <img src="~assets/hedi.jpg" alt="hedi" style="width: 100px" />
            <h6>Voyage</h6>
          </div>

          <div class="container mt-4">
            <table class="table table-bordered table-sm mx-auto">
              <tr>
                <td colspan="2" style="text-align: center; font-weight: bold">
                  Filtrer par :
                </td>
              </tr>
              <tr>
                <td colspan="2">
                  <strong>Type de l'expérience</strong><br />

                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="randonnee"
                      value="Randonnée"
                    />
                    <label class="form-check-label" for="randonnee"
                      >Randonnée</label
                    >
                  </div>

                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="archeologique"
                      value="Sites archeologique"
                    />
                    <label class="form-check-label" for="archeologique"
                      >Sites archeologique</label
                    >
                  </div>

                  <!-- Add more radio buttons as needed -->

                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="visite_ferme"
                      value="Visite à la Ferme"
                    />
                    <label class="form-check-label" for="visite_ferme"
                      >Visite à la Ferme</label
                    >
                  </div>
                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="experienceType"
                      class="form-check-input"
                      id="tous"
                      value="Tous"
                    />
                    <label class="form-check-label" for="tous">Tous</label>
                  </div>
                </td>
              </tr>
              <tr>
                <td colspan="2">
                  <strong>Taux d'adrénaline</strong><br />

                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="adrenaline"
                      class="form-check-input"
                      id="faible"
                      value="Faible"
                    />
                    <label class="form-check-label" for="faible">Faible</label>
                  </div>

                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="adrenaline"
                      class="form-check-input"
                      id="moyen"
                      value="Moyen"
                    />
                    <label class="form-check-label" for="moyen">Moyen</label>
                  </div>

                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="adrenaline"
                      class="form-check-input"
                      id="extreme"
                      value="Extrême"
                    />
                    <label class="form-check-label" for="extreme"
                      >Extrême</label
                    >
                  </div>

                  <div class="form-check form-switch">
                    <input
                      type="radio"
                      name="adrenaline"
                      class="form-check-input"
                      id="tous_adrenaline"
                      value="Tous"
                    />
                    <label class="form-check-label" for="tous_adrenaline"
                      >Tous</label
                    >
                  </div>
                </td>
              </tr>
              <!-- Add more rows if needed -->
            </table>
          </div>
        </div>
      </div>

      <div class="col-lg-7" style="margin-top: 100px">
        <div class="container">
          <h1 style="font-size: 18px"><strong>Voyage voyage</strong></h1>

          <p>
            Découvrez la richesse de la Tunisie avec l'Agence de voyage Hedi.
            Notre spécialité est de vous offrir des sorties hebdomadaires vers
            de nouvelles destinations touristiques, vous permettant d'explorer
            tout le pays, du nord au sud.
          </p>

          <hr />

          <p><strong>Mes Packs</strong></p>

          <div class="container mt-3">
            <div style="height: 550px; overflow-y: auto">
              <!-- Add your images here with responsive columns -->
              <div class="container-fluid packages">
                <div class="container py-2">
                  <div
                    class="row row-cols-1 row-cols-md-2 row-cols-lg-2 g-5"
                    data-loop="false"
                    data-autoplay="false"
                  >
                    <div>
                      <!--"/dashboard"-->
                      <test-package
                        @facteurChange="updateFacteur"
                        packageType="Sites archeologique"
                        packageDate="Nouveau"
                        packagePrice="$349.00"
                        location="Kairouan"
                        duration="12 hours"
                        :numberOfPersons="25"
                        class="w-100 h-100"
                      />
                    </div>
                    <div>
                      <!--"/dashboard"-->
                      <test-package
                        @facteurChange="updateFacteur"
                        packageType="Sites archeologique"
                        packageDate="Nouveau"
                        packagePrice="$349.00"
                        location="Kairouan"
                        duration="12 hours"
                        :numberOfPersons="25"
                        class="w-100 h-100"
                      />
                    </div>
                    <div>
                      <!--"/dashboard"-->
                      <Packspackage-profile
                        @facteurChange="updateFacteur"
                        packageType="Sites archeologique"
                        packageDate="Nouveau"
                        packagePrice="$349.00"
                        location="Kairouan"
                        duration="12 hours"
                        :numberOfPersons="25"
                        class="w-100 h-100"
                      />
                    </div>
                    <div>
                      <!--"/dashboard"-->
                      <package-profile
                        @facteurChange="updateFacteur"
                        packageType="Sites archeologique"
                        packageDate="Nouveau"
                        packagePrice="$349.00"
                        location="Kairouan"
                        duration="12 hours"
                        :numberOfPersons="25"
                        class="w-100 h-100"
                      />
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
      facteur: "",
    };
  },
  methods: {
    updateFacteur(nouveauFacteur) {
      this.facteur = nouveauFacteur;
    },
  },
};
</script>

<style scoped>
@media (max-width: 768px) {
  .col-lg-5 {
    order: 1; /* Change the order for smaller screens */
    margin-top: 20px;
  }

  .col-lg-6 {
    order: 2; /* Change the order for smaller screens */
  }
}
</style>
