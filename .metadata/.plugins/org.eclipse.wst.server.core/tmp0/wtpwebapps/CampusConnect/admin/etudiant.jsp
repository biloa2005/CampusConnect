<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Liste Étudiants</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --pinterest-red: #e60023;
            --deep-black: #111111;
            --soft-white: #ffffff;
            --off-white: #f0f0f0;
            --gray-text: #5f5f5f;
            --border-light: #efefef;
            --shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }

        body { background-color: var(--soft-white); color: var(--deep-black); display: flex; }

        /* --- SIDEBAR --- */
        .sidebar {
            width: 280px; background-color: var(--soft-white); height: 100vh;
            position: fixed; padding: 20px; border-right: 1px solid var(--border-light);
        }

        .logo { padding: 10px 15px 30px; font-size: 1.6rem; font-weight: 700; color: var(--pinterest-red); display: flex; align-items: center; gap: 10px; }

        .sidebar ul { list-style: none; }
        .sidebar ul li a, .sidebar ul li.active {
            padding: 12px 18px; display: flex; align-items: center; gap: 15px;
            text-decoration: none; color: var(--deep-black); font-size: 1rem;
            font-weight: 600; border-radius: 12px; transition: 0.3s;
        }

        .sidebar ul li a:hover { background-color: var(--off-white); }
        .sidebar ul li.active { background-color: var(--deep-black); color: var(--soft-white); }
        .sidebar ul li a i { width: 25px; text-align: center; }

        /* --- MAIN CONTENT --- */
        .main-content { margin-left: 280px; width: calc(100% - 280px); padding: 40px; }

        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .top-bar h1 { font-size: 2rem; font-weight: 700; letter-spacing: -1px; }

        .btn-add {
            background-color: var(--pinterest-red); color: white; border: none;
            padding: 12px 24px; border-radius: 25px; font-weight: 700; cursor: pointer;
            transition: transform 0.2s; display: flex; align-items: center; gap: 8px;
        }
        .btn-add:hover { transform: scale(1.05); background-color: #ad001a; }

        /* --- TABLE STYLE --- */
        .table-container {
            background: white; border-radius: 24px; padding: 20px;
            box-shadow: var(--shadow); border: 1px solid var(--border-light);
        }

        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 15px; font-size: 0.8rem; color: var(--gray-text); border-bottom: 1px solid var(--border-light); text-transform: uppercase; }
        td { padding: 15px; border-bottom: 1px solid var(--border-light); font-size: 0.95rem; font-weight: 500; }

        .badge-pw { background: var(--off-white); padding: 5px 12px; border-radius: 15px; font-family: monospace; font-size: 0.85rem; }
        .badge-matricule { color: var(--pinterest-red); font-weight: 700; font-size: 0.85rem; }

        .btn-delete {
            background: transparent; color: var(--pinterest-red); border: 1px solid var(--pinterest-red);
            padding: 6px 15px; border-radius: 20px; font-weight: 700; cursor: pointer; transition: 0.2s;
        }
        .btn-delete:hover { background: var(--pinterest-red); color: white; }

        /* --- MODAL FORM --- */
        .form-overlay {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center;
        }
        .form-box {
            background: white; width: 550px; padding: 35px; border-radius: 32px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        .form-box h2 { margin-bottom: 25px; font-weight: 700; text-align: center; font-size: 1.5rem; }

        .input-group { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 15px; }
        input {
            width: 100%; padding: 12px 18px; border-radius: 15px;
            border: 2px solid var(--border-light); outline: none; transition: 0.3s;
        }
        input:focus { border-color: var(--pinterest-red); }

        .form-actions { display: flex; gap: 10px; margin-top: 25px; }
        .btn-save { flex: 2; background: var(--pinterest-red); color: white; border: none; padding: 15px; border-radius: 25px; font-weight: 700; cursor: pointer; }
        .btn-close { flex: 1; background: var(--off-white); border: none; padding: 15px; border-radius: 25px; font-weight: 700; cursor: pointer; }

        .hidden { display: none; }
    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="logo"><i class="fab fa-pinterest"></i> CampusConnect</div>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet"><i class="fas fa-th-large"></i> Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant"><i class="fas fa-chalkboard-teacher"></i> Enseignant</a></li>
            <li class="active"><i class="fas fa-user-graduate"></i> Etudiant</li>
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
        <div class="top-bar">
            <h1>Communauté Étudiante</h1>
            <button onclick="toggleForm()" class="btn-add"><i class="fas fa-user-plus"></i> Ajouter un Étudiant</button>
        </div>

        <div class="table-container" id="monContenu">
            <table>
                <thead>
                    <tr>
                        <th>Nom & Prénom</th>
                        <th>Matricule</th>
                        <th>Cursus</th>
                        <th>Contact</th>
                        <th>Statut</th>
                        <th>Accès</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Etudiant> liste = (List<Etudiant>) request.getAttribute("etudiants");
                    if(liste != null && !liste.isEmpty()){
                        for(Etudiant e : liste){
                    %>
                    <tr>
                        <td>
                            <div style="font-weight: 700;"><%= e.getNom() %></div>
                            <div style="color: var(--gray-text); font-size: 0.85rem;"><%= e.getPrenom() %></div>
                        </td>
                        <td><span class="badge-matricule"><%= e.getMatricule() %></span></td>
                        <td>
                            <div style="font-weight: 600;"><%= e.getFiliere() %></div>
                            <div style="color: var(--gray-text); font-size: 0.8rem;"><%= e.getAnneeEtude() %></div>
                        </td>
                        <td>
                            <div style="font-size: 0.85rem;"><i class="fas fa-envelope"></i> <%= e.getEmail() %></div>
                            <div style="font-size: 0.85rem; color: var(--gray-text);"><%= e.getDateNaissance() %></div>
                        </td>
                        <td><span style="font-weight: 700; font-size: 0.8rem; text-transform: uppercase;"><%= e.getStatut() %></span></td>
                        <td><span class="badge-pw"><%= e.getPassword() %></span></td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/ServletStudent">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= e.getId() %>">
                                <button type="submit" class="btn-delete"><i class="fas fa-trash-alt"></i></button>
                            </form>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="7" style="text-align: center; padding: 40px; color: var(--gray-text);">Aucun étudiant trouvé</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Nouvel Étudiant</h2>
            <form method="post" action="ServletStudent">
                <input type="hidden" name="action" value="add">
                
                <div class="input-group">
                    <input type="text" placeholder="Nom" name="name" required>
                    <input type="text" placeholder="Prénom" name="prenom" required>
                </div>

                <div class="input-group">
                    <input type="email" placeholder="Email institutionnel" name="email" required>
                    <input type="text" placeholder="Matricule" name="matricule" required>
                </div>

                <div class="input-group">
                    <input type="text" placeholder="Mot de passe" name="password" required>
                    <input type="date" name="dateNaissance" required title="Date de naissance">
                </div>

                <div class="input-group">
                    <input type="text" placeholder="Filière" name="filiere" required>
                    <input type="text" placeholder="Année d'étude" name="anneeEtude" required>
                </div>

                <input type="text" placeholder="Statut (ex: Actif)" name="statut" style="margin-bottom: 10px;">

                <div class="form-actions">
                    <button type="submit" class="btn-save">VALIDER L'INSCRIPTION</button>
                    <button type="button" class="btn-close" onclick="toggleForm()">ANNULER</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleForm() {
            const form = document.getElementById("productForm");
            form.style.display = (form.style.display === "flex") ? "none" : "flex";
        }

        // Garder votre logique de bouton si nécessaire (ID monBouton non présent dans le HTML original mais logique conservée)
        const bouton = document.getElementById('monBouton');
        const contenu = document.getElementById('monContenu');
        if(bouton && contenu) {
            bouton.addEventListener('click', () => {
                contenu.classList.toggle('hidden');
                bouton.textContent = contenu.classList.contains('hidden') ? "Afficher la liste" : "Masquer la liste";
            });
        }
    </script>

</body>
</html>