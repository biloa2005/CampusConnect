<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion | CampusConnect</title>
    <style>
        :root {
            --primary-green: #228B22;
            --light-green: #80FF00;
            --text-dark: #1F2937;
            --text-muted: #6B7280;
            --white: #ffffff;
            --shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background: linear-gradient(180deg, green, rgb(128, 255, 0));
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-card {
            background: var(--white);
            padding: 2.5rem;
            border-radius: 16px;
            box-shadow: var(--shadow);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }

        .brand-logo {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--primary-green);
            margin-bottom: 0.5rem;
            letter-spacing: -0.5px;
        }

        h1 {
            font-size: 1.25rem;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }

        p.subtitle {
            color: var(--text-muted);
            font-size: 0.9rem;
            margin-bottom: 2rem;
        }

        .form-group {
            text-align: left;
            margin-bottom: 1.25rem;
        }

        label {
            display: block;
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }

        input, select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            font-size: 0.95rem;
            box-sizing: border-box;
            transition: all 0.2s ease;
        }

        input:focus, select:focus {
            outline: none;
            border-color: var(--primary-green);
            box-shadow: 0 0 0 3px rgba(34, 139, 34, 0.1);
        }

        .btn-submit {
            width: 100%;
            padding: 0.8rem;
            background-color: var(--text-dark);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s ease;
            margin-top: 1rem;
        }

        .btn-submit:hover {
            background-color: #000000;
        }

        .footer-links {
            margin-top: 1.5rem;
            font-size: 0.85rem;
            color: var(--text-muted);
        }

        .footer-links a {
            color: var(--primary-green);
            text-decoration: none;
            font-weight: 600;
        }

        /* Animation d'entrée */
        .login-card {
            animation: slideUp 0.5s ease-out;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="login-card">
    <div class="brand-logo">CampusConnect</div>
    <h1>Bienvenue</h1>
    <p class="subtitle">Connectez-vous à votre espace de gestion</p>

    <form method="post" action="ServletLogin" id="loginForm">
        
       

        <div class="form-group">
            <label for="text">Adresse Email</label>
            <input type="email" id="email" name="email" placeholder="nom@etablissement.com" required>
        </div>

        <div class="form-group">
            <label for="motpasse">Mot de passe</label>
            <input type="text" id="motpasse" name="motpasse" placeholder="•••••" required>
        </div>

        <button type="submit" class="btn-submit">Se connecter</button>
    </form>

    <div class="footer-links">
        <p>Mot de passe oublié ? <a href="#">Contacter le support</a></p>
    </div>
</div>

<script>
    // Animation simple au clic sur le bouton
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        const btn = this.querySelector('.btn-submit');
        btn.innerText = 'Connexion en cours...';
        btn.style.opacity = '0.7';
    });
</script>

</body>
</html>
