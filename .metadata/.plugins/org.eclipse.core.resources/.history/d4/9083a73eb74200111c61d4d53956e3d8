<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Enseignant,com.school.model.Salle,com.school.model.Groupe,com.school.model.Seance"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Séances | CampusConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --pinterest-red: #e60023;
            --deep-black: #111111;
            --soft-white: #ffffff;
            --off-white: #f7f7f7;
            --gray-text: #5f5f5f;
            --border-light: #efefef;
            --shadow: 0 8px 24px rgba(0,0,0,0.05);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }

        body { background-color: var(--soft-white); color: var(--deep-black); }

        /* --- NAVBAR --- */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 50px;
            background: white;
            border-bottom: 1px solid var(--border-light);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .navbar h1 {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--pinterest-red);
            letter-spacing: -1px;
        }

        .navbar ul { display: flex; list-style: none; gap: 25px; }

        .navbar ul a {
            text-decoration: none;
            color: var(--deep-black);
            font-weight: 600;
            font-size: 0.95rem;
            padding: 8px 12px;
            border-radius: 8px;
            transition: 0.3s;
        }

        .navbar ul a:hover { background: var(--off-white); }
        .navbar ul a.active { color: var(--pinterest-red); }

        .btn-logout {
            color: var(--pinterest-red);
            background: transparent;
            border: 1px solid var(--pinterest-red);
            padding: 7px 18px;
            border-radius: 20px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-logout:hover { background: var(--pinterest-red); color: white; }

        /* --- CONTENT --- */
        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .page-header {
            margin-bottom: 40px;
            text-align: center;
        }

        .page-header h2 {
            font-size: 2.2rem;
            font-weight: 800;
            letter-spacing: -1px;
        }

        /* --- GRID SEANCES --- */
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
        }

        .seance-card {
            background: white;
            border-radius: 24px;
            padding: 25px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border-light);
            transition: transform 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .seance-card:hover { transform: translateY(-5px); }

        .badge-seance {
            display: inline-block;
            background: var(--pinterest-red);
            color: white;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 0.75rem;
            font-weight: 800;
            margin-bottom: 20px;
            text-transform: uppercase;
        }

        .group-name {
            font-size: 1.25rem;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .prof-name {
            font-size: 0.9rem;
            color: var(--gray-text);
            margin-bottom: 20px;
            font-weight: 500;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-top: 1px solid var(--border-light);
        }

        .info-label {
            font-size: 0.75rem;
            color: var(--gray-text);
            text-transform: uppercase;
            font-weight: 700;
            display: block;
        }

        .info-value {
            font-size: 0.95rem;
            font-weight: 700;
            color: var(--deep-black);
        }

        .time-badge {
            background: var(--off-white);
            padding: 5px 10px;
            border-radius: 10px;
            font-family: monospace;
            font-weight: 700;
        }

        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 60px;
            background: var(--off-white);
            border-radius: 24px;
            color: var(--gray-text);
        }

    </style>
</head>
<body>

    <header class="navbar">
        <h1><i class="fab fa-pinterest"></i> CAMPUS CONNECT</h1>
        <ul>
            <li><a href="enseignant/accueil.jsp">Accueil</a></li>
            <li><a href="#" class="active">Séances</a></li>
            <li><a href="${pageContext.request.contextPath}/NoteEns">Notes</a></li>
            <li><a href="${pageContext.request.contextPath}/MoyenneEns">Moyennes</a></li>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </header>

    <div class="container">
        <div class="page-header">
            <h2>Séances Programmées</h2>
            <p style="color: var(--gray-text); margin-top: 5px;">Consultez votre emploi du temps et les détails des cours.</p>
        </div>

        <div class="cards-grid">
            <%
            List<Seance> listeS = (List<Seance>) request.getAttribute("seances");
            if(listeS != null && !listeS.isEmpty()){
                for(Seance e : listeS){
            %>
            <div class="seance-card">
                <span class="badge-seance">Séance</span>
                <div class="group-name"><%= e.getNomGroupe() %></div>
                <div class="prof-name"><i class="fas fa-chalkboard-teacher"></i> <%= e.getNomProf().toUpperCase() %></div>

                <div class="info-row">
                    <div>
                        <span class="info-label">Salle</span>
                        <span class="info-value"><i class="fas fa-door-open" style="font-size: 0.8rem; color: var(--pinterest-red);"></i> <%= e.getNomSalle() %></span>
                    </div>
                    <div style="text-align: right;">
                        <span class="info-label">Date</span>
                        <span class="info-value"><%= e.getDate() %></span>
                    </div>
                </div>

                <div class="info-row" style="border-bottom: none;">
                    <div>
                        <span class="info-label">Début</span>
                        <span class="time-badge"><%= e.getHeureDebut() %></span>
                    </div>
                    <div style="text-align: right;">
                        <span class="info-label">Fin</span>
                        <span class="time-badge"><%= e.getHeureFin() %></span>
                    </div>
                </div>
            </div>
            <%
                }
            } else {
            %>
            <div class="empty-state">
                <i class="fas fa-calendar-times" style="font-size: 3rem; margin-bottom: 15px; opacity: 0.3;"></i>
                <p>Aucune séance n'est programmée pour le moment.</p>
            </div>
            <% } %>
        </div>
    </div>

</body>
</html>