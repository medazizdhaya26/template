<template>
  <nav
    class="navbar navbar-expand-lg navbar-light bg-gray"
    aria-label="Main navigation"
  >
    <div class="container-fluid">
      <NuxtLink to="/" class="navbar-brand active p-0">
        <img src="~assets/logo.webp" class="img-fluid w-50" alt="Image" />
      </NuxtLink>
      <button
        class="navbar-toggler"
        type="button"
        data-bs-toggle="collapse"
        data-bs-target="#navbarCollapse"
        aria-controls="navbarCollapse"
        aria-expanded="false"
        aria-label="Toggle navigation"
      >
        <span class="fa fa-bars"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarCollapse">
        <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
          <li class="nav-item">
            <NuxtLink
              class="nav-link"
              to="/circuits-touristiques-randonnee-event"
              >Circuits</NuxtLink
            >
          </li>
          <li class="nav-item">
            <NuxtLink class="nav-link" to="/hebergement-maison-hote"
              >Maison d'hote</NuxtLink
            >
          </li>
          <li class="nav-item">
            <NuxtLink class="nav-link" to="/produits-artisanaux-handmade"
              >Artisans</NuxtLink
            >
          </li>
          <li class="nav-item">
            <NuxtLink
              class="nav-link"
              to="/produits-artisanaux-handmade/artisan"
              >Blog</NuxtLink
            >
          </li>

          <li class="nav-item dropdown">
            <a
              class="nav-link dropdown-toggle"
              href="/"
              id="dropdown01"
              data-bs-toggle="dropdown"
              aria-expanded="false"
              >TND</a
            >
            <ul class="dropdown-menu" aria-labelledby="dropdown01">
              <li><a class="dropdown-item" href="/">EUR</a></li>
              <li><a class="dropdown-item" href="/">USD</a></li>
            </ul>
          </li>
          <li class="nav-item dropdown">
            <a
              class="nav-link dropdown-toggle"
              href="/"
              id="dropdown02"
              data-bs-toggle="dropdown"
              aria-expanded="false"
              >Français</a
            >
            <ul class="dropdown-menu" aria-labelledby="dropdown02">
              <li><a class="dropdown-item" href="/">Français</a></li>
              <li><a class="dropdown-item" href="/">English</a></li>
            </ul>
          </li>
        </ul>
        <div class="nav-item dropdown">
          <a
            class="btn btn-light rounded-pill py-0 px-4 bnav-link dropdown-toggle"
            href="/"
            id="dropdown03"
            data-bs-toggle="dropdown"
            aria-expanded="false"
            ><i class="bi bi-person-circle" style="font-size: 25px"></i
          ></a>
          <ul class="leftsubmenu dropdown-menu" aria-labelledby="dropdown03">
            <li class="nav-item">
              <NuxtLink
                to="#"
                id="sign-up-link"
                data-bs-toggle="modal"
                data-bs-target="#modal-sign-up"
                class="dropdown-item"
              >
                <i class="bi bi-person-lines-fill me-2"></i> Inscription
              </NuxtLink>
            </li>
            <li>
              <NuxtLink
                to="#"
                id="sign-in-link"
                data-bs-toggle="modal"
                data-bs-target="#modal-sign-in"
                class="dropdown-item"
              >
                <i class="fa fa-sign-in-alt me-2"></i> Connexion
              </NuxtLink>
            </li>
          </ul>
        </div>
        <!-- <form class="d-flex">
          <input
            class="form-control me-2"
            type="search"
            placeholder="Search"
            aria-label="Search"
          />
          <button class="btn btn-outline-success" type="submit">Search</button>
        </form> -->
      </div>
    </div>
  </nav>
  <ModalSignUp />
  <ModalSignIn />
</template>
<script setup>
import { onMounted } from "vue";

onMounted(() => {
  document
    .querySelectorAll('[data-bs-target="#modal-form"]')
    .forEach((element) => {
      element.addEventListener("click", (event) => {
        const tabTarget = event.currentTarget.getAttribute("data-tab-target");
        const myModal = new bootstrap.Modal(
          document.getElementById("modal-form")
        );
        myModal.show();

        const triggerEl = document.querySelector(`#${tabTarget}-tab`);
        bootstrap.Tab.getInstance(triggerEl).show();
      });
    });
});
</script>
