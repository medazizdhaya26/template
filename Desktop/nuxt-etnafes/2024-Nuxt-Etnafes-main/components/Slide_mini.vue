<template>
    <div
      class="container-fluid d-flex align-items-center justify-content-center "
    >
      <div class="row justify-content-center g-1" >
        <div
          id="carouselItems"
          class="carousel slide"
          data-bs-ride="carousel"
        >
          <div class="carousel-inner">
            <div class="carousel-item active">
              <img src="~assets/destination-1.jpg" class="d-block vw-100 img-fluid rounded mx-auto" alt="..." />
            </div>
            <div class="carousel-item">
              <img src="~assets/destination-2.jpg" class="d-block vw-100 img-fluid rounded mx-auto" alt="..." />
            </div>
            <div class="carousel-item">
              <img src="~assets/destination-3.jpg" class="d-block vw-100 img-fluid rounded mx-auto" alt="..." />
            </div>
            <div class="carousel-item">
              <img src="~assets/destination-4.jpg" class="d-block vw-100 img-fluid rounded mx-auto" alt="..." />
            </div>
            <div class="carousel-item">
              <img src="~assets/destination-5.jpg" class="d-block vw-100 img-fluid rounded mx-auto" alt="..." />
            </div>
            <div class="carousel-item">
              <img src="~assets/destination-6.jpg" class="d-block vw-100 img-fluid rounded mx-auto" alt="..." />
            </div>
          </div>
          <button
            class="carousel-control-prev"
            type="button"
            data-bs-target="#carouselItems"
            data-bs-slide="prev"
          >
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
          </button>
          <button
            class="carousel-control-next"
            type="button"
            data-bs-target="#carouselItems"
            data-bs-slide="next"
          >
            <span class="carousel-control-next-icon " aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
          </button>
        </div>
        
      </div>
    </div>
  </template>
  