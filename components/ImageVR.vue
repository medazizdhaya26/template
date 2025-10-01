<template>
    <button @click="VR1" class="btn btn-primary">
        Plein écran
    </button>
    <div v-if="selectedTab === 'VR1' " ref="container" style="width: 100%; height: 50vh;"></div>
</template>
  
<script>
// Importez cette méthode en haut de votre <script> section
function launchIntoFullscreen(element) {
  if (element.requestFullscreen) {
    element.requestFullscreen();
  } else if (element.mozRequestFullScreen) {
    element.mozRequestFullScreen();
  } else if (element.webkitRequestFullscreen) {
    element.webkitRequestFullscreen();
  } else if (element.msRequestFullscreen) {
    element.msRequestFullscreen();
  }
}

function exitFullscreen() {
  if (document.exitFullscreen) {
    document.exitFullscreen();
  } else if (document.mozCancelFullScreen) {
    document.mozCancelFullScreen();
  } else if (document.webkitExitFullscreen) {
    document.webkitExitFullscreen();
  } else if (document.msExitFullscreen) {
    document.msExitFullscreen();
  }
}

export default {
    data() {
    return {
      selectedTab: 'VR1',
    };
  },
  methods: {
    toggleFullscreen() {
      const elem = document.documentElement;
      if (!document.fullscreenElement) {
        launchIntoFullscreen(elem);
      } else {
        exitFullscreen();
      }
    },
    exitFullscreen() {
      exitFullscreen();
    },
    initThree() {
      const container = this.$refs.container

      // Créer une scène Three.js
      const scene = new THREE.Scene()

      // Créer une caméra perspective
      const camera = new THREE.PerspectiveCamera(
        75,
        container.clientWidth / container.clientHeight,
        0.1,
        1000
      )
      camera.position.set(0, 0, 0)

      // Créer une sphère pour afficher l'image à 360 degrés
      const geometry = new THREE.SphereGeometry(500, 60, 40)
      geometry.scale(-1, 1, 1) // Inverser la sphère pour que l'image soit à l'intérieur
      const texture = new THREE.TextureLoader().load(textureUrl)
      texture.anisotropy = 16; // Ajoutez cette ligne pour le filtre anisotropic filtering
      const material = new THREE.MeshBasicMaterial({ map: texture })
      const sphere = new THREE.Mesh(geometry, material)
      scene.add(sphere)


      // Créer une lumière ambiante pour la scène
      const ambientLight = new THREE.AmbientLight(0xffffff, 0.5)
      scene.add(ambientLight)

      // Créer une lumière directionnelle pour simuler la lumière du soleil
      const directionalLight = new THREE.DirectionalLight(0xffffff, 0.5)
      directionalLight.position.set(1, 1, 1).normalize()
      scene.add(directionalLight)

      // Créer le renderer WebGL avec anisotropic filtering
      const renderer = new THREE.WebGLRenderer()
      renderer.setSize(container.clientWidth, container.clientHeight)
      renderer.setPixelRatio(window.devicePixelRatio) // Ajoutez cette ligne pour le rendu haute résolution
      renderer.physicallyCorrectLights = true // Ajoutez cette ligne pour des lumières physiquement correctes
      renderer.gammaFactor = 2.2 // Ajoutez cette ligne pour un rendu gamma correct
      renderer.outputEncoding = THREE.sRGBEncoding // Ajoutez cette ligne pour un rendu sRGB
      renderer.toneMapping = THREE.ACESFilmicToneMapping // Ajoutez cette ligne pour un mapping tonal avancé
      renderer.toneMappingExposure = 1 // Ajoutez cette ligne pour ajuster l'exposition
      renderer.shadowMap.enabled = true // Ajoutez cette ligne pour activer les ombres
      renderer.shadowMap.type = THREE.PCFSoftShadowMap // Ajoutez cette ligne pour des ombres douces
      renderer.setClearColor(0xffffff, 0.5) // Couleur de fond du renderer
      if (window.innerWidth <= 768) {
        renderer.setSize(280, 180)
      } else if(window.innerWidth <= 1080) {
        renderer.setSize(810, 500)
      }else if(window.innerWidth <= 576){
        renderer.setSize(810, 400)
      }
      container.appendChild(renderer.domElement)


      // Gestion de la rotation de la sphère avec la souris ou le toucher
      let isDragging = false
      let startX, startY
      let currentX = 0, currentY = 0

      function onMouseDown(event) {
        event.preventDefault()
        isDragging = true
        startX = event.clientX
        startY = event.clientY
      }

      function onMouseMove(event) {
        event.preventDefault()
        if (isDragging) {
          const deltaX = event.clientX - startX
          const deltaY = event.clientY - startY
          currentX += deltaX * 0.01
          currentY += deltaY * 0.01
          currentY = Math.max(Math.min(currentY, 90), -90) // Limiter la rotation verticale
          sphere.rotation.y = THREE.MathUtils.degToRad(currentX)
          sphere.rotation.x = THREE.MathUtils.degToRad(currentY)
        }
      }

      function onMouseUp(event) {
        event.preventDefault()
        isDragging = false
      }

      function onTouchStart(event) {
        event.preventDefault()
        const touch = event.touches[0]
        if (isDragging && touch) {
          startX = touch.clientX
          startY = touch.clientY
        }
      }

      function onTouchMove(event) {
        event.preventDefault()
        const touch = event.touches[0]
        if (isDragging && touch) {
          const deltaX = touch.clientX - startX
          const deltaY = touch.clientY - startY
          currentX += deltaX * 0.01
          currentY += deltaY * 0.01
          currentY = Math.max(Math.min(currentY, 90), -90) // Limiter la rotation verticale
          sphere.rotation.y = THREE.MathUtils.degToRad(currentX)
          sphere.rotation.x = THREE.MathUtils.degToRad(currentY)
        }
      }

      function onTouchEnd(event) {
        event.preventDefault()
        isDragging = true;
      }

      // Ajouter les écouteurs d'événements pour la souris et le toucher
      container.addEventListener('mousedown', onMouseDown)
      container.addEventListener('mousemove', onMouseMove)
      container.addEventListener('mouseup', onMouseUp)
      container.addEventListener('touchstart', onTouchStart)
      container.addEventListener('touchmove', onTouchMove)
      container.addEventListener('touchend', onTouchEnd)

      // Fonction d'animation
      function animate() {
        requestAnimationFrame(animate)
        renderer.render(scene, camera)
      }

      animate()
    }
  
  },
};
</script>

  