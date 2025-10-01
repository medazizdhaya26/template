<template>
    <div>
      <p>{{ texteLimite }}</p>
    </div>
  </template>
  
  <script>
  export default {
    data() {
      return {
        texteComplet: ' Dar Hassine Allani est une magnifique demeure en Tunisie, représentant un bel exemple de l architecture arabo musulmane du XVIIIe siècle. Transformée en musée elle offre aux visiteurs une expérience unique au cœur du circuit touristique de la Médina de Kairouan. Avec son histoire riche et ses détails architecturaux impressionnants, le Musée Dar Hassine Allani transporte les visiteurs dans le passé glorieux de la région, offrant ainsi une expérience culturelle inoubliable.',
        texteLimite: ''
      };
    },
    mounted() {
      this.texteLimite = this.texteComplet.substring(0, 374);
    }
  };
  </script>
  