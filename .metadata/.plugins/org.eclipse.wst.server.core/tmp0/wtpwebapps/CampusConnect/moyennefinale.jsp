<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.MoyenneEtudiant"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Moyenne des Étudiants</title>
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
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
        }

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
            display: flex;
            flex-direction: column;
            padding: 20px 0;
            position: fixed;
            height: 100vh;
        }

        .logo {
            padding: 0 25px 30px;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--accent-blue);
            letter-spacing: -0.5px;
        }

        .sidebar ul {
            list-style: none;
        }

        .sidebar ul li a, .sidebar ul li.active {
            padding: 12px 25px;
            display: block;
            text-decoration: none;
            color: var(--text-dim);
            font-size: 0.95rem;
            transition: all 0.2s;
            border-left: 3px solid transparent;
        }

        .sidebar ul li a:hover {
            background-color: var(--hover-bg);
            color: var(--text-main);
        }

        .sidebar ul li.active {
            background-color: rgba(47, 129, 247, 0.1);
            color: var(--accent-blue);
            border-left: 3px solid var(--accent-blue);
            font-weight: 600;
        }

        /* --- MAIN CONTENT --- */
        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
            padding: 40px;
        }

        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .page-title h1 {
            font-size: 1.8rem;
            font-weight: 600;
        }

        /* --- TABLE STYLE --- */
        .table-container {
            background-color: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th {
            background-color: var(--hover-bg);
            padding: 15px 20px;
            font-size: 0.85rem;
            color: var(--text-dim);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            padding: 15px 20px;
            border-bottom: 1px solid var(--border-color);
            font-size: 0.95rem;
        }

        tr:last-child td { border-bottom: none; }
        
        tr:hover td {
            background-color: rgba(255,255,255,0.02);
        }

        .moyenne-val {
            font-weight: 700;
            color: var(--accent-blue);
        }

        /* --- MODAL STYLE (si besoin) --- */
        .form-container {
            display: none;
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.7);
            backdrop-filter: blur(4px);
            justify-content: center; align-items: center;
            z-index: 1000;
        }

        .form-box {
            background: var(--card-bg);
            padding: 30px;
            border-radius: 16px;
            width: 500px;
            border: 1px solid var(--border-color);
        }

        .form-box h1 { margin-bottom: 20px; font-size: 1.4rem; }

        .space { display: flex; gap: 10px; margin-bottom: 15px; }

        input {
            width: 100%; padding: 10px;
            background: var(--bg-deep); border: 1px solid var(--border-color);
            border-radius: 6px; color: white; outline: none;
        }

        button[type="submit"] { background: var(--accent-blue); color: white; border: none; padding: 10px 20px; border-radius: 6px; cursor: pointer; font-weight: bold; }
        .close-btn { background: transparent; color: var(--text-dim); border: 1px solid var(--border-color); padding: 10px; border-radius: 6px; cursor: pointer; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet"> Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSeance"> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">Groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">Inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">Salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">Relevé de note</a></li>
            <li class="active">Moyenne des Etudiants</li>
            <li><a href="${pageContext.request.contextPath}/ServletCour">Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>        
        </ul>
    </aside> 

    <main class="main-content">
        <div class="header-actions">
            <div class="page-title">
                <h1>Moyenne des Étudiants</h1>
            </div>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>NOM</th>
                        <th>PRENOM</th>
                        <th>MOYENNE GÉNÉRALE</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<MoyenneEtudiant> liste = (List<MoyenneEtudiant>) request.getAttribute("moyennes");
                    if(liste != null && !liste.isEmpty()){
                        for(MoyenneEtudiant e : liste){
                    %>
                    <tr>
                        <td><strong><%= e.getNom().toUpperCase()%></strong></td>
                        <td><%= e.getPrenom().toUpperCase() %></td>
                        <td class="moyenne-val"><%= e.getMoyenne() %></td>
                    </tr>
                    <% 
                        }
                    } else { 
                    %>
                    <tr>
                        <td colspan="3" style="text-align:center; padding: 30px; color: var(--text-dim);">Aucun résultat trouvé</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- FORMULAIRE (caché par défaut) -->
    <div id="productForm" class="form-container">
        <div class="form-box">
            <h1>Ajouter un nouvel étudiant</h1>
            <form method="post" action="ServletStudent">
                <div class="space">
                    <input type="text" placeholder="nom" name="name" required/>
                    <input type="text" placeholder="prenom" name="prenom" required/>
                </div>
                <div class="space">
                    <input type="email" placeholder="email" name="email" required/>
                    <input type="text" placeholder="matricule" name="matricule" required/>
                </div>
                <div class="space">
                    <input type="text" placeholder="password" name="password" required/>
                    <input type="date" name="dateNaissance" required/>
                </div>
                <div class="space">
                    <input type="text" placeholder="filiere" name="filiere" required/>
                    <input type="text" placeholder="annee academique" name="anneeEtude" required/>
                </div>
                <div class="space" style="justify-content: flex-end;">
                    <button type="button" class="close-btn" onclick="toggleForm()">Fermer</button>
                    <button type="submit">VALIDER</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleForm() {
            let form = document.getElementById("productForm");
            form.style.display = (form.style.display === "flex") ? "none" : "flex";
        }
    </script>
</body>
</html>
