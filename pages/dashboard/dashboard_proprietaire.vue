<template>
  <div>
    <!-- Sidebar à Gauche -->
    <div class="sidebar bg-white text-dark" :class="{ active: isSidebarOpen }">
      <ul
        class="nav flex-column text-center"
        :style="{ marginTop: isMobile ? '75px' : '20px' }"
      >
        <li>
          <img
            src="~assets/guide-1.jpg"
            class="w-100 rounded-circle"
            style="max-width: 50px; height: auto"
          />
          <p>
            Mohamed Hedi <br />
            Trablesi
          </p>
        </li>
      </ul>
      <ul class="nav flex-column">
        <hr class="mx-4" />
      </ul>
      <ul class="nav flex-column">
        <li class="nav-link pt-2">
          <a
            to="#heb1"
            @click.enter="selectTab('heb1')"
            @click="toggleSidebar"
            data-bs-toggle="heb"
            data-bs-target="#home"
            type="button"
            role="heb"
            aria-controls="home"
            aria-selected="true"
          >
            <span class="icon"><i class="bi bi-file-text"></i></span>
            <span class="title ms-2">Infos Hébergement</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#heb2"
            @click.enter="selectTab('heb2')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="heb"
            data-bs-target="heb"
            type="button"
            role="heb"
            aria-controls="heb2"
            aria-selected="false"
          >
            <span class="icon"><i class="bi bi-person-circle"></i></span>
            <span class="title ms-2">Mon Profile</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#heb3"
            @click.enter="selectTab('heb3')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="heb"
            data-bs-target="heb"
            type="button"
            role="heb"
            aria-controls="heb3"
            aria-selected="false"
          >
            <span class="icon"><i class="bi bi-card-checklist"></i></span>
            <span class="title ms-2">Ajouter hébergement</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#heb4"
            @click.enter="selectTab('heb4')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="heb"
            data-bs-target="heb"
            type="button"
            role="heb"
            aria-controls="heb4"
            aria-selected="false"
          >
            <span class="icon"><i class="bi bi-card-checklist"></i></span>
            <span class="title ms-2">Mes hébergements</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#heb5"
            @click.enter="selectTab('heb5')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="heb"
            data-bs-target="heb"
            type="button"
            role="heb"
            aria-controls="heb5"
            aria-selected="false"
          >
            <span class="icon"><i class="bi bi-card-checklist"></i></span>
            <span class="title ms-2">Mes réservations</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a>
            <span class="icon"><i class="bi bi-power"></i></span>
            <span class="title ms-2">Se déconnecter</span>
          </a>
        </li>
      </ul>
    </div>

    <!-- Contenu Principal -->
    <div
      class="main-content"
      :style="{ marginLeft: isMobile ? '100px' : '200px' }"
    >
      <!-- Topbar en Haut -->
      <div class="topbar bg-primary text-white py-2 sticky-top">
        <div class="container">
          <div class="d-flex justify-content-between align-items-center">
            <div class="toggle">
              <button ref="btn" class="btn" @click="toggleSidebar">
                <i class="bi bi-list text-white"></i>
              </button>
            </div>

            <div class="search" v-if="!isMobile">
              <label>
                <input type="text" />
                <i class="bi bi-search ps-2"></i>
              </label>
            </div>
            <div class="user">
              <a href="/">
                <img
                  src="~assets/logo.webp"
                  class="img-fluid rounded-top"
                  alt="Image"
                  style="width: 130px"
                />
              </a>
            </div>
          </div>
        </div>
      </div>
      <div v-if="selectedTab === 'heb1'">
        <Hebergsinfo_hebergs />
      </div>
      <div v-else-if="selectedTab === 'heb2'">
        <HebergsProfile_hebergs />
      </div>
      <!-- <div v-else-if="selectedTab === 'heb3'">  
          <ajouter_hebers/>
        </div>-->
      <div v-else-if="selectedTab === 'heb4'">
        <HebergsMesheber />
      </div>
      <div v-else-if="selectedTab === 'heb5'">
        <HebergsResv_hebergs />
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      isSidebarOpen: true,
      isMobile: false,
      selectedTab: "heb1",
      isVisible: false,
    };
  },
  methods: {
    toggleSidebar() {
      this.isSidebarOpen = !this.isSidebarOpen;
    },
    checkMobile() {
      this.isMobile = window.innerWidth <= 768;
    },
    selectTab(heb) {
      this.selectedTab = heb;
    },
  },
  mounted() {
    this.checkMobile();
    window.addEventListener("resize", this.checkMobile);
  },
  beforeUnmount() {
    window.removeEventListener("resize", this.checkMobile);
  },
};
</script>

<style scoped>
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  bottom: 0;
  width: 200px;
  z-index: 1000;
  box-shadow: 0 0 10px rgba(15, 15, 15, 0.658);
  transition: 0.2s;
  overflow: hidden;
}
.toggle {
  display: none;
}
@media (max-width: 768px) {
  .topbar {
    width: 100%;
  }
  .search {
    display: none;
  }
  .sidebar.active {
    width: 0px;
  }
  .main-content {
    margin-left: 0 !important;
  }
  .toggle {
    display: block;
  }
}
.main-content {
  transition: margin-left 0.5s;
}
</style>
