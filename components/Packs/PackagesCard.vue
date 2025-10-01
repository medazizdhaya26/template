<template>
  <div class="container-fluid packages">
    <div class="container py-2">
      <div
        class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-3"
        data-loop="false"
        data-autoplay="false"
      >
        <div class="packages-item my-2 position-relative">
          <div class="packages-img">
            <div class="row justify-content-between">
              <div class="col-12">
                <NuxtLink
                  to="circuits-touristiques-randonnee-event/tour-details"
                >
                  <img
                    src="~assets/packages-4.jpg"
                    class="img-fluid w-100 rounded-top"
                    alt="Image"
                  />
                </NuxtLink>
                <div class="position-absolute top-0 end-0">
                  <div class="packages-fav">
                    <i
                      class="bi bi-heart text-white m-2 d-flex"
                      style="font-size: 1.1rem"
                    ></i>
                  </div>
                </div>
                <div
                  class="d-flex position-absolute bottom-0 start-0"
                  style="margin-bottom: 39px"
                >
                  <div class="packages-type py-2 px-2">{{ packageType }}</div>
                </div>
                <div
                  class="d-flex position-absolute bottom-0 end-0"
                  style="margin-bottom: 39px"
                >
                  <div class="packages-date py-2 px-2">{{ packageDate }}</div>
                </div>
                <div class="position-absolute top-0 start-0">
                  <div class="packages-price py-2 px-3">{{ packagePrice }}</div>
                </div>
              </div>
              <div class="col-12">
                <div
                  class="packages-info d-flex border border-start-0 border-end-0 position-absolute bottom-0 start-0 end-0"
                >
                  <small class="flex-fill text-center border-end py-2"
                    ><i class="fa fa-map-marker-alt me-2"></i
                    >{{ location }}</small
                  >
                  <small class="flex-fill text-center border-end py-2"
                    ><i class="bi bi-clock-history me-2"></i
                    >{{ duration }}</small
                  >
                  <small class="flex-fill text-center py-2"
                    ><i class="fa fa-user me-2"></i
                    >{{ numberOfPersons }} Person</small
                  >
                </div>
              </div>
            </div>
          </div>

          <div class="packages-content bg-light">
            <div class="p-4 pb-0">
              <h5 class="mb-0">Mini-Randonnée à Oudhna</h5>
              <div>
                <small class="flex-fill text-center me-2"
                  ><img src="../assets/icons_circuit/etnafes-tn-like.png"
                /></small>
                <small class="flex-fill text-center"
                  ><img src="../assets/icons_circuit/etnafes-tn-dislike.png"
                /></small>
                <small><i class="bi bi-eye-fill ms-5"></i>187 Views</small>
              </div>
              <div>
                <small class="flex-fill text-center"
                  ><i class="fa fa-calendar-alt me-2"></i>18-05-2024</small
                >
                <small
                  ><img
                    src="../assets/yoga.png"
                    style="width: 25px; margin-left: 55px"
                  />
                  Faible</small
                >
              </div>
              <small class="text-uppercase mb-4 p-6"
                >🏞 Mini-Randonnée à Oudhna
              </small>
            </div>
            <div class="row bg-success rounded-bottom mx-0">
              <div class="col-12 text-center text-end">
                <NuxtLink
                  to="circuits-touristiques-randonnee-event/tour-details"
                  class="btn-hover btn text-white py-2 px-4"
                  >Book Now</NuxtLink
                >
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  props: {
    packageType: {
      type: String,
      required: true,
    },
    packageDate: {
      type: String,
      required: true,
    },
    packagePrice: {
      type: String,
      required: true,
    },
    location: {
      type: String,
      required: true,
    },
    duration: {
      type: String,
      required: true,
    },
    numberOfPersons: {
      type: Number,
      required: true,
    },
  },
};
</script>

<style scoped>
@import "@/assets/css/bootstrap.min.css";
@import "@/public/lib/owlcarousel/assets/owl.carousel.min.css";
@import "@/public/lib/lightbox/css/lightbox.min.css";
</style>
