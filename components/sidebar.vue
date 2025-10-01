<template>
    <div id="app">

        <div class="d-lg-none text-center mb-3">
            <img src="~assets/logo.webp" class="img-fluid" alt="Image" style="width:100px;">
        </div>

        <!-- Navbar Brand - Visible only on Large Screens -->
        <a href="/" class="navbar-brand p-0 d-none d-lg-none justify-content-center">
            <h2 class="m-0">
                <img src="~assets/logo.webp" class="img-fluid rounded-top" alt="Image" style="width:100px;">
            </h2>
        </a>
      <!-- Sidebar -->
      <aside id="layout-menu" :class="{ 'active': isSidebarOpen }" class="sidebar">
            <div class="container-fluid" style="margin-top: 80px;">
                <div style="justify-content: center; align-items: center; display: flex; flex-direction: column; text-align: center;"
                    class="border-bottom pb-4 m-4">
                    <img src="~assets/guide-3.jpg" alt="hedi" style="width: 100px;" class="rounded-circle">
                    <h6 style="font-size: 22px; margin: 10px;">hedi hedi</h6>
                </div>

                <!-- Navbar links -->
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link" aria-current="page" href="/user-profile"><i class="bi bi-card-list"></i>Information
                            Personnel</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="bi bi-bell"></i>Notification</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/mon-profile"><i class="bi bi-person"></i>mon Profile</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="bi bi-star"></i>Mes favoris</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="bi bi-box-arrow-in-left"></i>Se déconnecter</a>
                    </li>
                </ul>
            </div>

            <!-- Responsive Navbar links -->
            <div class="collapse navbar-collapse d-lg-none d-flex" id="navbarSupportedContent">
                <ul class="navbar-nav  ">
                    <li class="nav-item ">
                        <a class="nav-link " href="#"> <i class="bi bi-cash"></i> TND</a>
                    </li>
                    <li class="nav-item ">
                        <a class="nav-link" href="#"><i class="bi bi-flag-fill"></i>Français</a>
                    </li>
                </ul>
            </div>
   
        </aside>
  
      <!-- Main content -->
      <div class="main-content">
        <!-- Custom toggle button for the sidebar (visible on smaller screens) -->
        <button class="sidebar-toggle d-lg-none" @click="toggleSidebar">
          <span class="toggle-icon" :class="{ 'open': isSidebarOpen }"></span>
        </button>
        <!-- Content -->
      </div>
    </div>
  </template>
  
  <script>
  export default {
    data() {
      return {
        isSidebarOpen: true // Set initial value to true for web version
      };
    },
    methods: {
      toggleSidebar() {
        this.isSidebarOpen = !this.isSidebarOpen;
      }
    }
  };
  </script>
  <style>
  .sidebar-toggle {
    position: fixed;
    top: 20px;
    left: 20px;
    background: #333;
    border: none;
    cursor:grab;
    transition: all 0.3s ease;

    height: 3px;
}

.toggle-icon {
    display: block;
    width: 30px;
    height: 3px;
    background-color: #333;
    transition: all 0.3s ease;
}

.toggle-icon.open {
    transform: rotate(55deg);
}

.toggle-icon.open:before,
.toggle-icon.open:after {
    top: 0;
    transform: rotate(100deg);
}

.toggle-icon:before,
.toggle-icon:after {
    content: '';
    position: absolute;
    width: 30px;
    height: 3px;
    transition: all 0.3s ease;
}

.toggle-icon:before {
    top: -10px;
}

.toggle-icon:after {
    top: 10px;
}

/* Sidebar styles */
.sidebar {
    position: fixed;
    top:0;
    left: -250px;
    /* Initially off-screen */
    bottom: 0;
    width: 220px;
    background-color: #fff;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    transition: left 0.3s ease;
    /* Transition effect */
}

.sidebar.active {
    left: 0;
    /* Move sidebar onto the screen */
}

</style>
  
