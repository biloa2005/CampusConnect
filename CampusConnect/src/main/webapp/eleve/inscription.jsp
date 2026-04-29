<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Etudiant,com.school.model.Cour,com.school.model.Groupe,com.school.model.Inscription"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Inscription Pinterest Style</title>
    <style>
        :root {
            --pinterest-red: #e60023;
            --pinterest-gray: #efefef;
            --text-dark: #111111;
            --text-light: #5f5f5f;
            --white: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Oxygen-Sans, Ubuntu, Cantarell, "Fira Sans", "Droid Sans", "Helvetica Neue", Helvetica, "​ヒラギノ角ゴ Pro W3​", "Hiragino Kaku Gothic Pro", メイリオ, Meiryo, "ＭＳ Ｐゴシック", Arial, sans-serif;
        }

        body {
            background-color: var(--white);
            color: var(--text-dark);
        }

        /* --- NAVBAR PINTEREST STYLE --- */
        .navbar {
            display: flex;
            align-items: center;
            padding: 16px 24px;
            position: sticky;
            top: 0;
            background: var(--white);
            z-index: 1000;
            gap: 12px;
        }

        .navbar h1 {
            color: var(--pinterest-red);
            font-size: 1.2rem;
            font-weight: 700;
            margin-right: 20px;
            letter-spacing: -1px;
        }

        .navbar ul {
            display: flex;
            list-style: none;
            gap: 8px;
            flex-grow: 1;
        }

        .navbar ul a {
            text-decoration: none;
            color: var(--text-dark);
            font-weight: 600;
            padding: 12px 16px;
            border-radius: 24px;
            transition: background 0.3s;
            font-size: 0.95rem;
        }

        .navbar ul a:hover {
            background-color: var(--pinterest-gray);
        }

        .navbar ul a li.active {
            background-color: var(--text-dark);
            color: var(--white);
            border-radius: 24px;
            padding:7px;
        }

        .btn-logout {
            background: var(--pinterest-gray);
            border: none;
            padding: 12px 16px;
            border-radius: 24px;
            font-weight: 600;
            cursor: pointer;
            color: var(--text-dark);
            transition: opacity 0.2s;
        }

        .btn-logout:hover {
           background:  #e60023;
    color:white;
        }

        /* --- MAIN CONTENT --- */
        .centre {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 80px);
            padding: 20px;
            background-color: var(--white);
        }

        .card-container {
            background: var(--white);
            width: 100%;
            max-width: 450px;
            padding: 40px;
            border-radius: 32px;
            box-shadow: rgba(0, 0, 0, 0.1) 0px 4px 12px;
            text-align: center;
        }

        .card-container h1 {
            font-size: 2rem;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--text-dark);
        }

        .subtitle {
            color: var(--text-light);
            margin-bottom: 32px;
            font-size: 1rem;
        }

        /* --- FORM ELEMENTS --- */
        form {
            display: flex;
            flex-direction: column;
            text-align: left;
        }

        label {
            font-size: 0.85rem;
            font-weight: 500;
            margin-left: 12px;
            margin-bottom: 8px;
            color: var(--text-dark);
        }

        input, select {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid var(--pinterest-gray);
            border-radius: 16px;
            margin-bottom: 20px;
            font-size: 1rem;
            outline: none;
            transition: border-color 0.3s;
        }

        input:focus, select:focus {
            border-color: #a5a5a5;
        }

        .btn-submit {
            background-color: var(--pinterest-red);
            color: var(--white);
            border: none;
            padding: 14px;
            border-radius: 24px;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            margin-top: 10px;
            transition: background 0.2s;
        }

        .btn-submit:hover {
            background-color: #ad001a;
        }

    </style>
</head>
<body>

    <div class="navbar">
        <h1>CAMPUS CONNECT</h1>
        <ul>
            <a href="${pageContext.request.contextPath}/eleve/accueil.jsp"><li>Accueil</li></a>
            <a href="${pageContext.request.contextPath}/ProgrammeEtudiant"><li>Séance</li></a>
            <a href="${pageContext.request.contextPath}/InscriptionEleve" ><li class="active">Inscription</li></a>
            <a href="${pageContext.request.contextPath}/NoteEleve"><li>Relevé</li></a>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get" style="display:inline;">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </div>

    <div class="centre">
        <div class="card-container">
            <h1>Inscription</h1>
            <p class="subtitle">Rejoignez un groupe pour commencer vos cours</p>

            <form method="post" action="InscriptionEleve">
                
                <label for="date">Date d'inscription</label>
                <input type="date" id="date" required name="date" />

                <label for="id">Choisir un Groupe</label>
                <select name="id" id="id" required>
                    <%
                    List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");
                    if(listeG != null){
                        for(Groupe c : listeG){
                    %>
                    <option value="<%=c.getIdGroupe() %>"> <%=c.getNom() %> </option>
                    <%
                        }
                    }
                    %>
                </select>

                <button type="submit" class="btn-submit">Valider l'inscription</button>
            </form>
        </div>
    </div>

</body>
</html>
