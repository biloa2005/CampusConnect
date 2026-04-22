<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Enseignant,com.school.model.Salle,com.school.model.Groupe,com.school.model.Seance"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Gestion des Séances</title>
    <style>
        :root {
            --bg-deep: #0d1117;
            --sidebar-bg: #161b22;
            --accent-blue: #2f81f7;
            --accent-red: #da3633;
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
        
        .time-badge {
            background: rgba(47, 129, 247, 0.1); color: var(--accent-blue);
            padding: 4px 8px; border-radius: 6px; font-weight: 500;
        }

        .btn-delete {
            background: transparent; color: var(--accent-red);
            border: 1px solid var(--accent-red); padding: 6px 12px;
            border-radius: 6px; cursor: pointer; transition: 0.2s;
        }

        .btn-delete:hover { background: var(--accent-red); color: white; }

        /* --- MODAL FORM --- */
        .form-overlay {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.75); backdrop-filter: blur(4px);
            justify-content: center; align-items: center; z-index: 1000;
        }

        .form-box {
            background: var(--card-bg); padding: 30px; border-radius: 16px;
            width: 500px; border: 1px solid var(--border-color);
        }

        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 8px; color: var(--text-dim); font-size: 0.85rem; }
        
        input, select {
            width: 100%; padding: 12px; background: var(--bg-deep);
            border: 1px solid var(--border-color); border-radius: 8px; color: white;
        }

        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }

        .form-footer { margin-top: 25px; display: flex; gap: 10px; }
        .btn-submit { background: var(--accent-blue); color: white; border: none; flex: 2; padding: 12px; border-radius: 8px; cursor: pointer; font-weight: bold; }
        .btn-close { background: transparent; color: var(--text-dim); border: 1px solid var(--border-color); flex: 1; padding: 12px; border-radius: 8px; cursor: pointer; }

        .msg-error { color: var(--accent-red); margin-top: 10px; font-size: 0.9rem; text-align: center; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li class="active">Seances</li>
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
        <div class="header-actions">
            <h1>Emploi du temps</h1>
            <button onclick="toggleForm()" class="btn-new">+ Nouvelle Séance</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Groupe</th>
                        <th>Enseignant</th>
                        <th>Salle</th>
                        <th>Date</th>
                        <th>Horaires</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Seance> listeS = (List<Seance>) request.getAttribute("seances");
                    if(listeS != null && !listeS.isEmpty()){
                        for(Seance e : listeS){
                    %>
                    <tr>
                        <td><strong><%= e.getNomGroupe() %></strong></td>
                        <td><%= e.getNomProf().toUpperCase() %></td>
                        <td><span style="color: var(--text-dim)">[Salle]</span> <%= e.getNomSalle() %></td>
                        <td><%= e.getDate() %></td>
                        <td>
                            <span class="time-badge"><%= e.getHeureDebut() %></span> 
                            à 
                            <span class="time-badge"><%= e.getHeureFin() %></span>
                        </td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/ServletSeance">
                                <input type="hidden" name="actio" value="delete">
                                <input type="hidden" name="id" value="<%= e.getId() %>">
                                <button type="submit" class="btn-delete" onclick="return confirm('Annuler cette séance ?')">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="6" style="text-align:center; padding:40px; color:var(--text-dim)">Aucune séance programmée</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- FORMULAIRE MODAL -->
    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Programmer une séance</h2>
            <form method="post" action="${pageContext.request.contextPath}/ServletSeance">
                <input type="hidden" name="actio" value="ajout">
                
                <div class="form-group">
                    <label>Date de la séance</label>
                    <input type="date" name="date" required>
                </div>

                <div class="grid-2">
                    <div class="form-group">
                        <label>Heure Début</label>
                        <input type="time" name="hDebut" required>
                    </div>
                    <div class="form-group">
                        <label>Heure Fin</label>
                        <input type="time" name="hFin" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Salle de classe</label>
                    <select name="idSalle" required>
                        <%
                        List<Salle> liste = (List<Salle>) request.getAttribute("salles");
                        if(liste != null){
                            for(Salle e : liste){
                        %>
                        <option value="<%=e.getIdSalle() %>"><%=e.getType() %> (Capacité: <%=e.getCapacite() %>)</option>
                        <% } } %>
                    </select> 
                </div>

                <div class="form-group">
                    <label>Groupe d'étudiants</label>
                    <select name="idGroupe" required>
                        <%
                        List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");
                        if(listeG != null){
                            for(Groupe c : listeG){
                        %>
                        <option value="<%=c.getIdGroupe() %>"><%=c.getNom() %> (Max: <%=c.getCapaciteMax() %>)</option>
                        <% } } %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Enseignant</label>
                    <select name="idProf" required>
                        <%
                        List<Enseignant> listee = (List<Enseignant>) request.getAttribute("enseignants");
                        if(listee != null){
                            for(Enseignant f : listee){
                        %>
                        <option value="<%=f.getId() %>"><%=f.getNom() %> <%=f.getPrenom() %></option>
                        <% } } %>
                    </select>
                </div>

                <div class="form-footer">
                    <button type="submit" class="btn-submit">Valider la séance</button>
                    <button type="button" class="btn-close" onclick="toggleForm()">Annuler</button>
                </div>
                <p class="msg-error">${message}</p>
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
