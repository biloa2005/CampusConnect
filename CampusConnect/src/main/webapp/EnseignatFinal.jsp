<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Enseignant"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Liste Enseignant</title>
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

        /* --- SIDEBAR (Identique) --- */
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

        /* --- CONTENT --- */
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding: 40px; }

        .header-actions {
            display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;
        }

        .btn-new {
            background-color: var(--accent-blue); color: white; border: none;
            padding: 10px 20px; border-radius: 8px; font-weight: 600; cursor: pointer;
        }

        /* --- TABLE --- */
        .table-container {
            background-color: var(--card-bg); border: 1px solid var(--border-color);
            border-radius: 12px; overflow-x: auto; box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }

        table { width: 100%; border-collapse: collapse; text-align: left; min-width: 1000px; }
        th {
            background-color: var(--hover-bg); padding: 15px;
            font-size: 0.75rem; color: var(--text-dim); text-transform: uppercase;
        }

        td { padding: 12px 15px; border-bottom: 1px solid var(--border-color); font-size: 0.85rem; }

        .badge-pass {
            background: rgba(47, 129, 247, 0.2); color: var(--accent-blue);
            padding: 4px 8px; border-radius: 6px; font-family: monospace;
        }

        .btn-delete {
            background: rgba(218, 54, 51, 0.1); color: var(--accent-red);
            border: 1px solid var(--accent-red); padding: 5px 12px;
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
            width: 550px; border: 1px solid var(--border-color);
        }

        .grid-form { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-top: 20px; }
        .form-group { margin-bottom: 15px; }
        .full-width { grid-column: span 2; }

        label { display: block; margin-bottom: 5px; color: var(--text-dim); font-size: 0.8rem; }
        input, select {
            width: 100%; padding: 10px; background: var(--bg-deep);
            border: 1px solid var(--border-color); border-radius: 6px; color: white;
        }

        .form-footer { margin-top: 20px; display: flex; gap: 10px; }
        .btn-submit { background: var(--accent-blue); color: white; border: none; flex: 2; padding: 12px; border-radius: 8px; cursor: pointer; font-weight: bold; }
        .btn-close { background: transparent; color: var(--text-dim); border: 1px solid var(--border-color); flex: 1; padding: 12px; border-radius: 8px; cursor: pointer; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet">Dashboard</a></li>
            <li class="active">Enseignant</li>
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
        <div class="header-actions">
            <h1>Gestion des Enseignants</h1>
            <button onclick="toggleForm()" class="btn-new">+ Ajouter un Enseignant</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Nom & Prénom</th>
                        <th>Département</th>
                        <th>Embauche</th>
                        <th>Email</th>
                        <th>Téléphone</th>
                        <th>Statut</th>
                        <th>Password</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Enseignant> liste = (List<Enseignant>) request.getAttribute("enseignants");
                    if(liste != null && !liste.isEmpty()){
                        for(Enseignant e : liste){
                    %>
                    <tr>
                        <td><strong><%= e.getNom().toUpperCase() %> <%= e.getPrenom() %></strong></td>
                        <td><%= e.getDepartement() %></td>
                        <td><%= e.getDateNaissance() %></td>
                        <td style="color: var(--text-dim)"><%= e.getEmail() %></td>
                        <td><%= e.getTelephone() %></td>
                        <td><%= e.getStatut() %></td>
                        <td><span class="badge-pass"><%= e.getPassword() %></span></td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/ServletEnseignant" style="display:inline;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= e.getId() %>">
                                <button type="submit" class="btn-delete" onclick="return confirm('Supprimer cet enseignant ?')">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="8" style="text-align:center; padding:30px;">Aucun enseignant trouvé</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- FORMULAIRE MODAL -->
    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Nouvel Enseignant</h2>
            <form method="post" action="ServletEnseignant">
                <input type="hidden" name="action" value="add">
                
                <div class="grid-form">
                    <div class="form-group">
                        <label>Nom</label>
                        <input type="text" name="name" required placeholder="Nom">
                    </div>
                    <div class="form-group">
                        <label>Prénom</label>
                        <input type="text" name="prenom" required placeholder="Prénom">
                    </div>
                    <div class="form-group">
                        <label>Email Professional</label>
                        <input type="email" name="email" required placeholder="email@campus.com">
                    </div>
                    <div class="form-group">
                        <label>Téléphone</label>
                        <input type="text" name="telephone" required placeholder="06XXXXXXXX">
                    </div>
                    <div class="form-group">
                        <label>Mot de passe</label>
                        <input type="text" name="password" required placeholder="SecretPass">
                    </div>
                    <div class="form-group">
                        <label>Date Embauche</label>
                        <input type="date" name="dateNaissance" required>
                    </div>
                    <div class="form-group">
                        <label>Département</label>
                        <input type="text" name="departement" required placeholder="Informatique">
                    </div>
                    <div class="form-group">
                        <label>Année Académique</label>
                        <input type="text" name="anneeEtude" required placeholder="2023-2024">
                    </div>
                    <div class="form-group full-width">
                        <label>Statut</label>
                        <select name="statut" required>
                            <option value="permanant">Permanent</option>
                            <option value="vacataire">Vacataire</option>
                        </select>
                    </div>
                </div>

                <div class="form-footer">
                    <button type="submit" class="btn-submit">Enregistrer</button>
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
        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) toggleForm();
        }
    </script>
</body>
</html>
