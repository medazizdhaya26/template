<template>
  <div>
    <div class="p-2 ps-5 pe-5 border-bottom text-center mt-5">
      <a href="#" class="float-start mt-2 text-dark">Retour</a>
    </div>
    <div class="p-0 ps-5 pe-5 pb-5">
      <div class="row m-0 py-4 d-flex justify-content-evenly">
        <span><i class="fa fa-check-circle-o"></i> Order details</span>
      </div>
      <div class="row m-0">
        <div class="col-md-7">
          <div class="p-4 border">
            <div class="row m-0">
              <h3 class="header">Payment</h3>
            </div>
            <form class="py-2">
              <div class="form-check my-3">
                <input
                  class="form-check-input border px-2 mb-4"
                  type="radio"
                  id="cardPayment"
                  value="card"
                  v-model="paymentMethod"
                  style="width: 0"
                />
                <label class="form-label" for="cardPayment">
                  Card Payment
                </label>
              </div>
              <div class="form-check">
                <input
                  class="form-check-input border px-2 mb-4"
                  type="radio"
                  id="cashPayment"
                  value="cash"
                  v-model="paymentMethod"
                  style="width: 0"
                />
                <label class="form-check-label" for="cashPayment">
                  Cash Payment
                </label>
              </div>

              <div v-if="paymentMethod == 'card'">
                <h3>Paiement par carte</h3>
                <div class="ms-auto">
                  <img src="https://img.icons8.com/color/48/000000/visa.png" />
                  <img
                    src="https://img.icons8.com/color/48/000000/mastercard-logo.png"
                  />
                  <img
                    src="https://img.icons8.com/color/48/000000/maestro.png"
                  />
                </div>
                <div class="my-3">
                  <label for="cardholder" class="form-label"
                    >Cardholder's name:</label
                  >
                  <input
                    type="text"
                    class="form-control border py-1 mb-4"
                    id="cardholder"
                    placeholder="Linda Williams"
                  />
                </div>
                <div class="mb-3">
                  <label for="cardNumber" class="form-label"
                    >Card Number:</label
                  >
                  <input
                    type="text"
                    class="form-control border py-1 mb-4"
                    id="cardNumber"
                    placeholder="0125 6780 4567 9909"
                  />
                </div>
                <div class="row m-0">
                  <div class="col-md-6 mb-3">
                    <label for="expiryDate" class="form-label"
                      >Expiry date:</label
                    >
                    <input
                      type="text"
                      class="form-control border py-1 mb-4"
                      id="expiryDate"
                      placeholder="YY/MM"
                    />
                  </div>
                  <div class="col-md-6 mb-3">
                    <label for="cvv" class="form-label">CVV:</label>
                    <input
                      type="text"
                      class="form-control border py-1 mb-4"
                      id="cvv"
                    />
                  </div>
                </div>
                <div class="mb-3 form-check">
                  <input
                    type="checkbox"
                    class="form-check-input border p-2 mb-4"
                    id="save_card"
                  />
                  <label class="form-check-label" for="save_card"
                    >Save card details to wallet</label
                  >
                </div>
              </div>
              <!-- Cash Payment Instructions -->
              <div v-else-if="paymentMethod === 'cash'" class="mt-4">
                <h3>Le paiement en espèces</h3>
                <p>
                  Pour confirmer votre réservation, veuillez effectuer votre
                  paiement dans un délai de 48 heures.
                  <br />
                  Auprès de notre bureau : 20, rue al Azhar Ben Nounafedh,
                  Mansoura Kairouan.
                  <br />
                  Pour plus d'information contacter :
                  <a class="text-dark" href="tel :+21698900012">
                    (+216) 98 900 012
                  </a>
                </p>
              </div>
            </form>
          </div>
        </div>
        <div class="col-md-5">
          <div class="p-3 border">
            <div class="header">Order Summary</div>
            <p>2 items</p>
            <div class="row m-0 py-2">
              <div class="col-4 align-self-center">
                <img
                  class="img-fluid"
                  src="~assets/carousel-1.jpg"
                  alt="Item 1"
                />
              </div>
              <div class="col-8">
                <div class="row m-0"><b> 26.99 TND</b></div>
                <div class="row m-0 text-muted">
                  Be Legendary Lipstick-Nude rose
                </div>
                <div class="row m-0">Qty: 1</div>
              </div>
            </div>
            <div class="row m-0 py-2">
              <div class="col-4 align-self-center">
                <img
                  class="img-fluid"
                  src="~assets/carousel-1.jpg"
                  alt="Item 2"
                />
              </div>
              <div class="col-8">
                <div class="row m-0"><b> 19.99 TND</b></div>
                <div class="row m-0 text-muted">
                  Be Legendary Lipstick-Sheer Navy Cream
                </div>
                <div class="row m-0">Qty: 1</div>
              </div>
            </div>
            <hr />
            <div class="row m-0">
              <div class="col text-left">Subtotal</div>
              <div class="col text-right">46.98 TND</div>
            </div>
            <div class="row m-0">
              <div class="col text-left">Delivery</div>
              <div class="col text-right">Free</div>
            </div>
            <div class="row m-0">
              <div class="col text-left"><b>Total to pay</b></div>
              <div class="col text-right"><b> 46.98 TND</b></div>
            </div>

            <button
              v-if="paymentMethod == 'card'"
              class="btn w-100 fs-7 my-4 mb-1.5 py-1.5 rounded-0 btn-primary"
            >
              Réserver (En ligne)
            </button>
            <button
              v-else-if="paymentMethod === 'cash'"
              class="btn w-100 fs-7 my-4 mb-1.5 py-1.5 rounded-0 btn-primary"
            >
              Confirmer (Hors-ligne)
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: "PaymentForm",
  data() {
    return {
      selectedItems: [
        { name: "Item 1", price: 10, quantity: 2 },
        { name: "Item 2", price: 15, quantity: 1 },
        // Add more items as needed
      ],
      paymentMethod: "card",
      cardholderName: "",
      cardNumber: "",
      expiryDate: "",
      cvv: "",
    };
  },
  methods: {
    processPayment() {
      // You can implement the logic to process the card payment here
      console.log("Processing Card Payment...");
    },
    getTotalAmount() {
      return this.selectedItems.reduce((total, item) => {
        return total + item.price * item.quantity;
      }, 0);
    },
  },
};
</script>

<style scoped>
@media (max-width: 768px) {
  .card-body {
    padding: 0 1rem 1rem 1rem;

    background-size: cover;
    background-repeat: no-repeat;
  }
  .card-top {
    padding: 0.7rem 1rem;
  }
}
</style>
