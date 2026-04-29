<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Enseignant,com.school.model.Salle,com.school.model.Groupe,com.school.model.Seance"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Mes Séances</title>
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

        /* --- NAVBAR PINTEREST --- */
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
            font-size: 1.25rem;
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
            padding: 10px 18px;
            border-radius: 24px;
            font-size: 0.95rem;
            transition: background 0.2s;
        }

        .navbar ul a:hover { background-color: var(--pin-gray); }
        .navbar ul a.active-link { background-color: var(--pin-text); color: white; }

        .btn-logout {
            background: var(--pin-gray);
            border: none;
            padding: 10px 18px;
            border-radius: 24px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-logout:hover { 
        background:  #e60023;
    color:white;
        }

        /* --- HEADER --- */
        .header-title {
            text-align: center;
            padding: 40px 20px 20px;
        }

        .header-title h2 {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 8px;
            letter-spacing: -1px;
        }

        /* --- GRID SEANCES --- */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 24px;
        }

        .card {
            background: var(--pin-white);
            border-radius: 24px;
            padding: 24px;
            box-shadow: rgba(0, 0, 0, 0.05) 0px 2px 8px;
            transition: all 0.3s ease;
            border: 1px solid var(--pin-gray);
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-4px);
            box-shadow: rgba(0, 0, 0, 0.12) 0px 12px 24px;
        }

        .card-label {
            display: inline-block;
            background: var(--pin-red);
            color: white;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 0.7rem;
            font-weight: 700;
            margin-bottom: 16px;
            text-transform: uppercase;
        }

        .card-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 16px;
            line-height: 1.2;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 0.9rem;
        }

        .info-label {
            color: var(--pin-subtext);
        }

        .info-value {
            font-weight: 600;
            text-align: right;
        }

        .divider {
            height: 1px;
            background: var(--pin-gray);
            margin: 16px 0;
            border: none;
        }

        .time-box {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            background: #fafafa;
            padding: 12px;
            border-radius: 16px;
            margin-top: 8px;
            border: 1px dashed #ddd;
        }

        .time-val {
            font-weight: 800;
            color: var(--pin-red);
            font-size: 1rem;
        }

        .no-data {
            grid-column: 1 / -1;
            text-align: center;
            padding: 60px 20px;
            color: var(--pin-subtext);
        }

        .no-data-icon {
            font-size: 3rem;
            color: #ddd;
            margin-bottom: 15px;
        }

    </style>
</head>
<body>

    <header class="navbar">
        <h1>CAMPUS CONNECT</h1>
        <ul>
            <a href="eleve/accueil.jsp"><li>Accueil</li></a>
            <a href="${pageContext.request.contextPath}/ProgrammeEtudiant" class="active-link"><li>Séance</li></a>
            <a href="${pageContext.request.contextPath}/InscriptionEleve"><li>Inscription</li></a>
            <a href="${pageContext.request.contextPath}/NoteEleve"><li>Relevé</li></a>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </header>

    <div class="header-title">
        <h2>Séances Programmées</h2>
        <p style="color: var(--pin-subtext)">Votre emploi du temps mis à jour en temps réel</p>
    </div>

    <main class="container">
        <div class="cards-grid">
            <%
            List<Seance> listeS = (List<Seance>) request.getAttribute("seances");
            if(listeS != null && !listeS.isEmpty()){
                for(Seance e : listeS){
            %>
            <div class="card">
                <span class="card-label">Cours</span>
                <h3 class="card-title"><%=e.getNomGroupe() %></h3>
                
                <div class="info-row">
                    <span class="info-label">Enseignant</span>
                    <span class="info-value"><%= e.getNomProf().toUpperCase() %></span>
                </div>
                
                <div class="info-row">
                    <span class="info-label">Lieu</span>
                    <span class="info-value"><%= e.getNomSalle() %></span>
                </div>

                <hr class="divider">

                <div class="info-row">
                    <span class="info-label">Date</span>
                    <span class="info-value"><%= e.getDate() %></span>
                </div>

                <div class="time-box">
                    <span class="time-val"><%= e.getHeureDebut() %></span>
                    <span style="color: #ccc; font-weight: 300;">|</span>
                    <span class="time-val"><%= e.getHeureFin() %></span>
                </div>
            </div>
            <%
                }
            } else {
            %>
            <div class="no-data">
                <div class="no-data-icon">📅</div>
                <p>Aucune séance n'est programmée pour le moment.</p>
            </div>
            <% } %>
        </div>
    </main>

</body>
</html>
