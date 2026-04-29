<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>EduSpace · Pinterest Style</title>
  <!-- Font Awesome pour les icônes -->
  <link rel="stylesheet" href="https://cloudflare.com">
  <style>
    :root {
      --pin-red: #e60023;
      --pin-white: #ffffff;
      --pin-gray: #efefef;
      --pin-text: #111111;
      --pin-subtext: #5f5f5f;
      --pin-hover: #e2e2e2;
    }

    * {
      margin: 0; padding: 0; box-sizing: border-box;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
    }

    body {
      background-color: var(--pin-white);
      color: var(--pin-text);
    }

    /* ========== NAVBAR STYLE PINTEREST ========== */
    .navbar {
      display: flex;
      align-items: center;
      padding: 12px 24px;
      background: var(--pin-white);
      position: sticky;
      top: 0;
      z-index: 1000;
      gap: 12px;
    }

    .logo {
      display: flex;
      align-items: center;
      gap: 8px;
      color: var(--pin-red);
      font-weight: 700;
      font-size: 1.2rem;
      padding: 10px;
    }

    .nav-links {
      display: flex;
      list-style: none;
      gap: 4px;
      flex-grow: 1;
    }

    .nav-links a {
      text-decoration: none;
      color: var(--pin-text);
      font-weight: 600;
      padding: 12px 18px;
      border-radius: 24px;
      transition: background 0.3s;
      font-size: 0.95rem;
    }

    .nav-links a:hover { background-color: var(--pin-gray); }
    .nav-links a.active { background-color: var(--pin-text); color: white; }

    .user-badge {
      display: flex;
      align-items: center;
      gap: 12px;
    }

    .btn-logout {
      background: var(--pin-gray);
      border: none;
      padding: 10px 18px;
      border-radius: 24px;
      font-weight: 600;
      cursor: pointer;
      transition: background 0.2s;
    }
    .btn-logout:hover { background:  #e60023;
    color:white;
    }

    /* ========== HERO SECTION PINTEREST ========== */
    .hero {
      padding: 60px 20px;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
    }

    .hero-badge {
      background: var(--pin-gray);
      padding: 8px 16px;
      border-radius: 16px;
      font-size: 0.85rem;
      font-weight: 600;
      margin-bottom: 20px;
    }

    .hero h1 {
      font-size: 3rem;
      font-weight: 700;
      max-width: 700px;
      line-height: 1.1;
      margin-bottom: 20px;
    }

    .highlight { color: var(--pin-red); }

    .hero-desc {
      color: var(--pin-subtext);
      max-width: 550px;
      font-size: 1.1rem;
      margin-bottom: 30px;
    }

    .cta-group {
      display: flex;
      gap: 12px;
      margin-bottom: 40px;
    }

    .btn-primary {
      background: var(--pin-red);
      color: white;
      border: none;
      padding: 14px 24px;
      border-radius: 24px;
      font-weight: 700;
      cursor: pointer;
      font-size: 1rem;
    }

    .btn-outline {
      background: var(--pin-text);
      color: white;
      border: none;
      padding: 14px 24px;
      border-radius: 24px;
      font-weight: 700;
      cursor: pointer;
      font-size: 1rem;
    }

    /* ========== VISUAL CARD (STUDENT CARD) ========== */
    .student-card {
      background: var(--pin-white);
      width: 100%;
      max-width: 400px;
      padding: 30px;
      border-radius: 32px;
      box-shadow: rgba(0, 0, 0, 0.1) 0px 8px 24px;
      text-align: left;
    }

    .student-card-header {
      display: flex;
      gap: 15px;
      margin-bottom: 25px;
    }

    .avatar {
      width: 50px; height: 50px;
      background: var(--pin-gray);
      border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      font-size: 1.5rem;
    }

    .quick-stats {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 10px;
      margin-bottom: 20px;
    }

    .stat {
      background: var(--pin-gray);
      padding: 15px;
      border-radius: 16px;
      text-align: center;
      font-size: 0.8rem;
    }

    .number {
      font-size: 1.2rem;
      font-weight: 700;
      color: var(--pin-red);
    }

    .toast-msg {
      background: var(--pin-gray);
      padding: 12px 20px;
      border-radius: 24px;
      font-size: 0.9rem;
      font-weight: 500;
      margin-top: 20px;
    }
  </style>
