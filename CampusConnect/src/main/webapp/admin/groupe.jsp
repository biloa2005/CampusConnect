<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Cour,com.school.model.Enseignant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Groupes Pinterest Style</title>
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

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }

        body { background-color: var(--soft-white); color: var(--deep-black); display: flex; }

        /* --- SIDEBAR --- */
        .sidebar {
            width: 280px; background-color: var(--soft-white); height: 100vh;
            position: fixed; padding: 20px; border-right: 1px solid var(--border-light);
            z-index: 100;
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
        .btn-add:hover { transform: scale(1.05); }

        /* --- TABLE STYLE --- */
        .table-container {
            background: white; border-radius: 24px; padding: 20px;
            box-shadow: var(--shadow); border: 1px solid var(--border-light);
        }

        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 15px; font-size: 0.8rem; color: var(--gray-text); border-bottom: 1px solid var(--border-light); text-transform: uppercase; }
        td { padding: 20px 15px; border-bottom: 1px solid var(--border-light); font-size: 0.95rem; font-weight: 500; }

        .cap-badge {
            background: var(--off-white); color: var(--deep-black);
            padding: 6px 14px; border-radius: 20px; font-size: 0.85rem; font-weight: 700;
            display: inline-flex; align-items: center; gap: 5px;
        }

        /* --- MODAL FORM --- */
        .form-overlay {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.6); backdrop-filter: blur(5px);
            z-index: 1000; justify-content: center; align-items: center;
        }
        .form-box {
            background: white; width: 500px; padding: 40px; border-radius: 32px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        .form-box h2 { margin-bottom: 25px; font-weight: 700; text-align: center; font-size: 1.6rem; }

        .grid-form { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .full-width { grid-column: span 2; }

        label { display: block; margin-bottom: 8px; font-weight: 600; font-size: 0.9rem; margin-left: 5px; }
        input, select {
            width: 100%; padding: 12px 18px; border-radius: 15px;
            border: 2px solid var(--border-light); outline: none; transition: 0.3s;
            background-color: var(--soft-white); font-size: 0.95rem;
        }
        input:focus, select:focus { border-color: var(--pinterest-red); }

        .form-footer { margin-top: 30px; display: flex; gap: 12px; }
        .btn-submit { flex: 2; background: var(--pinterest-red); color: white; border: none; padding: 15px; border-radius: 25px; font-weight: 700; cursor: pointer; transition: 0.2s; }
        .btn-submit:hover { opacity: 0.9; }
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
            <li class="active"><i class="fas fa-users"></i> Groupe</li>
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
            <h1>Gestion des Groupes</h1>
            <button onclick="toggleForm()" class="btn-add"><i class="fas fa-plus-circle"></i> Nouveau Groupe</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Identité du Groupe</th>
                        <th>Cours associé</th>
                        <th>Capacité</th>
                        <th>Responsable</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");
                    if(listeG != null && !listeG.isEmpty()){
                        for(Groupe e : listeG){
                    %>
                    <tr>
                        <td>
                            <div style="font-weight: 700; color: var(--pinterest-red);"><%= e.getNom()%></div>
                        </td>
                        <td>
                            <div style="display: flex; align-items: center; gap: 8px;">
                                <i class="fas fa-book-open" style="color: var(--gray-text); font-size: 0.8rem;"></i>
                                <%= e.getNomCour() %>
                            </div>
                        </td>
                        <td>
                            <span class="cap-badge"><i class="fas fa-user-friends"></i> <%= e.getCapaciteMax() %> places</span>
                        </td>
                        <td>
                            <div style="font-weight: 600;"><i class="fas fa-user-tie" style="margin-right: 8px; color: var(--gray-text);"></i><%= e.getNomResponsable() %></div>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="4" style="text-align:center; padding:50px; color:var(--gray-text)"><i class="fas fa-folder-open" style="display:block; font-size: 2rem; margin-bottom: 10px;"></i> Aucun groupe trouvé</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <div id="productForm" class="form-overlay">
        <div class="form-box">
            <h2>Nouveau Groupe</h2>
            <form method="post" action="ServletGroupe">
                <div class="grid-form">
                    <div class="full-width">
                        <label>Nom du groupe</label>
                        <input type="text" placeholder="Ex: Master 1 - IA" name="nom" required>
                    </div>
                    
                    <div>
                        <label>Capacité</label>
                        <input type="text" placeholder="Ex: 30" name="capacite" required>
                    </div>

                    <div>
                        <label>Code</label>
                        <input type="text" placeholder="Ex: 1001" name="codeG" required>
                    </div>
                    
                    <div class="full-width">
                        <label>Cours</label>
                        <select name="cour" required>
                            <%
                            List<Cour> liste = (List<Cour>) request.getAttribute("cours");
                            if(liste != null){
                                for(Cour e : liste){
                            %>
                            <option value="<%=e.getCode() %>"><%=e.getIntituler() %></option>
                            <% } } %>
                        </select> 
                    </div>

                    <div class="full-width">
                        <label>Enseignant Responsable</label>
                        <select name="responsable" required>
                            <%
                            List<Enseignant> listee = (List<Enseignant>) request.getAttribute("enseignants");
                            if(listee != null){
                                for(Enseignant e : listee){
                            %>
                            <option value="<%=e.getId() %>"><%=e.getNom() %></option>
                            <% } } %>
                        </select> 
                    </div>
                </div>

                <div style="color: var(--pinterest-red); font-weight: 600; text-align: center; margin-top: 15px;">${message}</div>

                <div class="form-footer">
                    <button type="submit" class="btn-submit">CRÉER MAINTENANT</button>
                    <button type="button" class="btn-close" onclick="toggleForm()">FERMER</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleForm() {
            const modal = document.getElementById("productForm");
            modal.style.display = (modal.style.display === "flex") ? "none" : "flex";
        }
        
        // Fermer la modal si on clique à l'extérieur de la boîte
        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) toggleForm();
        }
    </script>
</body>
</html>