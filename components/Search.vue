<template>
  <div class="position-relative p-2" style="margin-top: -190px">
    <div class="">
      <ul class="nav nav-tabs border-none" id="nav-tabs" role="tablist">
        <li class="nav-item">
          <a
            class="nav-link active"
            data-bs-toggle="tab"
            href="#circuits"
            role="tab"
            >Circuits</a
          >
        </li>
        <li class="nav-item">
          <a
            class="nav-link"
            data-bs-toggle="tab"
            href="#hebergement"
            role="tab"
            >Hébergement</a
          >
        </li>

        <a href="/PacksTours" class="nav-item nav-link">Proximité</a>
      </ul>
    </div>
    <div class="tab-content">
      <div class="tab-pane show active" id="circuits" role="tabpanel">
        <div
          class="tab-content bg-light border rounded-top overflow-visible"
          style="border-radius: 0px 10px 60px 60px !important; padding: 8px"
        >
          <form>
            <div class="row g-3 rounded-left-0">
              <!-- Destination Départ Dropdown -->
              <div
                class="mb-3 col-sm-12 col-md-auto position-relative mx-auto text-center"
              >
                <label for="depart-pays" class="form-label">Départ</label>
                <div class="input-group">
                  <span class="input-group-text border-0"
                    ><i class="bi bi-geo-alt"></i
                  ></span>
                  <select
                    class="form-select rounded-pill"
                    id="depart-pays"
                    name="depart-pays"
                  >
                    <option value="Tunisie" selected>Tunisie</option>
                    <option value="France">France</option>
                    <option value="Germany">Germany</option>
                    <!-- Add more options as needed -->
                  </select>
                </div>
              </div>

              <!-- Destination Arrivée Dropdown -->
              <div
                class="mb-3 col-sm-12 col-md-auto position-relative mx-auto text-center"
              >
                <label for="arrivee-pays" class="form-label">Arrivée</label>
                <div class="input-group">
                  <span class="input-group-text border-0"
                    ><i class="bi bi-geo-alt"></i
                  ></span>
                  <select
                    class="form-select rounded-pill"
                    id="arrivee-pays"
                    name="arrivee-pays"
                  >
                    <option value="France" selected>France</option>
                    <option value="Tunisie">Tunisie</option>
                    <option value="Germany">Germany</option>
                    <!-- Add more options as needed -->
                  </select>
                </div>
              </div>

              <!-- Date -->
              <div class="mb-3 col-sm-12 col-md-auto mx-auto text-center">
                <label for="date-depart" class="form-label">Date</label>
                <div class="input-group">
                  <span class="input-group-text border-0"
                    ><i class="bi bi-calendar-check"></i
                  ></span>
                  <input
                    type="date"
                    id="date-depart"
                    class="form-control text-start pl-5 rounded-pill"
                    placeholder="Départ"
                    required
                  />
                </div>
              </div>

              <!-- Travelers -->
              <div class="mb-3 col-sm-12 col-md-auto mx-auto text-center">
                <label for="travelers" class="form-label">Voyageurs</label>
                <div class="dropdown">
                  <button
                    class="btn btn-white rounded-pill dropdown-toggle border border-1"
                    type="button"
                    id="travelersDropdown"
                    data-bs-toggle="dropdown"
                    aria-expanded="false"
                  >
                    Voyageurs
                  </button>
                  <ul
                    class="dropdown-menu position-absolute w-20"
                    aria-labelledby="travelersDropdown"
                  >
                    <li>
                      <div class="container">
                        <div class="row">
                          <div class="col-12">
                            <label class="form-label">
                              Nombre de Voyageurs
                              <span class="text-danger">*</span>
                            </label>
                            <input
                              type="number"
                              class="form-control"
                              id="adults"
                              name="adults"
                              value="2"
                              min="1"
                              aria-label="Nombre d`adultes"
                              required
                            />
                          </div>
                        </div>
                      </div>
                    </li>
                  </ul>
                </div>
              </div>
              <!-- Bouton Recherche -->
              <div class="col-sm-12 col-md-auto mx-auto text-center">
                <button
                  type="submit"
                  class="btn-lg btn-success btn-sm rounded-pill"
                  name="submit"
                >
                  Recherche
                </button>
              </div>
            </div>
          </form>
        </div>
      </div>
      <div class="tab-pane fade" id="hebergement" role="tabpanel">
        <div
          class="tab-content bg-light border rounded-top overflow-visible"
          style="border-radius: 0px 60px 60px 60px !important; padding: 8px"
        >
          <form>
            <div class="row g-3 align-items-center rounded-left-0">
              <!-- Pays Dropdown -->
              <div
                class="mb-3 col-sm-12 col-md-auto position-relative mx-auto text-center"
              >
                <label for="hebergement-pays" class="form-label"
                  >Destination</label
                >
                <div class="input-group">
                  <span class="input-group-text border-0"
                    ><i class="bi bi-geo-alt"></i
                  ></span>
                  <select
                    class="form-select rounded-pill"
                    id="hebergement-pays"
                    name="hebergement-pays"
                  >
                    <option value="Tunisie" selected>Tunisie</option>
                    <option value="France">France</option>
                    <option value="Germany">Germany</option>
                    <!-- Add more options as needed -->
                  </select>
                </div>
              </div>

              <!-- Départ -->
              <div class="mb-3 col-sm-12 col-md-auto mx-auto text-center">
                <label for="hebergement-date-depart" class="form-label"
                  >Date De Départ</label
                >
                <div class="input-group">
                  <span class="input-group-text border-0"
                    ><i class="bi bi-calendar-check"></i
                  ></span>
                  <input
                    type="date"
                    id="hebergement-date-depart"
                    class="form-control text-start pl-5 rounded-pill"
                    placeholder="Départ"
                    required
                  />
                </div>
              </div>

              <!-- Arrivée -->
              <div class="mb-3 col-sm-12 col-md-auto mx-auto text-center">
                <label for="hebergement-date-arrivee" class="form-label"
                  >Date D`Arrivée</label
                >
                <div class="input-group">
                  <span class="input-group-text border-0"
                    ><i class="bi bi-calendar-check"></i
                  ></span>
                  <input
                    type="date"
                    id="hebergement-date-arrivee"
                    class="form-control text-start pl-5 rounded-pill"
                    placeholder="Départ"
                    required
                  />
                </div>
              </div>

              <!-- Travelers -->
              <div class="mb-3 col-sm-12 col-md-auto mx-auto text-center">
                <label for="hebergement-travelers" class="form-label"
                  >Voyageurs</label
                >
                <div class="dropdown">
                  <button
                    class="btn btn-white rounded-pill dropdown-toggle border border-1"
                    type="button"
                    id="hebergementTravelersDropdown"
                    data-bs-toggle="dropdown"
                    aria-expanded="false"
                  >
                    Voyageurs
                  </button>
                  <ul
                    class="dropdown-menu position-absolute w-50"
                    aria-labelledby="hebergementTravelersDropdown"
                  >
                    <li>
                      <div class="container">
                        <div class="row">
                          <div class="col-12">
                            <label class="form-label"
                              >Adultes <span class="text-danger">*</span></label
                            >
                            <input
                              type="number"
                              class="form-control"
                              id="hebergement-adults"
                              name="hebergement-adults"
                              value="2"
                              min="1"
                              aria-label="Nombre d`adultes"
                              required
                            />
                          </div>
                          <div class="col-12">
                            <label class="form-label">Enfants</label>
                            <input
                              type="number"
                              class="form-control"
                              id="hebergement-children"
                              name="hebergement-children"
                              value="0"
                              min="0"
                              aria-label="Nombre d&rsquo;enfants"
                            />
                          </div>
                        </div>
                      </div>
                    </li>
                  </ul>
                </div>
              </div>
              <!-- Bouton Recherche -->
              <div class="col-sm-12 col-md-auto mx-auto text-center">
                <button
                  type="submit"
                  class="btn-lg btn-success btn-sm rounded-pill"
                  name="submit"
                >
                  Recherche
                </button>
              </div>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>
