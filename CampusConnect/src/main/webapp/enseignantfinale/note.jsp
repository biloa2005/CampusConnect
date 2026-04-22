<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote,com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Gestion des Notes</title>
    <style>
        :root {
            --primary-violet: #6d28d9;
            --soft-violet: #f5f3ff;
            --border-gray: #e2e8f0;
            --text-dark: #1e293b;
            --text-light: #64748b;
            --white: #ffffff;
            --bg-page: #f8fafc;
        }

        * {
            margin: 0; padding: 0; box-sizing: border-box;
            font-family: 'Inter', -apple-system, sans-serif;
        }

        body {
            background-color: var(--bg-page);
            color: var(--text-dark);
            line-height: 1.5;
        }

        /* --- NAVIGATION --- */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 5%;
            background: var(--white);
            border-bottom: 1px solid var(--border-gray);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar h1 {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--primary-violet);
            letter-spacing: -0.5px;
        }

        .navbar ul {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        .navbar ul a {
            text-decoration: none;
            color: var(--text-light);
            font-size: 0.9rem;
            font-weight: 500;
            transition: color 0.2s;
        }

        .navbar ul a:hover, .navbar ul li.active a {
            color: var(--primary-violet);
        }

        .btn-logout {
            background: transparent;
            border: 1px solid var(--border-gray);
            padding: 0.5rem 1rem;
            border-radius: 6px;
            color: var(--text-light);
            cursor: pointer;
            font-size: 0.85rem;
        }

        /* --- CONTENT --- */
        .container {
            max-width: 1100px;
            margin: 3rem auto;
            padding: 0 20px;
        }

        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }

        .btn-add {
            background-color: var(--primary-violet);
            color: var(--white);
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: opacity 0.2s;
        }

        /* --- TABLE STYLE --- */
        .table-card {
            background: var(--white);
            border: 1px solid var(--border-gray);
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 1px 3px rgba(0,0,0,0.05);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th {
            background: var(--bg-page);
            padding: 1rem;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-light);
            border-bottom: 1px solid var(--border-gray);
        }

        td {
            padding: 1rem;
            font-size: 0.9rem;
            border-bottom: 1px solid var(--border-gray);
        }

        tr:hover td {
            background-color: var(--soft-violet);
        }

        .note-badge {
            font-weight: 700;
            color: var(--primary-violet);
        }

        /* --- MODAL FORM --- */
        .form-overlay {
            display: none;
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(30, 41, 59, 0.5);
            justify-content: center;
            align-items: center;
            z-index: 2000;
        }

        .form-box {
            background: var(--white);
            padding: 2.5rem;
            border-radius: 12px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1);
        }

        .form-box h2 {
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
            font-weight: 700;
        }

        .form-group {
            margin-bottom: 1.25rem;
        }

        .form-group label {
            display: block;
            font-size: 0.85rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: var(--text-light);
        }

        input, select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid var(--border-gray);
            border-radius: 6px;
            font-size: 0.9rem;
            outline: none;
        }

        input:focus, select:focus {
            border-color: var(--primary-violet);
        }

        .modal-footer {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .btn-submit {
            background: var(--primary-violet);
            color: white;
            border: none;
            flex: 2;
            padding: 0.75rem;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-cancel {
            background: var(--bg-page);
            color: var(--text-light);
            border: 1px solid var(--border-gray);
            flex: 1;
            padding: 0.75rem;
            border-radius: 6px;
            cursor: pointer;
        }

    </style>
</head>
<body>

    <nav class="navbar">
        <h1>CAMPUSCONNECT</h1>
        <ul>
            <li><a href="enseignantfinale/accueil.jsp">Accueil</a></li>
            <li><a href="${pageContext.request.contextPath}/ProgrammeSeance">Séance</a></li>
            <li class="active"><a href="#">Note</a></li>
            <li><a href="${pageContext.request.contextPath}/MoyenneEns">Moyenne Étudiant</a></li>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </nav>

    <div class="container">
        <div class="header-actions">
            <h2>Gestion des évaluations</h2>
            <button onclick="toggleForm()" class="btn-add">Ajouter une Note</button>
        </div>

        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Cours</th>
                        <th>Groupe</th>
                        <th>Notes enregistrées</th>
                        <th>Moyenne Finale</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<ReleverNote> lister = (List<ReleverNote>) request.getAttribute("relever");
                    if(lister != null && !lister.isEmpty()){
                        for(ReleverNote e : lister){
                    %>
                    <tr>
                        <td><%= e.getNom()%></td>
                        <td><%= e.getPrenom() %></td>
                        <td><%= e.getCour().toUpperCase() %></td>
                        <td><%= e.getGroupe().toUpperCase() %></td>
                        <td class="note-badge"><%= e.getAllNote()%></td>
                        <td><strong><%= e.getMoyenne() %></strong></td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="6" style="text-align: center; color: var(--text-light); padding: 3rem;">Aucun relevé disponible</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- MODAL FORM -->
    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Nouvelle Note</h2>
            <form method="post" action="NoteEns">
                <div class="form-group">
                    <label>Note /20</label>
                    <input type="text" required name="note" placeholder="00.00"/>
                </div>
                <div class="form-group">
                    <label>Coefficient</label>
                    <input type="text" required name="coef" placeholder="1"/>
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

                <div class="modal-footer">
                    <button type="submit" class="btn-submit">Enregistrer</button>
                    <button type="button" class="btn-cancel" onclick="toggleForm()">Annuler</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleForm() {
            const form = document.getElementById("productForm");
            form.style.display = (form.style.display === "flex") ? "none" : "flex";
        }
        
        // Fermer au clic extérieur
        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) {
                toggleForm();
            }
        }
    </script>
</body>
</html>
