<template>
  <div
    class="modal fade"
    id="modal-sign-in"
    tabindex="-1"
    aria-labelledby="modalSignInLabel"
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
          <i class="fa fa-sign-in-alt me-2"></i>Connexion
        </div>
        <div class="modal-body">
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
            <PasswordInput />
            <button type="submit" class="btn btn-success w-100" name="submit">
              Connexion
            </button>
            <div>
              <a href="#">Forgot your password?</a>
            </div>
            <hr />
            <div class="row">
              <div class="my-auto col-md-6">Vous n'avez pas de compte?</div>
              <div class="col-md-6">
                <a
                  role="button"
                  class="nav-link cursor-pointer"
                  id="sign_up-link"
                  data-bs-toggle="modal"
                  data-bs-target="#modal-sign-up"
                  data-bs-dismiss="modal"
                  ><i class="bi bi-person-lines-fill me-2"></i> S'inscrire</a
                >
              </div>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>
