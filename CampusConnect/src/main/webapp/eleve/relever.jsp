<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote,com.school.model.Etudiant,com.school.model.Groupe, com.school.model.MoyenneEtudiant"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Mon Relevé</title>
    <style>
        :root {
            --pin-red: #e60023;
            --pin-white: #ffffff;
            --pin-gray: #f0f0f0;
            --pin-text: #111111;
            --pin-subtext: #5f5f5f;
            --pin-shadow: rgba(0, 0, 0, 0.08) 0px 4px 12px;
        }

        * {
            margin: 0; padding: 0; box-sizing: border-box;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
        }

        body {
            background-color: var(--pin-white);
            color: var(--pin-text);
            padding-bottom: 50px;
        }

        /* --- NAVBAR STYLE PINTEREST --- */
        .navbar {
            display: flex;
            align-items: center;
            padding: 12px 24px;
            background: var(--pin-white);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid var(--pin-gray);
        }

        .navbar h1 {
            color: var(--pin-red);
            font-size: 1.2rem;
            font-weight: 700;
            margin-right: 20px;
        }

        .navbar ul {
            display: flex;
            list-style: none;
            gap: 8px;
            flex-grow: 1;
        }

        .navbar ul a {
            text-decoration: none;
            color: var(--pin-text);
            font-weight: 600;
            padding: 10px 16px;
            border-radius: 24px;
            font-size: 0.95rem;
            transition: background 0.3s;
        }

        .navbar ul a:hover { background-color: var(--pin-gray); }

        .btn-logout {
            background: var(--pin-gray);
            border: none;
            padding: 10px 18px;
            border-radius: 24px;
            font-weight: 600;
            cursor: pointer;
        }
         .btn-logout:hover {
           background:  #e60023;
    color:white;
        }

        /* --- CONTENT CONTAINER --- */
        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 0 20px;
        }

        /* --- SCORE CARD (Moyenne Finale) --- */
        .score-card {
            background: var(--pin-white);
            border-radius: 32px;
            padding: 30px;
            text-align: center;
            box-shadow: var(--pin-shadow);
            margin-bottom: 40px;
            border: 1px solid var(--pin-gray);
        }

        .score-card h2 {
            font-size: 1rem;
            color: var(--pin-subtext);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .score-value {
            font-size: 3.5rem;
            font-weight: 800;
            color: var(--pin-red);
        }

        /* --- TABLE STYLE --- */
        .tableau-container {
            background: var(--pin-white);
            border-radius: 24px;
            overflow: hidden;
            border: 1px solid var(--pin-gray);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th {
            background-color: var(--pin-gray);
            padding: 18px;
            font-size: 0.85rem;
            color: var(--pin-subtext);
            text-transform: uppercase;
            font-weight: 700;
        }

        td {
            padding: 18px;
            border-bottom: 1px solid var(--pin-gray);
            font-size: 0.95rem;
        }

        tr:last-child td { border-bottom: none; }

        tr:hover td {
            background-color: #fafafa;
        }

        .badge-note {
            background: #ffe6e9;
            color: var(--pin-red);
            padding: 4px 10px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 0.9rem;
        }

        .empty-state {
            padding: 40px;
            text-align: center;
            color: var(--pin-subtext);
            font-style: italic;
        }

    </style>
</head>
<body>

    <div class="navbar">
        <h1>CAMPUS CONNECT</h1>
        <ul>
            <a href="eleve/accueil.jsp"><li>Accueil</li></a>
            <a href="${pageContext.request.contextPath}/ProgrammeEtudiant"><li>Séance</li></a>
            <a href="${pageContext.request.contextPath}/InscriptionEleve"><li>Inscription</li></a>
            <a href="${pageContext.request.contextPath}/NoteEleve"><li style="background: var(--pin-text); color: white; border-radius: 24px;padding:9px">Relevé</li></a>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </div>

    <div class="container">
        
        <!-- AFFICHAGE DE LA MOYENNE -->
        <div class="score-card">
            <h2>Moyenne Générale</h2>
            <div class="score-value">
                <%
                List<MoyenneEtudiant> liste = (List<MoyenneEtudiant>) request.getAttribute("moyennes");
                if(liste != null && !liste.isEmpty()){
                    for(MoyenneEtudiant e : liste){
                %>
                     <span style="color:rgb(0, 255, 0)"> <%= e.getMoyenne() %></span>
                <%
                    }
                } else {
                %>
                    --
                <% } %>
            </div>
        </div>

        <!-- TABLEAU DES NOTES -->
        <div class="tableau-container">
            <table>
                <thead>
                    <tr>
                        <th>Matière (Cours)</th>
                        <th>Groupe</th>
                        <th>Détail des Notes</th>
                        <th>Moyenne Module</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<ReleverNote> lister = (List<ReleverNote>) request.getAttribute("relever");
                    if(lister != null && !lister.isEmpty()){
                        for(ReleverNote e : lister){
                    %>
                    <tr>
                        <td><strong><%= e.getCour().toUpperCase() %></strong></td>
                        <td><%= e.getGroupe().toUpperCase() %></td>
                        <td><span class="badge-note"  style="color:rgb(0, 255, 0)"><%= e.getAllNote()%></span></td>
                        <td><strong><%= e.getMoyenne() %></strong></td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="4" class="empty-state">Aucun relevé de notes disponible pour le moment.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>
