<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Liste Étudiants</title>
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

        /* --- TABLE STYLE --- */
        .table-container {
            background-color: var(--card-bg); border: 1px solid var(--border-color);
            border-radius: 12px; overflow-x: auto; box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }

        table { width: 100%; border-collapse: collapse; text-align: left; min-width: 1100px; }
        th {
            background-color: var(--hover-bg); padding: 15px;
            font-size: 0.75rem; color: var(--text-dim); text-transform: uppercase; letter-spacing: 0.5px;
        }

        td { padding: 12px 15px; border-bottom: 1px solid var(--border-color); font-size: 0.85rem; }

        .badge-pass {
            background: rgba(47, 129, 247, 0.15); color: var(--accent-blue);
            padding: 4px 10px; border-radius: 20px; font-family: monospace; font-size: 0.8rem;
        }

        .btn-delete {
            background: rgba(218, 54, 51, 0.1); color: var(--accent-red);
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
            width: 550px; border: 1px solid var(--border-color);
        }

        .form-box h2 { margin-bottom: 20px; font-size: 1.4rem; color: var(--text-main); }

        .grid-form { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .form-group { margin-bottom: 10px; }
        
        label { display: block; margin-bottom: 5px; color: var(--text-dim); font-size: 0.8rem; }
        input {
            width: 100%; padding: 10px; background: var(--bg-deep);
            border: 1px solid var(--border-color); border-radius: 6px; color: white; outline: none;
        }

        input:focus { border-color: var(--accent-blue); }

        .form-footer { margin-top: 25px; display: flex; gap: 10px; }
        .btn-submit { background: var(--accent-blue); color: white; border: none; flex: 2; padding: 12px; border-radius: 8px; cursor: pointer; font-weight: bold; }
        .btn-close { background: transparent; color: var(--text-dim); border: 1px solid var(--border-color); flex: 1; padding: 12px; border-radius: 8px; cursor: pointer; }

        .hidden { display: none; }

    </style>
</head>
<body>

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li class="active">Etudiant</li>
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

    <!-- MAIN CONTENT -->
    <main class="main-content">
        <div class="header-actions">
            <h1>Liste des Étudiants</h1>
            <button onclick="toggleForm()" class="btn-new">+ Ajouter un Étudiant</button>
        </div>

        <div class="table-container" id="monContenu">
            <table>
                <thead>
                    <tr>
                        <th>Nom & Prénom</th>
                        <th>Matricule</th>
                        <th>Filière</th>
                        <th>Naissance</th>
                        <th>Email</th>
                        <th>Année</th>
                        <th>Statut</th>
                        <th>Password</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Etudiant> liste = (List<Etudiant>) request.getAttribute("etudiants");
                    if(liste != null && !liste.isEmpty()){
                        for(Etudiant e : liste){
                    %>
                    <tr>
                        <td><strong><%= e.getNom() %> <%= e.getPrenom() %></strong></td>
                        <td style="color: var(--accent-blue); font-weight: 500;"><%= e.getMatricule() %></td>
                        <td><%= e.getFiliere() %></td>
                        <td><%= e.getDateNaissance() %></td>
                        <td style="color: var(--text-dim)"><%= e.getEmail() %></td>
                        <td><%= e.getAnneeEtude() %></td>
                        <td><%= e.getStatut() %></td>
                        <td><span class="badge-pass"><%= e.getPassword() %></span></td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/ServletStudent">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= e.getId() %>">
                                <button type="submit" class="btn-delete" onclick="return confirm('Supprimer cet étudiant ?')">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="9" style="text-align:center; padding:40px; color:var(--text-dim)">Aucun étudiant trouvé</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <!-- FORMULAIRE MODAL -->
    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Nouvel Étudiant</h2>
            <form method="post" action="ServletStudent">
                <input type="hidden" name="action" value="add">
                
                <div class="grid-form">
                    <div class="form-group">
                        <label>Nom</label>
                        <input type="text" name="name" required placeholder="Ex: Dupont">
                    </div>
                    <div class="form-group">
                        <label>Prénom</label>
                        <input type="text" name="prenom" required placeholder="Ex: Jean">
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" required placeholder="etudiant@ecole.com">
                    </div>
                    <div class="form-group">
                        <label>Matricule</label>
                        <input type="text" name="matricule" required placeholder="MAT-2024">
                    </div>
                    <div class="form-group">
                        <label>Mot de passe</label>
                        <input type="text" name="password" required placeholder="********">
                    </div>
                    <div class="form-group">
                        <label>Date de Naissance</label>
                        <input type="date" name="dateNaissance" required>
                    </div>
                    <div class="form-group">
                        <label>Filière</label>
                        <input type="text" name="filiere" required placeholder="Informatique">
                    </div>
                    <div class="form-group">
                        <label>Année Académique</label>
                        <input type="text" name="anneeEtude" required placeholder="2023-2024">
                    </div>
                    <div class="form-group" style="grid-column: span 2;">
                        <label>Statut</label>
                        <input type="text" name="statut" placeholder="Ex: Actif / Boursier">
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

        // Fermeture si clic à l'extérieur de la box
        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) toggleForm();
        }
    </script>

</body>
</html>
