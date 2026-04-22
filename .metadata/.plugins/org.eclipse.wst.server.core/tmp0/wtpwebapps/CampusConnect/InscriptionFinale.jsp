<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Cour,com.school.model.Groupe,com.school.model.Inscription"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Inscriptions</title>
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

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', sans-serif; }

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

        .header-actions {
            display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;
        }

        .btn-new {
            background-color: var(--accent-blue); color: white; border: none;
            padding: 10px 20px; border-radius: 8px; font-weight: 600; cursor: pointer;
        }

        /* --- TABLE STYLE --- */
        .table-container {
            background-color: var(--card-bg); border: 1px solid var(--border-color);
            border-radius: 12px; overflow: hidden; box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }

        table { width: 100%; border-collapse: collapse; text-align: left; }
        th {
            background-color: var(--hover-bg); padding: 15px;
            font-size: 0.75rem; color: var(--text-dim); text-transform: uppercase;
        }

        td { padding: 15px; border-bottom: 1px solid var(--border-color); font-size: 0.9rem; }
        
        .date-badge {
            color: var(--accent-blue);
            font-weight: 500;
            background: rgba(47, 129, 247, 0.1);
            padding: 4px 8px;
            border-radius: 6px;
        }

        /* --- MODAL FORM --- */
        .form-overlay {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.75); backdrop-filter: blur(4px);
            justify-content: center; align-items: center; z-index: 1000;
        }

        .form-box {
            background: var(--card-bg); padding: 30px; border-radius: 16px;
            width: 450px; border: 1px solid var(--border-color);
        }

        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; color: var(--text-dim); font-size: 0.85rem; }
        
        input, select {
            width: 100%; padding: 12px; background: var(--bg-deep);
            border: 1px solid var(--border-color); border-radius: 8px; color: white;
        }

        .form-footer { margin-top: 25px; display: flex; gap: 10px; }
        .btn-submit { background: var(--accent-blue); color: white; border: none; flex: 2; padding: 12px; border-radius: 8px; cursor: pointer; font-weight: bold; }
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
            <li class="active">Inscription</li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">Salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">Relevé de notes</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour">Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>       
        </ul>
    </aside> 

    <main class="main-content">
        <div class="header-actions">
            <h1>Registre des Inscriptions</h1>
            <button onclick="toggleForm()" class="btn-new">+ Inscrire un élève</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Groupe Affecté</th>
                        <th>Date d'Inscription</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Inscription> listeI = (List<Inscription>) request.getAttribute("inscrits");
                    if(listeI != null && !listeI.isEmpty()){
                        for(Inscription e : listeI){
                    %>
                    <tr>
                        <td><strong><%= e.getNom()%></strong></td>
                        <td><%= e.getPrenom() %></td>
                        <td><span style="color: var(--text-dim)">#</span> <%= e.getNomGroupe() %></td>
                        <td><span class="date-badge"><%= e.getDateInscription() %></span></td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="4" style="text-align:center; padding:40px; color:var(--text-dim)">Aucune inscription trouvée</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- FORMULAIRE MODAL -->
    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2 style="margin-bottom: 20px;">Nouvelle Inscription</h2>
            <form method="post" action="ServletInscription">
                <div class="form-group">
                    <label>Date d'inscription</label>
                    <input type="date" required name="date"/>
                </div>

                <div class="form-group">
                    <label>Sélectionner l'étudiant</label>
                    <select name="idEtudiant" required>
                        <%
                        List<Etudiant> liste = (List<Etudiant>) request.getAttribute("etudiants");
                        if(liste != null){
                            for(Etudiant e : liste){
                        %>
                        <option value="<%=e.getId() %>"><%=e.getNom() %> <%=e.getPrenom() %></option>
                        <% } } %>
                    </select> 
                </div>

                <div class="form-group">
                    <label>Assigner à un Groupe</label>
                    <select name="id" required>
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
                    <button type="submit" class="btn-submit">Valider l'inscription</button>
                    <button type="button" class="btn-close" onclick="toggleForm()">Fermer</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleForm() {
            const form = document.getElementById("productForm");
            form.style.display = (form.style.display === "flex") ? "none" : "flex";
        }
        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) toggleForm();
        }
    </script>
</body>
</html>
