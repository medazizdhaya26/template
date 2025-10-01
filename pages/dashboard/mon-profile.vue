<template>
  <div class="container">
    <div class="row">
      <div class="col-lg-3">
        <test />
      </div>

      <!-- Main Content -->

      <!-- Main Content -->
      <div class="col-lg-6 border border-light" style="margin-top: 100px">
        <form class="row g-3">
          <h5>Modifier votre profile</h5>
          <div class="col-md-6">
            <label for="inputEmail4" class="form-label">Email</label>
            <input type="email" class="form-control" id="inputEmail4" />
          </div>
          <div class="col-md-6">
            <label for="inputPassword4" class="form-label">Password</label>
            <input type="password" class="form-control" id="inputPassword4" />
          </div>
          <div class="col-12">
            <label for="inputAddress" class="form-label">Address</label>
            <input
              type="text"
              class="form-control"
              id="inputAddress"
              placeholder="1234 Main St"
            />
          </div>
          <div class="col-12">
            <label for="inputAddress2" class="form-label">Address 2</label>
            <input
              type="text"
              class="form-control"
              id="inputAddress2"
              placeholder="Apartment, studio, or floor"
            />
          </div>
          <div class="col-md-6">
            <label for="inputCity" class="form-label">City</label>
            <input type="text" class="form-control" id="inputCity" />
          </div>
          <div class="col-md-4">
            <label for="inputState" class="form-label">State</label>
            <select id="inputState" class="form-select">
              <option selected>Choose...</option>
              <option>...</option>
            </select>
          </div>
          <div class="col-md-2">
            <label for="inputZip" class="form-label">Zip</label>
            <input type="text" class="form-control" id="inputZip" />
          </div>
          <div class="col-12">
            <div class="form-check">
              <input class="form-check-input" type="checkbox" id="gridCheck" />
              <label class="form-check-label" for="gridCheck">
                Check me out
              </label>
            </div>
          </div>
          <div class="col-12">
            <button type="submit" class="btn btn-primary">Sign in</button>
          </div>
        </form>
      </div>

      <!-- Avatar Section -->
      <div class="col-lg-3" style="margin-top: 100px">
        <div class="card">
          <img
            src="~assets/avatar.png"
            class="card-img-top w-50 mx-auto mt-3"
            alt="avatar"
          />
          <div class="card-body">
            <label
              for="passwordToggle"
              class="card-text"
              style="
                cursor: pointer;
                justify-content: center;
                display: flex;
                align-items: center;
              "
              >changer le mot de passe 🔑</label
            >
            <input type="checkbox" id="passwordToggle" />
            <div id="passwordInput" class="hidden">
              <input type="password" placeholder="Enter new password" />
              <button class="btn">Save</button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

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
