<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion | CampusConnect</title>
    <style>
        :root {
            /* Palette Clerk-inspired */
            --clerk-primary: #2f81f7;
            --clerk-hover: #1a6edb;
            --clerk-border: #e1e4e8;
            --clerk-bg: #ffffff;
            --clerk-text: #111827;
            --clerk-text-muted: #6b7280;
            --clerk-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', -apple-system, system-ui, sans-serif;
        }

        body {
            background-color: #fafafa;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            /* Fond avec un léger dégradé comme Clerk */
            background-image: radial-gradient(at 0% 0%, rgba(47, 129, 247, 0.05) 0px, transparent 50%), 
                              radial-gradient(at 100% 100%, rgba(47, 129, 247, 0.05) 0px, transparent 50%);
        }

        .login-card {
            background: var(--clerk-bg);
            width: 100%;
            max-width: 400px;
            padding: 40px 32px;
            border-radius: 12px;
            box-shadow: var(--clerk-shadow);
            border: 1px solid var(--clerk-border);
            text-align: left;
        }

        .header {
            margin-bottom: 32px;
        }

        .logo-box {
            width: 40px;
            height: 40px;
            background: var(--clerk-primary);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 24px;
            color: white;
            font-weight: 800;
            font-size: 1.2rem;
            box-shadow: 0 4px 10px rgba(47, 129, 247, 0.2);
        }

        h1 {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--clerk-text);
            letter-spacing: -0.025em;
            margin-bottom: 8px;
        }

        .subtitle {
            font-size: 0.875rem;
            color: var(--clerk-text-muted);
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 0.8125rem;
            font-weight: 600;
            color: var(--clerk-text);
            margin-bottom: 6px;
        }

        input {
            width: 100%;
            height: 40px;
            border-radius: 6px;
            border: 1px solid var(--clerk-border);
            padding: 0 12px;
            font-size: 0.9375rem;
            color: var(--clerk-text);
            outline: none;
            transition: all 0.2s ease;
            background-color: #ffffff;
        }

        input:focus {
            border-color: var(--clerk-primary);
            box-shadow: 0 0 0 3px rgba(47, 129, 247, 0.15);
        }

        input::placeholder {
            color: #d1d5db;
        }

        .btn-submit {
            width: 100%;
            height: 40px;
            background-color: var(--clerk-primary);
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 0.9375rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 8px;
            transition: background-color 0.2s;
        }

        .btn-submit:hover {
            background-color: var(--clerk-hover);
        }

        .footer {
            margin-top: 32px;
            text-align: center;
            border-top: 1px solid #f3f4f6;
            padding-top: 24px;
        }

        .footer p {
            font-size: 0.8125rem;
            color: var(--clerk-text-muted);
            line-height: 1.6;
        }

        .footer a {
            color: var(--clerk-primary);
            text-decoration: none;
            font-weight: 600;
        }

        .footer a:hover {
            text-decoration: underline;
        }

        /* Animation d'entrée */
        .login-card {
            animation: slideUp 0.4s ease-out;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="login-card">
    <div class="header">
        <div class="logo-box">C</div>
        <h1>Se connecter</h1>
        <p class="subtitle">Accédez à votre espace CampusConnect</p>
    </div>

    <form method="post" action="ServletLogin" id="loginForm">
        
        <div class="form-group">
            <label for="email">Adresse e-mail</label>
            <input type="email" id="email" name="email" placeholder="nom@exemple.com" required>
        </div>

        <div class="form-group">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px;">
                <label for="motpasse" style="margin-bottom: 0;">Mot de passe</label>
                <a href="#" style="font-size: 0.75rem; color: var(--clerk-primary); text-decoration: none; font-weight: 500;">Oublié ?</a>
            </div>
            <input type="password" id="motpasse" name="motpasse" placeholder="Votre mot de passe" required>
        </div>

        <button type="submit" class="btn-submit">Continuer</button>
    </form>

    <div class="footer">
        <p>Pas encore de compte ? <a href="#">S'inscrire</a></p>
    </div>
</div>

<script>
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        const btn = this.querySelector('.btn-submit');
        btn.innerHTML = '<span style="opacity: 0.8">Connexion en cours...</span>';
        btn.style.cursor = 'not-allowed';
        btn.disabled = true;
    });
</script>

</body>
</html>
