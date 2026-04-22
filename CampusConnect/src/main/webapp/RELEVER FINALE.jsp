<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote,com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Relevé de Notes</title>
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

        .btn-new:hover {
            opacity: 0.9;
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

        .form-box h2 {
            margin-bottom: 20px;
            font-size: 1.4rem;
        }

        .form-group {
            margin-bottom: 15px;
        }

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

        input:focus, select:focus {
            border-color: var(--accent-blue);
        }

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

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSeance">Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">Groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">Inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">Salle</a></li>
            <li class="active">Relevé de Notes</li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour">Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>       
        </ul>
    </aside> 

    <!-- MAIN CONTENT -->
    <main class="main-content">
        <div class="header-actions">
            <div class="page-title">
                <h1>Relevé de notes</h1>
            </div>
            <button onclick="toggleForm()" class="btn-new">+ Ajouter une Note</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Cours</th>
                        <th>Groupe</th>
                        <th>Notes</th>
                        <th>Moyenne</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<ReleverNote> lister = (List<ReleverNote>) request.getAttribute("relever");
                    if(lister != null && !lister.isEmpty()){
                        for(ReleverNote e : lister){
                    %>
                    <tr>
                        <td><strong><%= e.getNom()%></strong></td>
                        <td><%= e.getPrenom() %></td>
                        <td><%= e.getCour().toUpperCase() %></td>
                        <td><%= e.getGroupe().toUpperCase() %></td>
                        <td style="color: var(--accent-blue)"><%= e.getAllNote()%></td>
                        <td><strong><%= e.getMoyenne() %></strong></td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="6" style="text-align: center; color: var(--text-dim); padding: 40px;">Aucun relevé trouvé</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- FORMULAIRE MODAL -->
    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Nouvelle Note</h2>
            <form method="post" action="ServletNote">
                <div class="form-group">
                    <label>Note /20</label>
                    <input type="text" required placeholder="Ex: 15.5" name="note"/>
                </div>
                
                <div class="form-group">
                    <label>Coefficient</label>
                    <input type="text" required placeholder="Ex: 2" name="coef"/>
                </div>

                <div class="form-group">
                    <label>Étudiant</label>
                    <select name="idEtudiant">
                        <%
                        List<Etudiant> liste = (List<Etudiant>) request.getAttribute("etudiants");
                        if(liste != null){
                            for(Etudiant e : liste){
                        %>
                        <option value="<%=e.getId() %>"><%=e.getNom() %></option>
                        <% } } %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Groupe</label>
                    <select name="idgroupe">
                        <%
                        List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");
                        if(listeG != null){
                            for(Groupe c : listeG){
                        %>
                        <option value="<%=c.getIdGroupe() %>"><%=c.getNom() %></option>
                        <% } } %>
                    </select>
                </div>

                <div class="form-footer">
                    <button type="submit" class="btn-submit">Valider</button>
                    <button type="button" class="btn-close" onclick="toggleForm()">Annuler</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleForm() {
            const form = document.getElementById("productForm");
            form.style.display = (form.style.display === "flex") ? "none" : "flex";
        }

        // Fermer la modal si on clique en dehors
        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) {
                toggleForm();
            }
        }
    </script>
</body>
</html>
