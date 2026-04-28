<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion | CampusConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --pinterest-red: #e60023;
            --deep-black: #111111;
            --soft-white: #ffffff;
            --off-white: #f0f0f0;
            --gray-text: #5f5f5f;
            --border-light: #efefef;
            --shadow: 0 10px 40px rgba(0,0,0,0.1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        body {
            background-color: var(--soft-white);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-card {
            background: var(--soft-white);
            width: 100%;
            max-width: 440px;
            padding: 40px;
            border-radius: 32px;
            text-align: center;
            /* Pas de bordure pour un look plus moderne, juste une ombre douce */
            box-shadow: var(--shadow);
        }

        .header {
            margin-bottom: 32px;
        }

        .logo-icon {
            font-size: 3rem;
            color: var(--pinterest-red);
            margin-bottom: 15px;
        }

        h1 {
            font-size: 2rem;
            font-weight: 700;
            color: var(--deep-black);
            letter-spacing: -1px;
            margin-bottom: 8px;
        }

        .subtitle {
            font-size: 1rem;
            color: var(--deep-black);
            font-weight: 500;
        }

        .form-group {
            margin-bottom: 12px;
            text-align: left;
        }

        label {
            display: block;
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--deep-black);
            margin-left: 12px;
            margin-bottom: 5px;
        }

        input {
            width: 100%;
            height: 52px;
            border-radius: 16px;
            border: 2px solid var(--border-light);
            padding: 0 16px;
            font-size: 1rem;
            color: var(--deep-black);
            outline: none;
            transition: all 0.2s ease;
            background-color: #ffffff;
        }

        input:focus {
            border-color: var(--pinterest-red);
        }

        input::placeholder {
            color: #a5a5a5;
        }

        .btn-submit {
            width: 100%;
            height: 48px;
            background-color: var(--pinterest-red);
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            margin-top: 20px;
            transition: transform 0.2s, background-color 0.2s;
        }

        .btn-submit:hover {
            background-color: #ad001a;
            transform: scale(1.02);
        }

        .footer {
            margin-top: 25px;
        }

        .footer p {
            font-size: 0.9rem;
            color: var(--gray-text);
            font-weight: 500;
        }

        .footer a {
            color: var(--deep-black);
            text-decoration: none;
            font-weight: 700;
        }

        .footer a:hover {
            text-decoration: underline;
        }

        /* Animation fluide */
        .login-card {
            animation: fadeIn 0.6s cubic-bezier(0.16, 1, 0.3, 1);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }
    </style>
</head>
<body>

<div class="login-card">
    <div class="header">
        <div class="logo-icon">
            C
        </div>
        <h1>Bienvenue</h1>
        <p class="subtitle">Connectez-vous à CampusConnect</p>
    </div>

    <form method="post" action="ServletLogin" id="loginForm">
        
        <div class="form-group">
            <label for="email">E-mail</label>
            <input type="email" id="email" name="email" placeholder="Email de l'école" required>
        </div>

        <div class="form-group" style="margin-top: 15px;">
            <label for="motpasse">Mot de passe</label>
            <input type="password" id="motpasse" name="motpasse" placeholder="Créer un mot de passe" required>
        </div>

        <button type="submit" class="btn-submit">Se connecter</button>
    </form>

    <div class="footer">
        <p>Pas encore inscrit ? <a href="#">Créer un compte</a></p>
    </div>
</div>

<script>
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        const btn = this.querySelector('.btn-submit');
        btn.innerHTML = '<i class="fas fa-circle-notch fa-spin"></i>';
        btn.style.opacity = "0.7";
        btn.disabled = true;
    });
</script>

</body>
</html>