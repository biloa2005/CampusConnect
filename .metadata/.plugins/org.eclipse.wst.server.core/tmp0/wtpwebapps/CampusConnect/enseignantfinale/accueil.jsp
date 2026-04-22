<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect · Espace Enseignant</title>
    <!-- Font Awesome pour les icônes -->
    <link rel="stylesheet" href="https://cloudflare.com">
    <style>
        :root {
            --primary-violet: #6d28d9; /* Violet Systeag */
            --light-violet: #ede9fe;
            --deep-violet: #4c1d95;
            --bg-white: #ffffff;
            --bg-body: #f8fafc;
            --text-main: #1e293b;
            --text-dim: #64748b;
            --shadow: 0 10px 25px -5px rgba(109, 40, 217, 0.1), 0 8px 10px -6px rgba(109, 40, 217, 0.1);
        }

        * {
            margin: 0; padding: 0; box-sizing: border-box;
            font-family: 'Inter', -apple-system, sans-serif;
        }

        body {
            background-color: var(--bg-body);
            color: var(--text-main);
            overflow-x: hidden;
        }

        /* --- NAVBAR MODERNE --- */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 5%;
            background: var(--bg-white);
            box-shadow: 0 2px 15px rgba(0,0,0,0.05);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar h1 {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--primary-violet);
            letter-spacing: -0.5px;
        }

        .navbar ul {
            display: flex;
            list-style: none;
            gap: 1.5rem;
        }

        .navbar ul a {
            text-decoration: none;
            color: var(--text-dim);
            font-weight: 500;
            font-size: 0.95rem;
            transition: color 0.3s;
        }

        .navbar ul a:hover, .navbar ul li.active {
            color: var(--primary-violet);
        }

        .btn-logout {
            background: var(--light-violet);
            color: var(--primary-violet);
            border: none;
            padding: 0.6rem 1.2rem;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-logout:hover {
            background: var(--primary-violet);
            color: white;
        }

        /* --- HERO SECTION --- */
        .hero {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 5rem 10%;
            min-height: 85vh;
            gap: 4rem;
        }

        .hero-content {
            flex: 1;
            max-width: 600px;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            line-height: 1.1;
            font-weight: 800;
            margin-bottom: 1.5rem;
            color: var(--text-main);
        }

        .hero-content h1 span {
            color: var(--primary-violet);
        }

        .hero-content p {
            font-size: 1.1rem;
            color: var(--text-dim);
            margin-bottom: 2.5rem;
            line-height: 1.6;
        }

        .hero-visual {
            flex: 1;
            position: relative;
        }

        .hero-image {
            width: 100%;
            max-width: 500px;
            border-radius: 30px;
            box-shadow: var(--shadow);
            transform: rotate(-2deg);
            transition: transform 0.5s ease;
        }

        .hero-visual:hover .hero-image {
            transform: rotate(0deg) scale(1.02);
        }

        /* --- BOUTONS --- */
        .cta-group {
            display: flex;
            gap: 1rem;
        }

        .btn-primary {
            background: var(--primary-violet);
            color: white;
            padding: 1rem 2rem;
            border-radius: 14px;
            text-decoration: none;
            font-weight: 700;
            font-size: 1.1rem;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            border: none;
            box-shadow: 0 4px 15px rgba(109, 40, 217, 0.3);
        }

        .btn-primary:hover {
            background: var(--deep-violet);
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: white;
            color: var(--primary-violet);
            padding: 1rem 2rem;
            border-radius: 14px;
            text-decoration: none;
            font-weight: 700;
            font-size: 1.1rem;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            border: 2px solid var(--primary-violet);
        }

        .btn-secondary:hover {
            background: var(--light-violet);
            transform: translateY(-2px);
        }

        /* --- FLOATING DECORATION --- */
        .blob {
            position: absolute;
            width: 300px;
            height: 300px;
            background: var(--light-violet);
            filter: blur(80px);
            border-radius: 50%;
            z-index: -1;
            top: -50px;
            right: -50px;
        }

        @media (max-width: 968px) {
            .hero { flex-direction: column; text-align: center; padding: 3rem 5%; }
            .hero-content h1 { font-size: 2.5rem; }
            .cta-group { justify-content: center; }
            .hero-visual { display: none; }
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <h1>CAMPUS<span>CONNECT</span></h1>
        <ul>
            <li><a href="#" style="color: var(--primary-violet);">Accueil</a></li>
            <li><a href="${pageContext.request.contextPath}/ProgrammeSeance">Séance</a></li>
            <li><a href="${pageContext.request.contextPath}/NoteEns">Note</a></li>
            <li><a href="${pageContext.request.contextPath}/MoyenneEns">Moyenne</a></li>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">
                <i class="fas fa-sign-out-alt"></i> Déconnexion
            </button>
        </form>
    </nav>

    <main class="hero">
        <div class="blob"></div>
        
        <div class="hero-content">
            <h1>Bienvenue dans votre espace <span>Enseignement</span></h1>
            <p>
                Chaque cours est une opportunité d'inspirer et de transmettre. 
                Gérez vos séances, suivez les progrès de vos étudiants et simplifiez votre quotidien académique dès maintenant.
            </p>
            
            <div class="cta-group">
                <a href="${pageContext.request.contextPath}/ProgrammeEtudiant" class="btn-primary">
                    <i class="fas fa-calendar-check"></i> Mes Séances
                </a>   
                <a href="${pageContext.request.contextPath}/NoteEns" class="btn-secondary">
                    <i class="fas fa-pen-to-square"></i> Saisir Notes
                </a>
            </div>
        </div>

        <div class="hero-visual">
            <!-- Utilisation d'une image illustrative style moderne si im1.jpg n'est pas dispo -->
          <!--   <img class="hero-image" src="image/im1.jpg" alt="Enseignement" onerror="this.src='https://unsplash.com'"> -->
        </div>
    </main>

</body>
</html>
