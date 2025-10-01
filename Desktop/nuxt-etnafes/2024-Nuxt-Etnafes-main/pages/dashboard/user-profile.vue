<template>
    <div class="body">
        <div class="container-x">

            <div ref="navigation" class="navigation">


                <ul>
                    <li>

                        <a href="#">
                            <span class="icon"><i class="bi bi-twitter"></i></span>
                            <span class="title">Etnafes</span>
                        </a>
                        <!--<span class="tooltip">Dashboard</span>-->
                    </li>
                    <li>
                        <a href="#">
                            <span class="icon"><i class="bi bi-bell"></i></span>
                            <span class="title">Notification</span>
                        </a>
                    </li>

                    <li>
                        <a href="/mon-profile">
                            <span class="icon"> <i class="bi bi-bookmark-heart"></i></span>
                            <span class="title">favorites</span>
                        </a>
                        <!--<span class="tooltip">Dashboard</span>-->
                    </li>
                    <li>
                        <a href="#">
                            <span class="icon"><i class="bi bi-card-checklist"></i></span>
                            <span class="title">Reservations</span>
                        </a>
                        <!--<span class="tooltip">Dashboard</span>-->
                    </li>
                    <li>
                        <a href="#" style="margin-top: 270px;">
                            <span class="icon"><i class="bi bi-power" id="log-out"></i></span>
                            <span class="title">Log Out</span>
                        </a>
                        <!--<span class="tooltip">Dashboard</span>-->
                    </li>
                </ul>



            </div>
        </div>

        <div class="container">
            <div ref="main" class="main">
                <div class="topbar">
                    <div class="toggle">
                        <button ref="btn" class="btn"><i class="bi bi-list"></i></button>
                    </div>
                    <div class="search">
                        <label>
                            <input type="text">
                            <i class="bi bi-search"></i>
                        </label>
                    </div>
                    <div class="user">
                        <img src="~assets/guide-1.jpg" class="w-100 ">
                    </div>
                </div>

                <div class="row  mt-4">
                    <div class="col-6 col-md-4 border border-dark me-2 card">.col-6 .col-sm-4</div>
                    <div class="col-6 col-md-4 border border-dark me-2 card" >.col-6 .col-sm-4</div>
                </div>
            </div>
        </div>
    </div>
</template>
<style>
.body {
    position: relative;
    min-height: 100vh;
    width: 100%;
    overflow-x: hidden;
}

.container-x {
    position: fixed;
    top: 0;
    left: -20px;

    width: 100%;

}



.navigation {
    position: fixed;
    width: 280px;
    height: 100%;
    box-shadow: 0 0 10px rgba(15, 15, 15, 0.658);
    transition: 0.5s;
    overflow: hidden;
}

.navigation.active {
    width: 80px;
}


@media (max-width: 782px) {
    .navigation.active {
        width: 0px
    }
}


.navigation ul {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
}

.navigation ul li {
    position: relative;
    list-style: none;
    border-top-left-radius: 30px;
    border-bottom-left-radius: 30px;
}

.navigation ul li:hover {
    background-color: rgb(228, 228, 153);
}

.navigation ul li:nth-child(1) {
    margin-bottom: 40px;
    pointer-events: none;
}

.navigation ul li a {
    position: relative;
    display: block;
    width: 100%;
    display: flex;
    text-decoration: none;
    color: black;
}

.navigation ul li:hover a {

    color: black;
}

.navigation ul li a .icon {
    position: relative;
    display: block;
    min-width: 60px;
    height: 60px;
    line-height: 60px;
    text-align: center;
}

.navigation ul li a .icon i {
    font-size: 1.75rem;
}

.navigation ul li a .title {
    position: relative;
    display: block;
    padding: 0 10px;
    height: 60px;
    line-height: 60px;
    text-align: start;
    white-space: nowrap;
}

.navigation ul li:hover a::before {
    content: "";
    position: absolute;
    right: 0;
    top: -50px;
    width: 50px;
    height: 50px;
    background-color: transparent;
    border-radius: 50%;
    box-shadow: 35px 35px 0 10px var(--white);
    pointer-events: none;
}

.navigation ul li:hover a::after {
    content: "";
    position: absolute;
    right: 0;
    bottom: -50px;
    width: 50px;
    height: 50px;
    background-color: transparent;
    border-radius: 50%;
    box-shadow: 35px 35px 0 10px var(--white);
    pointer-events: none;
}

.navigation .profile-content {
    position: absolute;
    padding: 10px 6px;
    height: 60px;
    color: #080707;
    bottom: 0;
}



/*---------------------------------------
    Main           
  -----------------------------------------*/
.main {
    position: absolute;
    top: 0;
    left: 300px;
    width: calc(100% - 270px);
    min-height: 100vh;
    background: white;
    transition: 0.5s;

}

.main.active {
    width: calc(100%-80px);
    left: 80px;
}

.main .btn {
    position: absolute;
    color: black;
    left: -60%;
    top: -5px;
    font-size: 40px;
    height: 30px;
    width: 50px;
    text-align: center;
    line-height: 50px;
    transform: translateX(-50%)
}

.topbar {
    width: 100%;
    height: 60px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 50px;
}

.toggle {
    position: relative;
    top: 0;
    width: 60px;
    height: 60px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 2.5rem;
    cursor: pointer
}

.search {
    position: relative;
    width: 400px;
    margin: 0 10px;

}

.search label {
    position: relative;
    width: 100%;
}

.search label input {
    width: 100%;
    height: 40px;
    border-radius: 40px;
    padding: 5px 20px;
    padding-left: 35px;
    font-size: 16px;
    outline: none;
    border: 1px solid var(black);

}

.search label i {
    position: absolute;
    top: 0;
    left: 18px;
    padding: 5px;
    font-size: 1.2rem;
}

@media (max-width: 768px) {
    .toggle {
        order: 1;
        left: -120px
            /* Change the order to display toggle on the right */
    }

    .search {
        display: none;
    }

    .user {
        display: none;
    }
}

.user {
    position: relative;
    width: 50px;
    height: 50px;
    border-radius: 40%;
    overflow: hidden;
    cursor: pointer;

}


  .card{
    position: relative;
    background:white;

    padding:30px;
    border-radius: 20px;
    display:flex;
    justify-content: space-between;
    cursor: pointer;
    box-shadow: 0 7px 25px rgba(0,0,0,0.08);
    

  }

/*---------------------------------------
   Card         
  -----------------------------------------*/
</style>


<script setup>
const btn = ref(null);
const navigation = ref(null);
const main = ref(null);

onMounted(() => {
    btn.value.addEventListener('click', () => {
        navigation.value.classList.toggle('active');
        main.value.classList.toggle('active');
    });
});
</script>