</head>
<body>

  <nav class="navbar">
    <div class="logo">
      <i class="fas fa-graduation-cap"></i>
      <span>Campus Connect</span>
    </div>
    <ul class="nav-links">
      <li><a href="#" class="active">Accueil</a></li>
      <li><a href="${pageContext.request.contextPath}/ProgrammeEtudiant" id="navSeance">Séance</a></li>
      <li><a href="${pageContext.request.contextPath}/InscriptionEleve" id="navInscription">Inscription</a></li>
      <li><a href="${pageContext.request.contextPath}/NoteEleve" id="navNotes">Relevé</a></li>
    </ul>
    <div class="user-badge">
      <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
        <button type="submit" class="btn-logout">Déconnexion</button>
      </form>
    </div>
  </nav>

  <main class="hero">
    <div class="hero-badge">
      <i class="fas fa-chalkboard-user"></i> Portail Étudiant Actif
    </div>
    <h1>Gère ta scolarité <span class="highlight">simplement.</span></h1>
    <p class="hero-desc">
      Une plateforme inspirée pour consulter vos notes, gérer vos inscriptions et suivre vos séances en temps réel.
    </p>
    
    <div class="cta-group">
      <a href="${pageContext.request.contextPath}/NoteEleve">
        <button class="btn-primary" id="heroCtaNotes">Voir mes notes</button>
      </a>
      <a href="${pageContext.request.contextPath}/ProgrammeSeance">
        <button class="btn-outline" id="heroCtaSeance">Prochaine séance</button>
      </a>
    </div>

    <!-- Carte Étudiant Pinterest Style -->
    <div class="student-card">
      <div class="student-card-header">
        <div class="avatar"><i class="fas fa-user"></i></div>
        <div class="info">
          <h4 style="font-weight: 700;">Dashboard étudiant</h4>
          <p style="color: var(--pin-subtext); font-size: 0.85rem;">Licence Informatique · L3</p>
        </div>
      </div>
      <div class="quick-stats">
        <div class="stat"><span class="number">12</span><br>Crédits</div>
        <div class="stat"><span class="number">15.8</span><br>Moyenne</div>
        <div class="stat"><span class="number">4</span><br>Matières</div>
      </div>
      <div style="font-size:0.8rem; background: var(--pin-gray); border-radius: 12px; padding: 10px; text-align: center; font-weight: 600;">
        <i class="fas fa-check-circle" style="color: #3fb950;"></i> Session 2025 Validée
      </div>
    </div>

    <div id="actionFeedback" class="toast-msg">
      <i class="fas fa-info-circle"></i> Prêt · Accès rapide aux sections
    </div>
  </main>

  <script>
    // Votre logique JavaScript originale conservée
    function showMessage(text, isError = false) {
      const feedbackDiv = document.getElementById('actionFeedback');
      if (!feedbackDiv) return;
      feedbackDiv.style.backgroundColor = isError ? '#ffe6e5' : '#efefef';
      feedbackDiv.style.color = isError ? '#e60023' : '#111111';
      feedbackDiv.innerHTML = `<i class="fas ${isError ? 'fa-exclamation-triangle' : 'fa-circle-check'}"></i> ${text}`;
      setTimeout(() => {
        feedbackDiv.innerHTML = `<i class="fas fa-info-circle"></i> Prêt · navigation rapide vers les sections`;
        feedbackDiv.style.backgroundColor = '#efefef';
        feedbackDiv.style.color = '#111111';
      }, 2800);
    }

    // Gestionnaires d'événements
    document.getElementById('navSeance')?.addEventListener('click', (e) => { 
      showMessage('📅 Vos séances sont à jour.'); 
    });
    document.getElementById('navNotes')?.addEventListener('click', (e) => { 
      showMessage('📊 Relevé de notes en cours de chargement...'); 
    });
    document.getElementById('navInscription')?.addEventListener('click', (e) => { 
      showMessage('📝 Formulaire d\'inscription ouvert.'); 
    });
  </script>
</body>
</html>
