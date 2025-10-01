<template>
  <div
    class="modal fade"
    id="modal-sign-up"
    tabindex="-1"
    aria-labelledby="modalSignUpLabel"
    aria-hidden="true"
  >
    <div class="modal-dialog modal-md">
      <div class="modal-content modal-popup">
        <div class="modal-header">
          <img src="~assets/logo.webp" class="img-fluid w-25" alt="Image" />
          <button
            type="button"
            class="btn-close"
            data-bs-dismiss="modal"
            aria-label="Close"
          ></button>
        </div>
        <div class="section-title mx-auto">
          <i class="bi bi-person-lines-fill me-2"></i>Inscription
        </div>
        <div class="modal-body">
          <form action="#" method="post">
            <div class="row">
              <div class="col-md-6">
                <!-- Pays Dropdown -->
                <div class="form-group">
                  <select class="form-control" id="Pays" name="Pays*" required>
                    <option value="France">France</option>
                    <option value="Germany">Germany</option>
                    <option value="Italy">Italy</option>
                    <option value="Spain">Spain</option>
                    <option value="UK">UK</option>
                    <!-- Add more options as needed -->
                  </select>
                </div>
              </div>
              <div class="col-md-6">
                <!-- Ville Input -->
                <div class="form-group">
                  <input
                    type="text"
                    class="form-control"
                    id="ville"
                    name="ville"
                    placeholder="Ville*"
                    required
                  />
                </div>
              </div>
            </div>
            <!-- Other Form Inputs -->
            <div class="row">
              <div class="col-md-6">
                <input
                  type="text"
                  class="form-control"
                  name="nom"
                  placeholder="Nom de famille*"
                  required
                />
              </div>
              <div class="col-md-6">
                <input
                  type="text"
                  class="form-control"
                  name="prenom"
                  placeholder="Prénom*"
                  required
                />
              </div>
            </div>
            <input
              type="telephone"
              class="form-control"
              name="telephone"
              placeholder="Telephone*"
              required
            />
            <input
              type="email"
              class="form-control"
              name="email"
              placeholder="Email*"
              required
            />
            <input
              type="password"
              class="form-control"
              name="password"
              placeholder="Password*"
              required
            />
            <button type="submit" class="btn btn-success w-100" name="submit">
              S'inscrire
            </button>
            <hr />
            <div class="row">
              <div class="my-auto col-md-6">Vous avez déjà un compte ?</div>
              <div class="col-md-6">
                <a
                  role="button"
                  class="nav-link cursor-pointer"
                  id="sign_in-link"
                  data-bs-toggle="modal"
                  data-bs-target="#modal-sign-in"
                  data-bs-dismiss="modal"
                  ><i class="fa fa-sign-in-alt me-2"></i>Connexion</a
                >
              </div>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>
