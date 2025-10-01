<template>
  <div class="body">
    <div class="sidebar">
      <div class="logo-content">
        <div class="logo">
          <div class="logo-name">
            <img
              src="~assets/logo.webp"
              class="img-fluid rounded-top"
              alt="Image"
              style="width: 130px"
            />
          </div>
        </div>
        <i class="bi bi-list" id="btn"></i>
      </div>
      <ul class="nav-list">
        <li>
          <a href="dashboard/user-profile">
            <i class="bi bi-person-bounding-box"></i>
            <span class="links-name">information</span>
          </a>
          <!--<span class="tooltip">Dashboard</span>-->
        </li>
        <li>
          <a href="#">
            <i class="bi bi-bell"></i>
            <span class="links-name">Notification</span>
          </a>
        </li>
        <li>
          <a href="/mon-profile">
            <i class="bi bi-person"></i>
            <span class="links-name">my profile</span>
          </a>
          <!--<span class="tooltip">Dashboard</span>-->
        </li>
        <li>
          <a href="#">
            <i class="bi bi-bookmark-heart"></i>
            <span class="links-name">favorites</span>
          </a>
          <!--<span class="tooltip">Dashboard</span>-->
        </li>
        <li>
          <a href="#">
            <i class="bi bi-card-checklist"></i>
            <span class="links-name">Reservations</span>
          </a>
          <!--<span class="tooltip">Dashboard</span>-->
        </li>
      </ul>
      <div class="profile-content">
        <div class="profile">
          <div class="profile-details">
            <img src="~assets/blog-1.jpg" />
            <div class="name-job">
              <div class="name">hedi</div>
              <div class="job">user</div>
            </div>
          </div>
          <i class="bi bi-power" id="log-out"></i>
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
  overflow: hidden;
}
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  height: 100%;
  width: 240px;
  background: #fff;
  padding: 6px 14px;
  box-shadow: 0 0 10px rgba(14, 13, 13, 0.1);
}
.sidebar .logo-content .logo {
  color: #161515;
  display: flex;
  height: 50px;
  width: 100%;
  align-items: center;
  margin-left: 50px;
}
.logo-content .logo i {
  font-size: 28px;
  margin-right: 5px;
}
.logo-content .logo .logo-name {
  font-size: 28px;
  font-weight: 400;
  display: flex;
  justify-content: center;
  align-items: center;
}

.sidebar #btn {
  position: absolute;
  color: #0f0e0e;
  left: 90%;
  top: 6px;
  font-size: 20px;
  height: 50px;
  width: 50px;
  text-align: center;
  line-height: 50px;
  transform: translateX(-50%);
}
.sidebar ul {
  margin-top: 20px;
}
.sidebar ul li {
  position: relative;
  height: 50px;
  width: 100%;
  margin: 0 5px;
  list-style: none;
  line-height: 50px;
  border-radius: 12px;
}
.sidebar ul li a {
  color: #1a1818;
  display: flex;
  align-items: center;
  text-decoration: none;
  transition: all 0.4s ease;
  border-radius: 12px;
}
.sidebar ul li a:hover {
  color: #11011d;
  background: #ebc7c7;
}
.sidebar ul li a i {
  height: 50px;
  min-width: 50px;
  border-radius: 12px;
  line-height: 50px;
  text-align: center;
  transition: all 0.4s ease;
}
.sidebar .profile-content {
  position: absolute;
  padding: 10px 6px;
  height: 60px;
  color: #080707;
  bottom: 0;
  left: 0;
}
.sidebar .profile-content .profile {
  position: relative;
  padding: 0px 0px;
  height: 80px;
  background: #eeedf7;
}
.profile-content .profile .profile-details {
  display: flex;
  align-items: center;
}
.profile .profile-details img {
  height: 45px;
  width: 45px;
  object-fit: cover;
  border-radius: 22px;
}
.profile .profile-details .name-job {
  margin-left: 185px;
}
.profile .profile-details .name {
  font-size: 18px;
  font-weight: 200;
  margin-left: -100px;
}
.profile .profile-details .job {
  font-size: 12px;
  font-weight: 200;
  margin-left: -100px;
}
.profile #log-out {
  position: absolute;
  left: 100%;
  top: 0px;
  transform: translateX(-50%);
  min-width: 50px;
  line-height: 50px;
  font-size: 20px;
  border-radius: 12px;
}
.home-content {
  position: absolute;
  height: 100%;
  top: 0px;
  left: 240px;
}
.home-content .text {
  font-size: 25px;
  font-weight: 500;
  color: #1d1b31;
  margin-top: 12px;
}
</style>
