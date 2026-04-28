<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Salle"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Gestion des Salles</title>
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
        .sidebar ul li a, .sidebar ul li.active-link {
            padding: 12px 18px; display: flex; align-items: center; gap: 15px;
            text-decoration: none; color: var(--deep-black); font-size: 1rem;
            font-weight: 600; border-radius: 12px; transition: 0.3s;
        }

        .sidebar ul li a:hover { background-color: var(--off-white); }
        .sidebar ul li.active-link { background-color: var(--deep-black); color: var(--soft-white); }
        .sidebar ul li a i, .sidebar ul li.active-link i { width: 25px; text-align: center; }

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

        .badge-type { background: var(--off-white); padding: 5px 12px; border-radius: 15px; font-size: 0.85rem; font-weight: 700; color: var(--deep-black); }
        .capacity-count { color: var(--pinterest-red); font-weight: 700; }

        .btn-delete {
            background: transparent; color: var(--pinterest-red); border: 1px solid var(--pinterest-red);
            padding: 6px 15px; border-radius: 20px; font-weight: 700; cursor: pointer; transition: 0.2s;
        }
        .btn-delete:hover { background: var(--pinterest-red); color: white; }

        /* --- MODAL FORM --- */
        .form-overlay {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center;
            backdrop-filter: blur(3px);
        }
        .form-box {
            background: white; width: 450px; padding: 35px; border-radius: 32px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        .form-box h2 { margin-bottom: 25px; font-weight: 700; text-align: center; }

        .input-group { margin-bottom: 15px; }
        input, select {
            width: 100%; padding: 12px 18px; border-radius: 15px;
            border: 2px solid var(--border-light); outline: none; transition: 0.3s; font-size: 1rem;
        }
        input:focus, select:focus { border-color: var(--pinterest-red); }

        .form-actions { display: flex; gap: 10px; margin-top: 25px; }
        .btn-save { flex: 2; background: var(--pinterest-red); color: white; border: none; padding: 15px; border-radius: 25px; font-weight: 700; cursor: pointer; }
        .btn-close { flex: 1; background: var(--off-white); border: none; padding: 15px; border-radius: 25px; font-weight: 700; cursor: pointer; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="logo"><i class="fab fa-pinterest"></i> CampusConnect</div>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet"><i class="fas fa-th-large"></i> Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant"><i class="fas fa-chalkboard-teacher"></i> Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent"><i class="fas fa-user-graduate"></i> Etudiant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSeance"><i class="fas fa-calendar-alt"></i> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe"><i class="fas fa-users"></i> Groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription"><i class="fas fa-user-plus"></i> Inscription</a></li>
            <li class="active-link"><i class="fas fa-door-open"></i> Salle</li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote"><i class="fas fa-file-invoice"></i> Relevé</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant"><i class="fas fa-chart-line"></i> Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour"><i class="fas fa-book"></i> Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote"><i class="fas fa-pen-nib"></i> Note</a></li>
        </ul>
    </aside>

    <main class="main-content">
        <div class="top-bar">
            <h1>Gestion des Salles</h1>
            <button onclick="toggleForm()" class="btn-add"><i class="fas fa-plus"></i> Ajouter une Salle</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nom de la Salle</th>
                        <th>Type</th>
                        <th>Capacité</th>
                        <th style="text-align: center;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Salle> liste = (List<Salle>) request.getAttribute("salles");
                    if(liste != null && !liste.isEmpty()){
                        for(Salle e : liste){
                    %>
                    <tr>
                        <td style="color: var(--gray-text); font-family: monospace;">#<%= e.getIdSalle() %></td>
                        <td><div style="font-weight: 700;"><%= e.getNomSalle() %></div></td>
                        <td><span class="badge-type"><%= e.getType() %></span></td>
                        <td><span class="capacity-count"><%= e.getCapacite() %></span> <small>places</small></td>
                        <td style="text-align: center;">
                            <form method="post" action="${pageContext.request.contextPath}/ServletSalle">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= e.getIdSalle() %>">
                                <button type="submit" class="btn-delete"><i class="fas fa-trash-alt"></i> Supprimer</button>
                            </form>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="5" style="text-align: center; padding: 40px; color: var(--gray-text);">Aucune salle enregistrée</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Nouvelle Salle</h2>
            <form method="post" action="ServletSalle">
                <input type="hidden" name="action" value="add">
                
                <div class="input-group">
                    <input type="text" placeholder="Nom de la salle (ex: A102)" name="nom" required>
                </div>

                <div class="input-group">
                    <input type="number" placeholder="Capacité (nombre de places)" name="capaciter" required>
                </div>

                <div class="input-group">
                    <select name="type" required>
                        <option value="" disabled selected>Type de salle</option>
                        <option value="Amphi theatre">Amphi théâtre</option>
                        <option value="Salle de tp">Salle de TP</option>
                        <option value="Salle classique">Salle classique</option>
                    </select>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn-save">VALIDER</button>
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

        // Fermer le modal si on clique à côté de la boîte blanche
        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) toggleForm();
        }
    </script>

</body>
</html>