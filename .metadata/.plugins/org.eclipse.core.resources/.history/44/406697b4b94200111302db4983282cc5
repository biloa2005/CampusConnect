<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.school.model.Compteur,java.util.*"%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Pinterest Style</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --pinterest-red: #e60023;
            --deep-black: #111111;
            --soft-white: #ffffff;
            --off-white: #f0f0f0;
            --gray-text: #5f5f5f;
            --border-light: #efefef;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }

        body {
            background-color: var(--soft-white);
            color: var(--deep-black);
            display: flex;
        }

        /* --- SIDEBAR PINTEREST STYLE --- */
        .sidebar {
            width: 280px;
            background-color: var(--soft-white);
            height: 100vh;
            position: fixed;
            padding: 20px;
            display: flex;
            flex-direction: column;
            border-right: 1px solid var(--border-light);
        }

        .logo { 
            padding: 10px 15px 30px; 
            font-size: 1.6rem; 
            font-weight: 700; 
            color: var(--pinterest-red);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sidebar ul { list-style: none; }
        .sidebar ul li { margin-bottom: 5px; }
        
        .sidebar ul li a, .sidebar ul li.active {
            padding: 12px 18px;
            display: flex;
            align-items: center;
            gap: 15px;
            text-decoration: none;
            color: var(--deep-black);
            font-size: 1rem;
            font-weight: 600;
            border-radius: 10px;
            transition: background 0.3s;
        }

        .sidebar ul li a:hover { background-color: var(--off-white); }
        
        .sidebar ul li.active {
            background-color: var(--deep-black);
            color: var(--soft-white);
        }

        .sidebar ul li a i { font-size: 1.2rem; width: 25px; text-align: center; }

        /* --- MAIN CONTENT --- */
        .main-content { margin-left: 280px; width: calc(100% - 280px); padding: 30px 50px; }

        .header {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 30px;
        }

        .header h1 { font-size: 2rem; font-weight: 700; letter-spacing: -1px; }

        .btn-logout {
            background: var(--off-white); color: var(--deep-black); border: none;
            padding: 12px 20px; border-radius: 25px; cursor: pointer; 
            font-weight: 700; transition: 0.2s;
        }
        .btn-logout:hover { background: #e2e2e2; }

        /* --- STAT CARDS (MASONRY INSPIRED) --- */
        .cards-grid {
            display: grid; 
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 20px; 
            margin-bottom: 40px;
        }

        .card {
            background: var(--soft-white);
            padding: 25px;
            border-radius: 32px; /* Coins très arrondis style Pinterest */
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
            border: 1px solid var(--border-light);
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }
        
        .card:hover { transform: scale(1.02); cursor: pointer; }

        .card .icon-wrapper {
            width: 60px; height: 60px;
            background: var(--off-white);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            margin-bottom: 15px;
            color: var(--pinterest-red);
            font-size: 1.5rem;
        }

        .card h3 { font-size: 0.9rem; color: var(--gray-text); margin-bottom: 8px; font-weight: 600; }
        .card .value { font-size: 2.5rem; font-weight: 800; color: var(--deep-black); }

        /* --- TABLE SECTION --- */
        .section-title { margin-bottom: 20px; font-size: 1.4rem; font-weight: 700; }
        
        .table-container {
            background-color: var(--soft-white);
            border-radius: 24px;
            padding: 20px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.04);
            border: 1px solid var(--border-light);
        }

        table { width: 100%; border-collapse: collapse; }
        th { 
            text-align: left; padding: 15px; 
            font-size: 0.85rem; color: var(--gray-text); 
            border-bottom: 1px solid var(--border-light);
        }
        td { padding: 18px 15px; border-bottom: 1px solid var(--border-light); font-weight: 500; }
        
        tr:last-child td { border-bottom: none; }

        .status { 
            padding: 6px 14px; border-radius: 20px; font-size: 0.8rem; font-weight: 700; 
        }
        .status.success { background: #e1f5e9; color: #0e8a16; }
        .status.pending { background: #fff4e5; color: #a35200; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="logo">
            <i class="fab fa-pinterest"></i> CampusConnect
        </div>
        <ul>
            <li class="active"><i class="fas fa-th-large"></i> Dashboard</li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant"><i class="fas fa-chalkboard-teacher"></i> Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent"><i class="fas fa-user-graduate"></i> Etudiant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSeance"><i class="fas fa-calendar-alt"></i> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe"><i class="fas fa-users"></i> Groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription"><i class="fas fa-user-plus"></i> Inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle"><i class="fas fa-door-open"></i> Salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote"><i class="fas fa-file-invoice"></i> Relevé</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant"><i class="fas fa-chart-line"></i> Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour"><i class="fas fa-book"></i> Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote"><i class="fas fa-pen-nib"></i> Note</a></li>
        </ul>
    </aside>

    <main class="main-content">
        <header class="header">
            <h1>Tableau de Bord</h1>
            <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
                <button type="submit" class="btn-logout">Déconnexion</button>
            </form>
        </header>

        <div class="cards-grid">
            <div class="card">
                <div class="icon-wrapper"><i class="fas fa-user-tie"></i></div>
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

            <div class="card">
                <div class="icon-wrapper"><i class="fas fa-graduation-cap"></i></div>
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

            <div class="card">
                <div class="icon-wrapper"><i class="fas fa-laptop-code"></i></div>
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

            <div class="card">
                <div class="icon-wrapper"><i class="fas fa-clock"></i></div>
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

            <div class="card">
                <div class="icon-wrapper"><i class="fas fa-clipboard-check"></i></div>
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

        <h2 class="section-title">Activités récentes</h2>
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