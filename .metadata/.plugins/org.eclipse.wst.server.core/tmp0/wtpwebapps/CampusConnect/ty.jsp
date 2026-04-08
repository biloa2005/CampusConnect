<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Connexion - Gestion Établissement</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #1a5f1a 0%, #80ff00 100%);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        position: relative;
    }

    /* Effet de grain/texture subtil */
    body::before {
        content: '';
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 200"><filter id="noise"><feTurbulence type="fractalNoise" baseFrequency="0.65" numOctaves="3" stitchTiles="stitch"/></filter><rect width="100%" height="100%" filter="url(%23noise)" opacity="0.04"/></svg>');
        pointer-events: none;
    }

    .login-container {
        width: 100%;
        max-width: 460px;
        padding: 20px;
        animation: fadeInUp 0.6s ease-out;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .login-card {
        background: rgba(255, 255, 255, 0.98);
        border-radius: 24px;
        padding: 48px 40px;
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
        backdrop-filter: blur(10px);
        transition: transform 0.2s ease;
    }

    .login-card:hover {
        transform: translateY(-2px);
    }

    .logo-section {
        text-align: center;
        margin-bottom: 32px;
    }

    .logo-icon {
        width: 64px;
        height: 64px;
        background: linear-gradient(135deg, #1a5f1a 0%, #80ff00 100%);
        border-radius: 16px;
        margin: 0 auto 20px;
        display: flex;
        align-items: center;
        justify-content: center;
        position: relative;
        overflow: hidden;
    }

    .logo-icon::before {
        content: '📚';
        position: absolute;
        font-size: 32px;
        opacity: 0.15;
    }

    .logo-icon::after {
        content: '';
        width: 40px;
        height: 40px;
        background: rgba(255, 255, 255, 0.2);
        border-radius: 10px;
        transform: rotate(45deg);
    }

    h1 {
        font-size: 28px;
        font-weight: 600;
        color: #1a2e1a;
        margin-bottom: 8px;
        letter-spacing: -0.3px;
    }

    .subtitle {
        color: #5a6e5a;
        font-size: 14px;
        font-weight: 400;
    }

    .form-group {
        margin-bottom: 24px;
    }

    label {
        display: block;
        font-size: 14px;
        font-weight: 500;
        color: #1a2e1a;
        margin-bottom: 8px;
    }

    .input-wrapper {
        position: relative;
    }

    .input-icon {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        width: 20px;
        height: 20px;
        opacity: 0.5;
    }

    input {
        width: 100%;
        padding: 14px 16px 14px 44px;
        font-size: 15px;
        border: 1.5px solid #e0e8e0;
        border-radius: 12px;
        background: #ffffff;
        transition: all 0.2s ease;
        font-family: inherit;
        color: #1a2e1a;
    }

    input:focus {
        outline: none;
        border-color: #80ff00;
        box-shadow: 0 0 0 3px rgba(128, 255, 0, 0.1);
    }

    input::placeholder {
        color: #b0c0b0;
        font-weight: 400;
    }

    .checkbox-group {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 28px;
    }

    .remember-me {
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .remember-me input[type="checkbox"] {
        width: 18px;
        height: 18px;
        cursor: pointer;
        accent-color: #1a5f1a;
    }

    .remember-me label {
        margin-bottom: 0;
        font-size: 14px;
        font-weight: 400;
        cursor: pointer;
    }

    .forgot-link {
        font-size: 14px;
        color: #1a5f1a;
        text-decoration: none;
        font-weight: 500;
        transition: color 0.2s;
    }

    .forgot-link:hover {
        color: #80ff00;
        text-decoration: underline;
    }

    button {
        width: 100%;
        padding: 14px;
        background: linear-gradient(135deg, #1a5f1a 0%, #4ca64c 100%);
        color: white;
        border: none;
        border-radius: 12px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
        font-family: inherit;
        position: relative;
        overflow: hidden;
    }

    button::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    button:hover {
        background: linear-gradient(135deg, #1a4f1a 0%, #3d8a3d 100%);
        transform: translateY(-1px);
        box-shadow: 0 8px 20px rgba(26, 95, 26, 0.3);
    }

    button:hover::before {
        left: 100%;
    }

    button:active {
        transform: translateY(0);
    }

    .signup-link {
        text-align: center;
        margin-top: 32px;
        padding-top: 24px;
        border-top: 1px solid #e8f0e8;
    }

    .signup-link p {
        color: #5a6e5a;
        font-size: 14px;
    }

    .signup-link a {
        color: #1a5f1a;
        text-decoration: none;
        font-weight: 600;
        transition: color 0.2s;
    }

    .signup-link a:hover {
        color: #80ff00;
    }

    .error-message {
        background: #fee;
        border-left: 4px solid #dc3545;
        padding: 12px;
        border-radius: 8px;
        margin-bottom: 20px;
        font-size: 13px;
        color: #c0392b;
    }

    @media (max-width: 480px) {
        .login-card {
            padding: 32px 24px;
        }
        
        h1 {
            font-size: 24px;
        }
    }
</style>
</head>
<body>
<div class="login-container">
    <div class="login-card">
        <div class="logo-section">
            <div class="logo-icon"></div>
            <h1>Espace Établissement</h1>
            <p class="subtitle">Connectez-vous à votre espace de gestion</p>
        </div>

        <form method="post" action="ServletLogin" id="loginForm">
            <div class="form-group">
                <label for="email">Adresse email</label>
                <div class="input-wrapper">
                    <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                        <polyline points="22,6 12,13 2,6"/>
                    </svg>
                    <input type="email" id="email" name="email" placeholder="exemple@etablissement.fr" required>
                </div>
            </div>

            <div class="form-group">
                <label for="motpasse">Mot de passe</label>
                <div class="input-wrapper">
                    <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                    </svg>
                    <input type="password" id="motpasse" name="motpasse" placeholder="Votre mot de passe" required>
                </div>
            </div>

            <div class="checkbox-group">
                <div class="remember-me">
                    <input type="checkbox" id="remember" name="remember">
                    <label for="remember">Se souvenir de moi</label>
                </div>
                <a href="#" class="forgot-link">Mot de passe oublié ?</a>
            </div>

            <button type="submit">Se connecter</button>

            <div class="signup-link">
                <p>Pas encore de compte ? <a href="inscription.jsp">Créer un compte</a></p>
            </div>
        </form>
    </div>
</div>

<script>
    // Animation et validation supplémentaire
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        const email = document.getElementById('email').value;
        const password = document.getElementById('motpasse').value;
        
        if (!email || !password) {
            e.preventDefault();
            showError('Veuillez remplir tous les champs');
        }
    });
    
    function showError(message) {
        const existingError = document.querySelector('.error-message');
        if (existingError) existingError.remove();
        
        const errorDiv = document.createElement('div');
        errorDiv.className = 'error-message';
        errorDiv.textContent = message;
        
        const form = document.getElementById('loginForm');
        form.insertBefore(errorDiv, form.firstChild);
        
        setTimeout(() => {
            errorDiv.style.opacity = '0';
            setTimeout(() => errorDiv.remove(), 300);
        }, 3000);
    }
</script>
</body>
</html>