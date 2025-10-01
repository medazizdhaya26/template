<template>
    <!-- Template pour afficher la carte Google Maps -->
    <div>
      <!-- Div pour afficher la carte -->
      <div ref="googleMap" style="width: 100%; height: 400px;"></div>
    </div>
  </template>
  
  <script>
  // Import de la librairie Google Maps
  import { Loader } from '@googlemaps/js-api-loader'
  
  export default {
    // Nom du composant
    name: 'GoogleMap',
    // Propriétés du composant
    props: {
      apiKey: { // Clé API Google Maps
        type: String,
        required: true
      },
      latitude: { // Latitude pour centrer la carte
        type: Number,
        required: true
      },
      longitude: { // Longitude pour centrer la carte
        type: Number,
        required: true
      }
    },
    // Méthodes du composant
    methods: {
      // Méthode pour initialiser la carte Google Maps
      async initMap() {
        const loader = new Loader({
          apiKey: 'AIzaSyCidD4GBkYXMcyDIRWWUhfkZHT9noeXXzE', // Utilisation de la clé API
          version: 'weekly'
        });
  
        // Charger la carte Google Maps
        loader.load().then(() => {
          const map = new google.maps.Map(this.$refs.googleMap, {
            center: { lat:35.67954426228492, lng: 10.102287409296864 }, // Coordonnées pour centrer la carte
            zoom: 12 // Niveau de zoom
          });
  
          // Marqueur pour indiquer l'emplacement
          new google.maps.Marker({
            position: { lat:35.67954426228492, lng: 10.102287409296864  }, 
            map: map,
            title: 'Emplacement'
          });
        });
      }
    },
    
    mounted() {
      this.initMap();
    }
  };
  </script>
  

  