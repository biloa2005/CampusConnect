<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
  <title>EduSpace · Espace Étudiant</title>
  
    <link rel="stylesheet" href="css/accueil.css">
</head>
<body>

  <!-- ========== NAVBAR (Seance, Relever note, Inscription) ========== -->
  <nav class="navbar">
    <div class="container nav-container">
      <div class="logo">
        <i class="fas fa-graduation-cap"></i>
        <span>campus Connect</span>
      </div>
      <ul class="nav-links">
      <li><a>Accueil</a></li>
        <li><a href="${pageContext.request.contextPath}/ProgrammeEtudiant"><i class="fas fa-calendar-alt"></i> Séance</a></li>
        <li><a href="${pageContext.request.contextPath}/InscriptionEleve"><i class="fas fa-edit"></i> Inscription</a></li>
        <li><a href="${pageContext.request.contextPath}/NoteEleve"><i class="fas fa-chart-line"></i> Relever note</a></li>
        
      </ul>
      <div class="user-badge">
        <i class="fas fa-user-check"></i> <span><form action="${pageContext.request.contextPath}/Deconnexion" method="get">
    <button type="submit" style="background:transparent;border:none; color:rgb(0, 128, 255)">Déconnexion</button>
</form></span>
      </div>
    </div>
  </nav>

  <!-- ========== HERO SECTION (inspiration DeepSeek + bleu/blanc) ========== -->
  <main>
    <div class="hero">
      <div class="container hero-grid">
        <!-- gauche : texte principal -->
        <div class="hero-content">
          <div class="hero-badge">
            <i class="fas fa-chalkboard-user"></i> Portail étudiant
          </div>
          <h1>Gère ta scolarité <span class="highlight">en un clic</span></h1>
          <p class="hero-desc">
            Assistez aux séances, consultez vos relevés de notes et gérez vos inscriptions.
            Une plateforme moderne, rapide et intuitive.
          </p>
          <div class="cta-group">
           <a href="${pageContext.request.contextPath}/NoteEleve"> <button class="btn-primary" id="heroCtaNotes"><i class="fas fa-chart-simple"></i> Voir mes notes</button></a>
            <a href="${pageContext.request.contextPath}/ProgrammeSeance"><button class="btn-outline" id="heroCtaSeance"><i class="fas fa-clock"></i> Prochaine séance</button></a>
          </div>
          <!-- petite indication interactive (JS feedback) -->
          <div id="actionFeedback" class="toast-msg" style="margin-top: 1.5rem;">
            <i class="fas fa-info-circle"></i> Clique sur les boutons ou la navbar
          </div>
        </div>

        <!-- droite : carte étudiant / visuel dynamique -->
        <div class="hero-visual">
          <div class="student-card">
            <div class="student-card-header">
              <div class="avatar"><i class="fas fa-user-astronaut"></i></div>
              <div class="info">
                <h4>Dashboard étudiant</h4>
                <p><i class="fas fa-map-marker-alt"></i> Licence Informatique · 3ème année</p>
              </div>
            </div>
            <div class="quick-stats">
              <div class="stat"><span class="number">12</span><br>Crédits</div>
              <div class="stat"><span class="number">15.8</span><br>Moyenne</div>
              <div class="stat"><span class="number">4</span><br>Matières</div>
            </div>
            <div style="font-size:0.75rem; background:#f0f7ff; border-radius: 60px; padding: 6px; text-align: center;">
              <i class="fas fa-check-circle" style="color:#0066ff;"></i> Inscription 2025 active
            </div>
          </div>
        </div>
      </div>
    </div>
  </main>

  <footer class="footer">
    
  </footer>

  <!-- ========== JAVASCRIPT (interactions, messages, gestion des clics navbar + hero) ========== -->
  <script>
    // Fonction utilitaire pour afficher un message temporaire (feedback utilisateur)
    function showMessage(text, isError = false) {
      const feedbackDiv = document.getElementById('actionFeedback');
      if (!feedbackDiv) return;
      // style selon le contexte
      feedbackDiv.style.transition = '0.2s';
      feedbackDiv.style.backgroundColor = isError ? '#ffe6e5' : '#e6f4ff';
      feedbackDiv.style.color = isError ? '#b91c1c' : '#0066cc';
      feedbackDiv.style.borderLeft = isError ? '3px solid #e53e3e' : '3px solid #0066ff';
      feedbackDiv.innerHTML = `<i class="fas ${isError ? 'fa-exclamation-triangle' : 'fa-circle-check'}"></i> ${text}`;
      // reset après 3 secondes
      setTimeout(() => {
        if (feedbackDiv) {
          feedbackDiv.style.backgroundColor = '#eef6ff';
          feedbackDiv.style.color = '#0066cc';
          feedbackDiv.style.borderLeft = 'none';
          feedbackDiv.innerHTML = `<i class="fas fa-info-circle"></i> Prêt · navigation rapide vers les sections principales`;
        }
      }, 2800);
    }

    // ----- SIMULATION DES PAGES / ACTIONS (pas de routage réel mais alertes immersives)
    // On simule des redirections ou affichages modaux pour démo (landing page cohérente)
    
    // Gestion du lien "Séance"
    const seanceLink = document.getElementById('navSeance');
    const notesLink = document.getElementById('navNotes');
    const inscriptionLink = document.getElementById('navInscription');
    // hero buttons
    const heroNotesBtn = document.getElementById('heroCtaNotes');
    const heroSeanceBtn = document.getElementById('heroCtaSeance');

    // Fonction générique d'action (comme si on redirigeait vers les vraies sections)
    function handleSeance() {
      showMessage('📅 Séances à venir : Mercredi 10h (Amphi A) - Algorithmique avancée. Replay disponible.', false);
      // Optionnel: scroll léger ou animation
      const heroSection = document.querySelector('.hero');
      if(heroSection) heroSection.style.transition = '0.3s';
    }

    function handleReleverNote() {
      showMessage('📊 Notes du semestre : Math 14/20, Programmation 16/20, BD 12/20, Anglais 15/20. Relevé complet généré.', false);
    }

    function handleInscription() {
      showMessage('📝 Inscription aux cours 2025-2026 ouverte ! Tu peux modifier tes UE jusqu’au 30 juin.', false);
    }

    // Attacher événements navbar
    if (seanceLink) {
      seanceLink.addEventListener('click', (e) => {
        e.preventDefault();
        handleSeance();
      });
    }
    if (notesLink) {
      notesLink.addEventListener('click', (e) => {
        e.preventDefault();
        handleReleverNote();
      });
    }
    if (inscriptionLink) {
      inscriptionLink.addEventListener('click', (e) => {
        e.preventDefault();
        handleInscription();
      });
    }

    // Héros boutons
    if (heroNotesBtn) {
      heroNotesBtn.addEventListener('click', () => {
        handleReleverNote();
      });
    }
    if (heroSeanceBtn) {
      heroSeanceBtn.addEventListener('click', () => {
        handleSeance();
      });
    }

    // Option : simuler une petite animation d'accueil après chargement
    window.addEventListener('DOMContentLoaded', () => {
      console.log('Landing page étudiante prête — design bleu/blanc inspiré deepseek');
      // petite élégance : afficher un message de bienvenue
      const welcomeMsg = document.getElementById('actionFeedback');
      if (welcomeMsg) {
        welcomeMsg.innerHTML = `<i class="fas fa-graduation-cap"></i> Bienvenue sur ton espace · accède à Séance, Notes et Inscription`;
        setTimeout(() => {
          if (welcomeMsg) welcomeMsg.innerHTML = `<i class="fas fa-info-circle"></i> Prêt · navigation rapide vers les sections principales`;
        }, 3500);
      }
    });

    // Ajout d'un effet dynamique pour la carte (hover subtile)
    const visualCard = document.querySelector('.hero-visual');
    if (visualCard) {
      visualCard.addEventListener('mouseenter', () => {
        visualCard.style.transform = 'scale(1.01)';
        visualCard.style.transition = '0.2s ease';
      });
      visualCard.addEventListener('mouseleave', () => {
        visualCard.style.transform = 'scale(1)';
      });
    }

    const activeInscriptionElem = document.querySelector('.quick-stats + div');
    if (activeInscriptionElem) {
      activeInscriptionElem.style.cursor = 'pointer';
      activeInscriptionElem.addEventListener('click', () => {
        handleInscription();
      });
    }
    // amélioration de l'accessibilité : les boutons sont bien commentés
  </script>
 
</body>
</html>