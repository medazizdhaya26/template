<template>
  <div>
    <!-- Sidebar à Gauche -->
    <div class="sidebar bg-ligh text-dark " :class="{ active: isSidebarOpen }">
      <ul
        class="nav flex-column text-center"
        :style="{ marginTop: isMobile ? '75px' : '20px' }"
      >
        <li>
          <img
            src="~assets/guide-1.jpg"
            class="w-100 rounded-circle mt-5"
            style="max-width: 50px; height: auto"
          />
          <p class="text-red-400">
            Mohamed Hedi <br />
            Trablesi
          </p>
        </li>
      </ul>
      <ul class="nav flex-column">
        <li class="nav-link pt-2">
          <a
            to="#info1"
            @click.enter="selectTab('info1')"
            @click="toggleSidebar"
            data-bs-toggle="info"
            data-bs-target="#home"
            type="button"
            role="info"
            aria-controls="home"
            aria-selected="true"
          >
            <span class="icon text-dark"><i class="bi bi-file-text"></i></span>
            <span class="title ms-2 text-dark">Infos Artisan</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#info2"
            @click.enter="selectTab('info2')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="info"
            data-bs-target="info"
            type="button"
            role="info"
            aria-controls="info3"
            aria-selected="false"
          >
            <span class="icon text-dark"><i class="bi bi-person-circle"></i></span>
            <span class="title ms-2 text-dark">Profile</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#info3"
            @click.enter="selectTab('info3')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="info"
            data-bs-target="info"
            type="button"
            role="info"
            aria-controls="info4"
            aria-selected="false"
          >
            <span class="icon text-dark"><i class="bi bi-plus-square"></i></span>
            <span class="title ms-2 text-dark">Ajouter produit</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#info4"
            @click.enter="selectTab('info4')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="info"
            data-bs-target="info"
            
            type="button"
            role="info"
            aria-controls="info5"
            aria-selected="false"
          >
            <span class="icon text-dark"><i class="bi bi-stack"></i></span>
            <span class="title ms-2 text-dark">Mes produits</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <NuxtLink to="/">
            <span class="icon text-dark"><i class="bi bi-power"></i></span>
            <span class="title ms-2 text-dark">Se déconnecter</span>
          </NuxtLink>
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
              <a href="">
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
      <div v-if="selectedTab === 'info1'">
        <info_artisans />
      </div>
      <div v-else-if="selectedTab === 'info2'">
        <Profile_artisans />
      </div>
      <div v-else-if="selectedTab === 'info3'">
        <ajt_prouduit_artisan />
      </div>
      <div v-else-if="selectedTab === 'info4'">
        <prouduit_artisan />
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
      selectedTab: "info1",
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
    selectTab(info) {
      this.selectedTab = info;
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
