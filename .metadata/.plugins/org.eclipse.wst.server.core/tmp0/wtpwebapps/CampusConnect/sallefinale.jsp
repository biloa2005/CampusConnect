<%@ page language="java" contentType="text/html; charset=UTF-8"
     pageEncoding="UTF-8" import="java.util.*,com.school.model.Salle"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Salles</title>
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

        /* --- BUTTONS --- */
        .btn-new {
            background-color: var(--accent-blue);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: opacity 0.2s;
        }

        .btn-new:hover { opacity: 0.9; }

        .btn-delete {
            background: transparent;
            color: #f85149;
            border: 1px solid rgba(248, 81, 73, 0.4);
            padding: 5px 12px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.85rem;
            transition: 0.2s;
        }

        .btn-delete:hover { background: #f85149; color: white; }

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

        tr:hover td { background-color: rgba(255,255,255,0.02); }

        /* --- MODAL FORM --- */
        .form-overlay {
            display: none;
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.7);
            backdrop-filter: blur(4px);
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }

        .form-box {
            background: var(--card-bg);
            padding: 30px;
            border-radius: 16px;
            width: 400px;
            border: 1px solid var(--border-color);
        }

        .form-box h2 { margin-bottom: 20px; font-size: 1.4rem; }

        .form-group { margin-bottom: 15px; }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--text-dim);
            font-size: 0.9rem;
        }

        input, select {
            width: 100%;
            padding: 12px;
            background: var(--bg-deep);
            border: 1px solid var(--border-color);
            border-radius: 8px;
            color: white;
            outline: none;
        }

        input:focus, select:focus { border-color: var(--accent-blue); }

        .form-footer {
            margin-top: 25px;
            display: flex;
            gap: 10px;
        }

        .btn-submit { background: var(--accent-blue); color: white; flex: 2; border: none; padding: 12px; border-radius: 8px; cursor: pointer; font-weight: bold; }
        .btn-close { background: transparent; color: var(--text-dim); border: 1px solid var(--border-color); flex: 1; padding: 12px; border-radius: 8px; cursor: pointer; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSeance">Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">Groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">Inscription</a></li>
            <li class="active">Salle</li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">Relevé de notes</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour">Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>       
        </ul>
    </aside> 

    <main class="main-content">
        <div class="header-actions">
            <div class="page-title">
                <h1>Gestion des Salles</h1>
            </div>
            <button onclick="toggleForm()" class="btn-new">+ Ajouter une Salle</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Type Salle</th>
                        <th>Capacité</th>
                        <th>Nom Salle</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Salle> liste = (List<Salle>) request.getAttribute("salles");
                    if(liste != null && !liste.isEmpty()){
                        for(Salle e : liste){
                    %>
                    <tr>
                        <td><%= e.getIdSalle() %></td>
                        <td><%= e.getType() %></td>
                        <td><%= e.getCapacite() %></td>
                        <td><strong><%= e.getNomSalle() %></strong></td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/ServletSalle" style="display:inline;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= e.getIdSalle() %>">
                                <button type="submit" class="btn-delete">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="5" style="text-align:center; padding: 20px; color: var(--text-dim);">Aucune salle enregistrée</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- FORMULAIRE MODAL -->
    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Ajouter une Salle</h2>
            <form method="post" action="ServletSalle">
                <input type="hidden" name="action" value="add">
                
                <div class="form-group">
                    <label>Capacité</label>
                    <input type="text" placeholder="Capacité salle" required name="capaciter"/>
                </div>
                
                <div class="form-group">
                    <label>Nom</label>
                    <input type="text" placeholder="Nom salle" required name="nom"/>
                </div>

                <div class="form-group">
                    <label>Type de Salle</label>
                    <select name="type" required>
                        <option value="Amphi theatre">Amphi theatre</option>
                        <option value="Salle de tp">Salle de tp</option>
                        <option value="Salle classique">Salle classique</option>
                    </select>
                </div>

                <div class="form-footer">
                    <button type="submit" class="btn-submit">Valider</button>
                    <button type="button" class="btn-close" onclick="toggleForm()">Fermer</button>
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
