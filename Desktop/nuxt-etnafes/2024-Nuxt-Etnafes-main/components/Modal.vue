<template>
  <div
    class="modal fade"
    id="modal-form"
    tabindex="-1"
    aria-labelledby="exampleModalLabel"
    aria-hidden="true"
  >
    <div class="modal-dialog modal-md">
      <div class="modal-content modal-popup">
        <div class="modal-header">
          <img src="~assets/logo.webp" class="img-fluid w-25" alt="Image" />

          <button
            type="button"
            class="btn-close close"
            data-bs-dismiss="modal"
            aria-label="Close"
          ></button>
        </div>

        <div class="modal-body">
          <div class="container-fluid">
            <div class="row">
              <div class="col-md-12 col-sm-12">
                <!-- NAV TABS -->
                <ul class="nav nav-tabs" id="myTabs" role="tablist">
                  <li class="active">
                    <a
                      class="nav-link active"
                      id="sign_up-tab"
                      data-bs-toggle="tab"
                      href="#sign_up"
                      role="tab"
                      ><i class="bi bi-person-lines-fill me-2"></i
                      >Inscription</a
                    >
                  </li>
                  <li class="active">
                    <a
                      class="nav-link"
                      id="sign_in-tab"
                      data-bs-toggle="tab"
                      href="#sign_in"
                      role="tab"
                      ><i class="fa fa-sign-in-alt me-2"></i>Connexion</a
                    >
                  </li>
                </ul>

                <!-- TAB PANES -->
                <div class="tab-content">
                  <div
                    class="tab-pane fade show active"
                    id="sign_up"
                    role="tabpanel"
                  >
                    <form action="#" method="post">
                      <div class="row">
                        <div class="col-md-6">
                          <!-- Pays Dropdown -->
                          <div class="form-group">
                            <select
                              class="form-control"
                              id="Pays"
                              name="Pays"
                              required
                            >
                              <option value="France">France</option>
                              <option value="Germany">Germany</option>
                              <option value="Germany">Germany</option>
                              <option value="Germany">Germany</option>
                              <option value="Germany">Germany</option>
                              <option value="Germany">Germany</option>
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
                              placeholder="Ville"
                              required
                            />
                          </div>
                        </div>
                      </div>

                      <!-- Other Form Inputs -->
                      <input
                        type="text"
                        class="form-control"
                        name="name"
                        placeholder="Name"
                        required
                      />
                      <input
                        type="telephone"
                        class="form-control"
                        name="telephone"
                        placeholder="Telephone"
                        required
                      />
                      <input
                        type="email"
                        class="form-control"
                        name="email"
                        placeholder="Email"
                        required
                      />
                      <input
                        type="password"
                        class="form-control"
                        name="password"
                        placeholder="Password"
                        required
                      />
                      <button
                        type="submit"
                        class="btn btn-success btn-lg"
                        name="submit"
                      >
                        S'inscrire
                      </button>
                      <div>
                        Vous avez déjà un compte ?
                        <ul class="nav nav-tabs">
                          <li class="active">
                            <a
                              class="nav-link"
                              id="sign_in-tab"
                              data-bs-toggle="tab"
                              href="#sign_in"
                              role="tab"
                              ><i class="fa fa-sign-in-alt me-2"></i
                              >Connexion</a
                            >
                          </li>
                        </ul>
                      </div>
                    </form>
                  </div>

                  <div class="tab-pane fade" id="sign_in" role="tabpanel">
                    <form action="#" method="post">
                      <input
                        type="email"
                        class="form-control"
                        name="email"
                        placeholder="Email"
                        required
                      />
                      <input
                        type="password"
                        class="form-control"
                        name="password"
                        placeholder="Password"
                        required
                      />
                      <button
                        type="submit"
                        class="btn btn-success"
                        name="submit"
                      >
                        Connexion
                      </button>
                      <div>
                        <a href="">Forgot your password?</a>
                      </div>
                    </form>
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
