<template>
    <div class="modal fade " id="modal-form" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-md">
            <div class="modal-content modal-popup" style="margin: 6px;">
                <div class="modal-header ">

                    <button type="button" class="btn-close close " data-bs-dismiss="modal" aria-label="Close"></button>

                </div>

                <div class="modal-body">
                    <div class="container-fluid ">
                        <div class="row">

                            <div class="col-md-12 col-sm-12 ">
                                <div class="modal-title ">
                                    <img src="~assets/logo.webp" class="img-fluid w-10 rounded-top" alt="Image">
                                </div>
                                <form>
                                    <p class="row m-0 w-100 fw-bolder">Dar Hassine Allani : Réservation par chambre</p>
                                    <p class="ml-3 ms-4">Aucune chambre sélectionnée...</p>
                                    <div class="mb-3">
                                        <label for="dateRange" class="form-label">Sélectionner la période</label>
                                        <input type="text" class="form-control" id="dateRange" v-model="dateRange" @focus="showDatePicker"
                                        @input="handleChange" placeholder="Sélectionner la période" />
                                        <!-- Affichage du sélecteur de date si nécessaire -->
                                        <div v-if="isDatePickerVisible" class="date-picker">
                                        <input type="date" class="form-control" v-model="startDate" @change="setStartDate" />
                                        <input type="date" class="form-control" v-model="endDate" @change="setEndDate" />
                                        </div>
                                    </div>
                                    <!-- Bouton de réservation    @click="fonctionDuDeuxiemeBouton" :disabled="!deuxiemeBoutonActif"-->
                                    <button @click="ouvrirFenetreFlottante" :disabled="!deuxiemeBoutonActif" type="button"
                                        class="btn btn-success btn-block mt-3"href="#" id="rservation" data-bs-toggle="modal" data-bs-target="#modal-form"  >Continuer</button>  
                                </form>
                                <hr class="hr hr-secondary">
                                <div class="mt-4">
                                    <h3 class="text-dark">Total: 0.00 TND</h3>
                                    <p>Détails: 0 nuits, 0 Personnes</p>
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
import PackagesCard from '@/components/PackagesCard.vue';
import Video from '~/components/360Video.vue';
import VR from '~/components/ImageVR.vue';

export default {
  components: {
    PackagesCard,
    Video,
    VR,
  },
  data() {
    return {
      dateRange: "",
      startDate: "",
      endDate: "",
      isDatePickerVisible: false,
      selectedTab: 'tab1',
      dateDepart: null,
      dateArrivee: null,
      selectedPays: null,
      paysList: [],
    };
  },
  methods: {
    showDatePicker() {
      this.isDatePickerVisible = true;
    },
    hideDatePicker() {
      this.isDatePickerVisible = false;
    },
    handleChange() {
      this.dateRange = `${this.startDate} - ${this.endDate}`;
    },
    setStartDate(event) {
      this.startDate = event.target.value;
      this.dateRange = `${this.startDate} - ${this.endDate}`;
    },
    setEndDate(event) {
      this.endDate = event.target.value;
      this.dateRange = `${this.startDate} - ${this.endDate}`;
    },
    selectTab(tab) {
      this.selectedTab = tab
    },
    onSubmit() {
      if (this.$refs.form.validate()) {
        // Envoyer les données à la base de données
        const data = {
          dateDepart: this.dateDepart,
          dateArrivee: this.dateArrivee,
        };

        // Axios ou une autre bibliothèque HTTP
        axios.post('/api/users', data)
          .then(() => {
            // Succès
            this.$router.push('/users');
          })
          .catch((error) => {
            // Erreur
            console.log(error);
          });
      }
      // Envoyer les données à la base de données
      const data = {
        pays: this.selectedPays,
      };


    },
  },
  mounted() {
    // Rendre le div visible une fois la page chargée
    this.isVisible = true;
  },
};
</script>