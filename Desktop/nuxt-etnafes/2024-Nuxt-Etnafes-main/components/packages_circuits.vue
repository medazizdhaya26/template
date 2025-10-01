<template>
    <div class="container-fluid packages">
    <div class="container py-2">
        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-3" data-loop="false" data-autoplay="false">           
            <div class="packages-item my-2 position-relative">
                
                    <div class="packages-img">
                        
                        <div class="row justify-content-between">
                            <div class="col-12">
                                <img src="~assets/packages-4.jpg" class="img-fluid w-100 rounded-top" alt="Image">
                                <div class="position-absolute top-0 end-0">
                                    <div class="packages-fav">
                                        <i class="bi bi-heart text-white m-2 d-flex" style="font-size: 1.1rem;"></i>
                                    </div>
                                </div>
                                <div class="d-flex position-absolute bottom-0 start-0">
                                    <div class="packages-type py-2 px-2">Sites archeologique</div>
                                </div>
                                <div class="d-flex position-absolute bottom-0 end-0">
                                    <div class="packages-date py-2 px-2">Nouveau</div>
                                </div>
                                <div class="position-absolute top-0 start-0">
                                    <div class="packages-price py-2 px-4">$349.00</div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="packages-info d-flex border border-start-0 border-end-0 bottom-0 start-0 end-0 bg-gray ">
                        <small class="flex-fill text-center border-end py-2"><i class="fa fa-map-marker-alt me-2"></i>Kairouan</small>
                        <small class="flex-fill text-center border-end py-2"><i class="bi bi-clock-history me-2"></i>12 hours</small>
                        <small class="flex-fill text-center py-2"><i class="fa fa-user me-2"></i>25 Person</small>
                    </div>
                <div class="packages-content bg-light">
                    <div class="p-4 pb-0">
                        <h5 class="mb-0"> Mini-Randonnée à Oudhna </h5>
                        <div>
                            <a class="btn btn-sm   rounded-circle  border border-dark px-0 py-0 me-2"><img src="../assets/icons_circuit/like.png" style="width:25px"></a>
                            <a class="btn btn-sm  me-2 rounded-circle  border border-dark px-0 py-0"><img src="../assets/icons_circuit/dislike.png" style="width:25px"></a>
                            <small><i class="bi bi-eye-fill ms-5"></i>187 Views</small>
                        </div>
                        <div>
                            <small class="flex-fill text-center "><i class="fa fa-calendar-alt me-2"></i>18-05-2024</small>
                            <small><img src="../assets/yoga.png" style="width:25px;margin-left: 55px;"> Faible</small>
                        </div>
                        <small class="text-uppercase mb-4 p-6">🏞 Mini-Randonnée à Oudhna </small>
                    </div>
                    <div class="row bg-success rounded-bottom mx-0">
                        <div class="col-12 text-center text-end ">
                            <a href="#" class="btn-hover btn text-white  py-2 px-4 ">Book Now</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
    </div>
</div>


<!-- Packages End -->
</template>
<style >
   .bg-orange {
      background-color: rgb(255, 136, 0);
    };
    .bg-whitee{
         background-color:rgba(16, 88, 16, 0.863)
    }
    .bg-success{
    background-color:rgba(20,69,47);
    }
 
</style>
