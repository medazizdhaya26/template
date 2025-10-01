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
        <li class="nav-link pt-2">
          <a
            to="#org1"
            @click.enter="selectTab('org1')"
            @click="toggleSidebar"
            data-bs-toggle="org"
            data-bs-target="#home"
            type="button"
            role="org"
            aria-controls="home"
            aria-selected="true"
          >
            <span class="icon"><i class="bi bi-file-text"></i></span>
            <span class="title ms-2">Info Organisateur</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#org2"
            @click.enter="selectTab('org2')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="org"
            data-bs-target="org"
            type="button"
            role="org"
            aria-controls="org2"
            aria-selected="false"
          >
            <span class="icon"><i class="bi bi-bell-fill"></i></span>
            <span class="title ms-2">Mon Profile</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#org3"
            @click.enter="selectTab('org3')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="org"
            data-bs-target="org"
            type="button"
            role="org"
            aria-controls="org3"
            aria-selected="false"
          >
            <span class="icon"><i class="bi bi-person-circle"></i></span>
            <span class="title ms-2">Mes Filiales (Agences)</span>
          </a>
        </li>
        <li class="nav-link mt-3">
          <a
            to="#org4"
            @click.enter="selectTab('org4')"
            @click="toggleSidebar"
            id="home-tab"
            data-bs-toggle="org"
            data-bs-target="org"
            type="button"
            role="org"
            aria-controls="org4"
            aria-selected="false"
          >
            <span class="icon"><i class="bi bi-card-checklist"></i></span>
            <span class="title ms-2">Mes Packs</span>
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
      <div v-if="selectedTab === 'org1'">
        <OrganisateursInfo_org />
      </div>
      <div v-else-if="selectedTab === 'org2'">
        <OrganisateursProfile_org />
      </div>
      <div v-else-if="selectedTab === 'org3'">
        <OrganisateursMes_filiales />
      </div>
      <div v-else-if="selectedTab === 'org4'">
        <PacksPacks_org />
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
      selectedTab: "org1",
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
    selectTab(org) {
      this.selectedTab = org;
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
  transition: margin-left 0.7s;
}
</style>
