<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.school.model.Compteur,java.util.*"%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Dashboard</title>
    <style>
        :root {
            --bg-deep: #0d1117;
            --sidebar-bg: #161b22;
            --accent-blue: #2f81f7;
            --text-main: #c9d1d9;
            --text-dim: #8b949e;
            --border-color: #30363d;
            --card-bg: #1c2128;
            --hover-bg: #21262d;
            --prof-color: #3fb950;
            --stud-color: #2f81f7;
            --cour-color: #f85149;
            --seance-color: #d29922;
            --insc-color: #a371f7;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', -apple-system, sans-serif; }

        body {
            background-color: var(--bg-deep);
            color: var(--text-main);
            display: flex;
            min-height: 100vh;
        }

        /* --- SIDEBAR --- */
        .sidebar {
            width: 260px;
            background-color: var(--sidebar-bg);
            border-right: 1px solid var(--border-color);
            display: flex; flex-direction: column;
            padding: 20px 0; position: fixed; height: 100vh;
            z-index: 100;
        }

        .logo { padding: 0 25px 30px; font-size: 1.5rem; font-weight: 700; color: var(--accent-blue); }

        .sidebar ul { list-style: none; }
        .sidebar ul li a, .sidebar ul li.active {
            padding: 12px 25px; display: block; text-decoration: none;
            color: var(--text-dim); font-size: 0.95rem; transition: all 0.2s; border-left: 3px solid transparent;
        }

        .sidebar ul li a:hover { background-color: var(--hover-bg); color: var(--text-main); }
        .sidebar ul li.active {
            background-color: rgba(47, 129, 247, 0.1); color: var(--accent-blue);
            border-left: 3px solid var(--accent-blue); font-weight: 600;
        }

        /* --- MAIN CONTENT --- */
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding: 40px; }

        .header {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 40px; padding-bottom: 20px; border-bottom: 1px solid var(--border-color);
        }

        .header h1 { font-size: 1.8rem; font-weight: 600; }

        .btn-logout {
            background: rgba(248, 81, 73, 0.1); color: #f85149; border: 1px solid rgba(248, 81, 73, 0.4);
            padding: 8px 16px; border-radius: 6px; cursor: pointer; transition: 0.2s; font-weight: 500;
        }
        .btn-logout:hover { background: #f85149; color: white; }

        /* --- STAT CARDS --- */
        .cards-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px; margin-bottom: 40px;
        }

        .card {
            background: var(--card-bg); border: 1px solid var(--border-color);
            padding: 25px; border-radius: 12px; transition: transform 0.2s, border-color 0.2s;
            position: relative; overflow: hidden;
        }
        .card:hover { transform: translateY(-5px); border-color: var(--text-dim); }

        .card h3 { font-size: 0.85rem; color: var(--text-dim); text-transform: uppercase; letter-spacing: 1px; margin-bottom: 10px; }
        .card .value { font-size: 2.2rem; font-weight: 800; display: block; }

        /* Couleurs dynamiques pour les cartes */
        .card.prof { border-top: 4px solid var(--prof-color); }
        .card.prof .value { color: var(--prof-color); }
        .card.stud { border-top: 4px solid var(--stud-color); }
        .card.stud .value { color: var(--stud-color); }
        .card.cour { border-top: 4px solid var(--cour-color); }
        .card.cour .value { color: var(--cour-color); }
        .card.seance { border-top: 4px solid var(--seance-color); }
        .card.seance .value { color: var(--seance-color); }
        .card.insc { border-top: 4px solid var(--insc-color); }
        .card.insc .value { color: var(--insc-color); }

        /* --- TABLE STYLE --- */
        .table-container {
            background-color: var(--card-bg); border: 1px solid var(--border-color);
            border-radius: 12px; overflow: hidden;
        }

        table { width: 100%; border-collapse: collapse; text-align: left; }
        th { background-color: var(--hover-bg); padding: 15px; font-size: 0.75rem; color: var(--text-dim); text-transform: uppercase; }
        td { padding: 15px; border-bottom: 1px solid var(--border-color); font-size: 0.9rem; }
        
        .status { padding: 4px 8px; border-radius: 4px; font-size: 0.75rem; font-weight: 600; }
        .status.success { background: rgba(63, 185, 80, 0.15); color: #3fb950; }
        .status.pending { background: rgba(210, 153, 34, 0.15); color: #d29922; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li class="active">Dashboard</li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSeance">Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">Groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">Inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">Salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">Relevé de notes</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour">Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>
        </ul>
    </aside>

    <main class="main-content">
        <header class="header">
            <h1>Tableau de Bord</h1>
            <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
                <button type="submit" class="btn-logout">Se déconnecter</button>
            </form>
        </header>

        <div class="cards-grid">
            <!-- PROFESSEUR -->
            <div class="card prof">
                <h3>Professeurs</h3>
                <span class="value">
                    <%
                    List<Compteur> liste = (List<Compteur>) request.getAttribute("compteurs");
                    if(liste != null && !liste.isEmpty()){
                        for(Compteur e : liste){ out.print(e.getNb()); }
                    } else { out.print("0"); }
                    %>
                </span>
            </div>

            <!-- ETUDIANT -->
            <div class="card stud">
                <h3>Étudiants</h3>
                <span class="value">
                    <%
                    List<Compteur> listee = (List<Compteur>) request.getAttribute("compteursE");
                    if(listee != null && !listee.isEmpty()){
                        for(Compteur e : listee){ out.print(e.getNb()); }
                    } else { out.print("0"); }
                    %>
                </span>
            </div>

            <!-- COURS -->
            <div class="card cour">
                <h3>Cours</h3>
                <span class="value">
                    <%
                    List<Compteur> listec = (List<Compteur>) request.getAttribute("compteursC");
                    if(listec != null && !listec.isEmpty()){
                        for(Compteur e : listec){ out.print(e.getNb()); }
                    } else { out.print("0"); }
                    %>
                </span>
            </div>

            <!-- SEANCE -->
            <div class="card seance">
                <h3>Séances</h3>
                <span class="value">
                    <%
                    List<Compteur> listes = (List<Compteur>) request.getAttribute("compteursS");
                    if(listes != null && !listes.isEmpty()){
                        for(Compteur e : listes){ out.print(e.getNb()); }
                    } else { out.print("0"); }
                    %>
                </span>
            </div>

            <!-- INSCRIPTION -->
            <div class="card insc">
                <h3>Inscriptions</h3>
                <span class="value">
                    <%
                    List<Compteur> listei = (List<Compteur>) request.getAttribute("compteursI");
                    if(listei != null && !listei.isEmpty()){
                        for(Compteur e : listei){ out.print(e.getNb()); }
                    } else { out.print("0"); }
                    %>
                </span>
            </div>
        </div>

        <h2 style="margin-bottom: 20px; font-size: 1.2rem; color: var(--text-dim);">Activités récentes</h2>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Ville</th>
                        <th>Statut</th>
                        <th>Montant</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Press</td>
                        <td>London</td>
                        <td><span class="status success">Livré</span></td>
                        <td>$920</td>
                    </tr>
                    <tr>
                        <td>Maria</td>
                        <td>Paris</td>
                        <td><span class="status pending">En cours</span></td>
                        <td>$452</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </main>

</body>
</html>
