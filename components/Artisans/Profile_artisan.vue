<template>
    <!-- Contenu Continu -->
    <div class="container mt-4">
      <div class="row">
        <div class="col-md-4 d-lg-none">
          <div class="card ">
            <img src="~assets/avatar.png" class="card-img-top w-25 mx-auto mt-3" alt="avatar"/>
            <p class="text-center">Mohamed hedi trablesi</p>
            <hr>
            <label for="passwordToggle" class="card-text cursor-pointer justify-content-center d-flex align-items-center"  >changer le mot de passe 🔑</label>
            <hr>
            <div class="card-body mt-1">
              <input type="checkbox" id="passwordToggle"/>
              <div id="passwordInput" class="hidden  ms-5">
                <label for="">Mot de passe actuel</label>
                <input type="password" placeholder="Enter new password" />
                <button class="btn btn-success ms-1">Save</button>
              </div>
          </div>
            
          </div>
        </div>
        <div class="col-md-8">
          <div class="card">
            <div class="card-body">
              <div class="row m-0 w-100">
                <div class="col-md-12">
                  <article class="card mb-2 border border-warning" >
                    <div class="card-body">
                      <p class="border border-warning bg-light text-danger" >
                        Bonjour guebsi mahmoud ,Pour assurer que vos produits seront visibles
                        sur la carte Maps, Veuillez saisir votre ville et adresse ci-dessous.
                          مرحبًا ، لضمان ظهور منتجاتك على الخريطة ، يرجى إدخال مدينتك وعنوانك أدناه
                      </p>
                    </div>
                  </article>
                </div>
              </div>
                <h3 class="mb-4 text-uppercase">Modifier votre profile</h3>
  
                <div class="row">
                  <div class="col-md-6 mb-2">
                    <div class="form-outline">
                      <label class="form-label" for="form3Example1m" >Nom</label>
                      <input type="text" id="form3Example1m" class="form-control form-control-lg" />
                      
                    </div>
                  </div>
                  <div class="col-md-6 mb-2">
                    <div class="form-outline">
                      <label class="form-label" for="form3Example1n" >Prénom</label>
                      <input type="text" id="form3Example1n" class="form-control form-control-lg" />
                      
                    </div>
                  </div>
                </div>
  
                <div class="row">
                  <div class="col-md-6 mb-2">
                    <div class="form-outline">
                      <label class="form-label" for="form3Example1m1">Civilité</label>
                      <input type="text" id="form3Example1m1" class="form-control form-control-lg"/>
                      
                    </div>
                  </div>
                  <div class="col-md-6 mb-2">
                    <div class="form-outline">
                      <label class="form-label" for="form3Example1n1">Téléphone</label>
                      <input type="text" id="form3Example1n1" class="form-control form-control-lg"/>
                      
                    </div>
                  </div>
                </div>
                <div class="row">
                  <div class="col-md-6 mb-2">
                    <div class="form-outline">
                      <label class="form-label" for="form3Example1m1">Pays *</label>
                      <input type="text" id="form3Example1m1" class="form-control form-control-lg"/>
                      
                    </div>
                  </div>
                  <div class="col-md-6 mb-2">
                    <div class="form-outline">
                      <label class="form-label" for="form3Example1n1">Gouvernorat *</label>
                      <input type="text" id="form3Example1n1" class="form-control form-control-lg"/>
                      
                    </div>
                  </div>
                </div>
                <div class="form-outline mb-2">
                  <label class="form-label" for="form3Example97">Adresse </label>
                  <input type="text" id="form3Example97" class="form-control form-control-lg"/>
                  
                </div>
  
                <div class="form-outline mb-2">
                  <label class="form-label" for="form3Example97">Adresse Email</label>
                  <input type="text" id="form3Example97" class="form-control form-control-lg"/>
                  
                </div>
                <div class=" my-3">
                  <Map />
                  <button type="button" class="btn btn-success btn-lg mt-2" style="border-radius: 18px 0px;">
                    Enregistrer
                  </button>
                </div>
            </div>
          </div>
        </div>
        <div class="col-md-4 d-none d-lg-block">
          <div class="card ">
            <img src="~assets/avatar.png" class="card-img-top w-25 mx-auto mt-3" alt="avatar"/>
            <p class="text-center">Mohamed hedi trablesi</p>
            <hr>
            <label for="passwordToggle" class="card-text cursor-pointer justify-content-center d-flex align-items-center"  >changer le mot de passe 🔑</label>
            <hr>
            <div class="card-body mt-1">
              <input type="checkbox" id="passwordToggle"/>
              <div id="passwordInput" class="hidden  ms-5">
                <label for="">Mot de passe actuel</label>
                <input type="password" placeholder="Enter new password" />
                <button class="btn btn-success ms-1">Save</button>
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
      fenetreFlottanteOuverte: false,
    };
  },
  methods: {
    // Méthode pour ouvrir la fenêtre flottante
    ouvrirFenetreFlottante() {
      if (this.deuxiemeBoutonActif) {
        this.fenetreFlottanteOuverte = true;
      }
    },   
  },
  mounted() {
    // Rendre le div visible une fois la page chargée
    this.isVisible = true;
  },
};
</script>
  <style>
  .card-body {
    padding: 20px;
    margin: 20px;
    width: fit-content;
  }
  .hidden {
    display: none;
  }
  input[type="checkbox"] {
    display: none;
  }
  input[type="checkbox"]:checked + #passwordInput {
    display: block;
  }
  </style>
  