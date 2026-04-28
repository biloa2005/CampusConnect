<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil | CampusConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --pinterest-red: #e60023;
            --deep-black: #111111;
            --soft-white: #ffffff;
            --off-white: #f0f0f0;
            --gray-text: #5f5f5f;
            --overlay: rgba(0, 0, 0, 0.4);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        body, html {
            height: 100%;
            background-color: var(--soft-white);
        }

        /* --- NAVBAR --- */
        .navbar {
            position: absolute;
            top: 0;
            width: 100%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 25px 50px;
            z-index: 10;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--soft-white);
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .nav-links {
            list-style: none;
            display: flex;
            gap: 30px;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: var(--soft-white);
            font-weight: 600;
            font-size: 0.95rem;
            transition: opacity 0.3s;
        }

        .nav-links a:hover {
            opacity: 0.7;
        }

        .btn-logout {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-logout:hover {
            background: white;
            color: var(--deep-black);
        }

        /* --- HERO SECTION --- */
        .hero {
            position: relative;
            height: 100vh;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .hero-img {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: 1;
        }

        .hero-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to bottom, rgba(0,0,0,0.3), rgba(0,0,0,0.6));
            z-index: 2;
        }

        .hero-content {
            position: relative;
            z-index: 3;
            text-align: center;
            color: white;
            max-width: 800px;
            padding: 0 20px;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            font-weight: 800;
            letter-spacing: -2px;
            line-height: 1.1;
            margin-bottom: 20px;
            animation: slideUp 0.8s ease-out;
        }

        .hero-content p {
            font-size: 1.25rem;
            font-weight: 500;
            opacity: 0.9;
            margin-bottom: 35px;
            animation: slideUp 1s ease-out;
        }

        .cta-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            animation: slideUp 1.2s ease-out;
        }

        .btn-primary {
            background-color: var(--pinterest-red);
            color: white;
            text-decoration: none;
            padding: 16px 35px;
            border-radius: 30px;
            font-weight: 700;
            font-size: 1.1rem;
            transition: transform 0.2s, background-color 0.2s;
        }

        .btn-secondary {
            background-color: white;
            color: var(--deep-black);
            text-decoration: none;
            padding: 16px 35px;
            border-radius: 30px;
            font-weight: 700;
            font-size: 1.1rem;
            transition: transform 0.2s;
        }

        .btn-primary:hover, .btn-secondary:hover {
            transform: scale(1.05);
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 768px) {
            .navbar { padding: 20px; }
            .nav-links { display: none; }
            .hero-content h1 { font-size: 2.5rem; }
            .cta-group { flex-direction: column; }
        }
    </style>
</head>
<body>

    <header class="navbar">
        <a href="#" class="logo">
            <i class="fab fa-pinterest"></i> CampusConnect
        </a>
        <ul class="nav-links">
            <li><a href="#">Accueil</a></li>
            <li><a href="${pageContext.request.contextPath}/ProgrammeEtudiant">Séances</a></li>
            <li><a href="${pageContext.request.contextPath}/NoteEns">Notes</a></li>
            <li><a href="${pageContext.request.contextPath}/MoyenneEns">Moyennes</a></li>
            <li>
                <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
                    <button type="submit" class="btn-logout">Déconnexion</button>
                </form>
            </li>
        </ul>
    </header>

    <section class="hero">
        <img src="image/im1.jpg" alt="Enseignement" class="hero-img">
        <div class="hero-overlay"></div>

        <div class="hero-content">
            <h1>Bienvenue dans votre espace d'enseignement</h1>
            <p>Chaque cours est une opportunité d'inspirer. Commençons dès maintenant.</p>
            
            <div class="cta-group">
                <a href="${pageContext.request.contextPath}/ProgrammeEtudiant" class="btn-primary">
                    <i class="fas fa-calendar-alt"></i> Voir mes séances
                </a>
                <a href="${pageContext.request.contextPath}/NoteEns" class="btn-secondary">
                    <i class="fas fa-pen-nib"></i> Saisir les notes
                </a>
            </div>
        </div>
    </section>

</body>
</html>