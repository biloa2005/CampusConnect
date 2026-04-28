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
            /* Palette Systhag - Noir, Blanc, Vert + Accents */
            --bg-deep: #080a0f;
            --sidebar-bg: #062c1f; /* Vert forêt profond */
            --accent-green: #00ff88;
            --accent-blue: #00d4ff;
            --text-main: #ffffff;
            --text-dim: #8e9aaf;
            --border-color: #1a1f2e;
            --card-bg: #11141d;
            
            /* Couleurs spécifiques aux catégories */
            --prof-color: #00ff88;
            --stud-color: #00d4ff;
            --cour-color: #ff3e6c;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', -apple-system, sans-serif; }

        body {
            background-color: var(--bg-deep);
            color: var(--text-main);
            display: flex;
            min-height: 100vh;
        }

        /* --- SIDEBAR AVEC MOTIF VAGUES DISCRET --- */
        .sidebar {
            width: 260px;
            background-color: var(--sidebar-bg);
            /* Motif : Lignes ondulées subtiles */
            background-image: url("data:image/svg+xml,%3Csvg width='100' height='20' viewBox='0 0 100 20' xmlns='http://w3.org d='M21.184 20c.357-.13.72-.264 1.088-.402l1.768-.661C33.64 15.147 39.647 12.6 46.59 12.6c6.944 0 12.952 2.547 22.551 6.337l1.767.661c.369.138.732.272 1.09.402H21.184z' fill='%2300ff88' fill-opacity='0.03' fill-rule='evenodd'/%3E%3C/svg%3E");
            border-right: 1px solid var(--border-color);
            display: flex; flex-direction: column;
            padding: 30px 0; position: fixed; height: 100vh;
            z-index: 100;
        }

        .logo { 
            padding: 0 25px 40px; 
            font-size: 1.4rem; 
            font-weight: 800; 
            color: #fff;
            letter-spacing: -0.5px;
        }
        .logo span { color: var(--accent-green); }

        .sidebar ul { list-style: none; }
        .sidebar ul li a, .sidebar ul li.active {
            padding: 12px 25px; display: block; text-decoration: none;
            color: rgba(255,255,255,0.6); font-size: 0.9rem; transition: 0.3s;
            margin: 2px 15px; border-radius: 8px;
        }

        .sidebar ul li a:hover { 
            background-color: rgba(255,255,255,0.08); 
            color: var(--accent-green);
            padding-left: 30px;
        }
        .sidebar ul li.active {
            background: linear-gradient(90deg, var(--accent-green), #00cc6e);
            color: #062c1f;
            font-weight: 700;
            box-shadow: 0 4px 15px rgba(0,255,136,0.2);
        }

        /* --- MAIN CONTENT --- */
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding: 50px; }

        .header {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 50px; padding-bottom: 25px; border-bottom: 1px solid var(--border-color);
        }

        .header h1 { font-size: 1.8rem; font-weight: 700; letter-spacing: -0.5px; }

        .btn-logout {
            background: rgba(255, 62, 108, 0.1); color: #ff3e6c; border: 1px solid rgba(255, 62, 108, 0.3);
            padding: 10px 22px; border-radius: 50px; cursor: pointer; transition: 0.3s; 
            font-weight: 600; font-size: 0.8rem;
        }
        .btn-logout:hover { background: #ff3e6c; color: white; }

        /* --- STAT CARDS (STRUCTURE CONSERVÉE) --- */
        .cards-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px; margin-bottom: 40px;
        }

        .card {
            background: var(--card-bg); border: 1px solid var(--border-color);
            padding: 30px; border-radius: 20px; transition: all 0.4s ease;
            position: relative; overflow: hidden;
        }
        .card:hover { transform: translateY(-8px); border-color: rgba(255,255,255,0.15); box-shadow: 0 15px 35px rgba(0,0,0,0.4); }

        .card h3 { font-size: 0.7rem; color: var(--text-dim); text-transform: uppercase; letter-spacing: 1.5px; margin-bottom: 15px; }
        .card .value { font-size: 2.5rem; font-weight: 800; display: block; }

        /* Styles bordures latérales (Systhag Style) */
        .card.prof { border-left: 4px solid var(--prof-color); }
        .card.prof .value { color: var(--prof-color); }
        .card.stud { border-left: 4px solid var(--stud-color); }
        .card.stud .value { color: var(--stud-color); }
        .card.cour { border-left: 4px solid var(--cour-color); }
        .card.cour .value { color: var(--cour-color); }

    </style>
</head>
<body>

    <aside class="sidebar">
        <h2 class="logo">Campus<span>Connect</span></h2>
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
        </div>
    </main>

</body>
</html>
