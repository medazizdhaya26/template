<template>
  <!-- Contenu Continu -->
  <div class="container mt-4">
    <div>
      <a
        type="button"
        class="btn btn-primary btn-lg mt-2"
        style="border-radius: 18px 0px"
      >
        <i class="bi bi-plus"></i>
        Nouveau Hébergement
      </a>
    </div>
    <div class="row m-0 mt-3">
      <div class="col-md-12">
        <div>
          <div class="row-m-0 w-100">
            <div class="col-md-12">
              <input
                aria-label="search"
                type="text"
                placeholder="Chercher un hébergement: recherche par nom"
                class="w-100 h-50 mb-3 border border-1 border-secondary"
              />
            </div>
          </div>
          <div
            v-if="numberOfReservations > 0"
            class="table-responsive text-left border border-1 border-dark"
          >
            <table class="table table-hover">
              <thead>
                <tr>
                  <th scope="col">Nom</th>
                  <th scope="col">Voyageurs</th>
                  <th scope="col">Chambres</th>
                  <th scope="col">Réservations</th>
                  <th scope="col">Actions</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td>Palais Harran قصر الحران</td>
                  <td>16 Voyageurs</td>
                  <td>Chambres</td>
                  <td>3</td>
                  <td>
                    <NuxtLink to="#">
                      <i
                        title="Consulter l'hébergement"
                        class="fab fa-telegram-plane me-3 text-success"
                      ></i>
                    </NuxtLink>
                    <NuxtLink to="">
                      <i
                        title="Modifier l'hébergement"
                        class="bi bi-pencil text-success"
                      ></i>
                    </NuxtLink>
                  </td>
                </tr>
              </tbody>
            </table>
            <div class="main-content">
              <nuxt />
            </div>
          </div>
          <!-- Condition pour afficher le message si le nombre de réservations est égal à 0 -->
          <div v-else-if="numberOfReservations === 0" class="text-dark">
            <p>Aucune réservation pour cet hébergement.</p>
          </div>
          <div class="main-content">
            <nuxt />
          </div>
        </div>
        <!-- Message par défaut s'il n'y a pas d'hébergement -->
      </div>
    </div>
  </div>
</template>
<script>
export default {
  data() {
    return {
      numberOfReservations: 3, // Vous pouvez remplacer cela par votre variable de nombre de réservations
    };
  },
};
</script>
