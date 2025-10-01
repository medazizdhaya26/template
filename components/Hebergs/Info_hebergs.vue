<template>
    <!-- Contenu Continu -->
    <div class="container mt-4">
      <div>
        <ul class="nav">
          <li class="w-100">
            <button type="submit" fill="" class="btn btn-primary w-100">
              Réservations hébergements
            </button>
          </li>
        </ul>
      </div>
      <div class="tab-content py-3">
        <div class="tab-pane fade active show">
          <div class="card card-chart border-0">
            <!-- Barre de progression -->
            <div class="container  mt-4">
                <div class="row">
                    <div class="col-6">
                        <p class="mb-0">Palais Harran قصر الحران</p>
                    </div>
                    <div class="col-6 text-end">
                        <p class="mb-0">3</p>
                    </div>
                </div>
                <div class="progress my-2">
                    <div class="progress-bar" role="progressbar" :aria-valuenow="numberOfReservations" aria-valuemin="0" aria-valuemax="100" :style="{ width: progressBarWidth }">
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
        totalCapacity: 100, // Capacité totale de réservation
        numberOfReservations: 20, // Nombre de réservations
      };
    },
    computed: {
      progressBarWidth() {
        // Calcul de la largeur de la barre de progression en pourcentage
        return `${(this.numberOfReservations / this.totalCapacity) * 100}%`;
      },
    },
  };
  </script>