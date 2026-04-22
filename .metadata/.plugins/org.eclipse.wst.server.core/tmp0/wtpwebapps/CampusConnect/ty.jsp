<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion | CampusConnect</title>
    <style>
        :root {
            /* Palette Pinterest-style (Adaptée avec ton Violet/Blanc) */
            --primary-color: #6a11cb; 
            --hover-color: #5a0eb3;
            --bg-soft: #ffffff;
            --text-dark: #211922;
            --text-light: #767676;
            --input-bg: #efefef;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "-apple-system", BlinkMacSystemFont, "Segoe UI", Roboto, Oxygen-Sans, Ubuntu, Cantarell, "Fira Sans", "Droid Sans", "Helvetica Neue", Helvetica, "AnjaliOldLipi", sans-serif;
        }

        body {
            background-color: white;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            /* Texture de fond discrète rappelant une grille */
            background-image: radial-gradient(#dbdbdb 1px, transparent 1px);
            background-size: 32px 32px;
        }

        .login-container {
            background: var(--bg-soft);
            width: 100%;
            max-width: 484px;
            padding: 20px 10px 24px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 11 11 20px rgb(0, 0, 0);
            border: 1px solid #f0f0f0;
        }

        .logo-box {
            width: 45px;
            height: 45px;
            background: var(--primary-color);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            color: white;
            font-weight: 900;
            font-size: 1.5rem;
        }

        h1 {
            font-size: 32px;
            font-weight: 600;
            color: var(--text-dark);
            letter-spacing: -1.2px;
            margin-bottom: 8px;
        }

        p.subtitle {
            font-size: 16px;
            color: var(--text-dark);
            margin-bottom: 32px;
        }

        form {
            width: 268px;
            margin: 0 auto;
        }

        .field-wrapper {
            margin-bottom: 8px;
            text-align: left;
        }

        label {
            margin-left: 8px;
            font-size: 12px;
            color: var(--text-dark);
        }

        input {
            width: 100%;
            height: 48px;
            border-radius: 16px;
            border: 2px solid #cdcdcd;
            padding: 0 16px;
            font-size: 16px;
            margin-top: 4px;
            outline: none;
            transition: border-color 0.2s;
        }

        input:focus {
            border-color: #0076d3; /* Focus bleu style Pinterest */
        }

        input::placeholder {
            color: var(--text-light);
        }

        .btn-submit {
            width: 100%;
            height: 40px;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: 20px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 12px;
            transition: transform 0.1s;
        }

        .btn-submit:active {
            transform: scale(0.95);
        }

        .btn-submit:hover {
            background-color: var(--hover-color);
        }

        .divider {
            font-size: 12px;
            font-weight: 700;
            color: var(--text-dark);
            margin: 18px 0;
        }

        .footer-links {
            margin-top: 20px;
            font-size: 12px;
            font-weight: 700;
            padding: 0 40px;
            line-height: 1.5;
        }

        .footer-links a {
            color: var(--text-dark);
            text-decoration: none;
        }

        .footer-links a:hover {
            text-decoration: underline;
        }

        /* Animation d'apparition */
        .login-container {
            animation: fadeIn 0.4s cubic-bezier(0.17, 0.67, 0.83, 0.67);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.9); }
            to { opacity: 1; transform: scale(1); }
        }
    </style>
</head>
<body>

<div class="login-container">
    <!-- Icône Logo -->
    <div class="logo-box">C</div>
    
    <h1>Bienvenue sur Campus</h1>
    <p class="subtitle">Le savoir à portée de clic</p>

    <form method="post" action="ServletLogin" id="loginForm">
        
        <div class="field-wrapper">
            <label for="email">E-mail</label>
            <input type="text" id="email" name="email" placeholder="E-mail" required>
        </div>

        <div class="field-wrapper">
            <label for="motpasse">Mot de passe</label>
            <input type="text" id="motpasse" name="motpasse" placeholder="Créer un mot de passe" required>
        </div>

        <button type="submit" class="btn-submit">Se connecter</button>
    </form>

    <div class="divider">OU</div>

    <div class="footer-links">
        <p>En continuant, vous acceptez les <b>Conditions d'utilisation</b> de CampusConnect.</p>
        <br>
        <p><a href="#">Mot de passe oublié ?</a></p>
        <p>Vous ne faites pas encore partie de l'école ? <a href="#">S'inscrire</a></p>
    </div>
</div>

<script>
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        const btn = this.querySelector('.btn-submit');
        btn.innerText = 'Chargement...';
        btn.style.opacity = '0.7';
    });
</script>

</body>
</html>
