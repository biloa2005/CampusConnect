<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote,com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisie des Notes | CampusConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --pinterest-red: #e60023;
            --deep-black: #111111;
            --soft-white: #ffffff;
            --off-white: #f7f7f7;
            --gray-text: #5f5f5f;
            --border-light: #efefef;
            --shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif; }

        body { background-color: var(--soft-white); color: var(--deep-black); min-height: 100vh; }

        /* --- NAVBAR --- */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 50px;
            background: white;
            border-bottom: 1px solid var(--border-light);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .navbar h1 {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--pinterest-red);
            letter-spacing: -1px;
        }

        .navbar ul { display: flex; list-style: none; gap: 25px; }

        .navbar ul a {
            text-decoration: none;
            color: var(--deep-black);
            font-weight: 600;
            font-size: 0.95rem;
            padding: 8px 12px;
            border-radius: 8px;
            transition: 0.3s;
        }

        .navbar ul a:hover { background: var(--off-white); }
        .navbar ul a.active { color: var(--pinterest-red); }

        .btn-logout {
            color: var(--pinterest-red);
            background: transparent;
            border: 1px solid var(--pinterest-red);
            padding: 7px 18px;
            border-radius: 20px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-logout:hover { background: var(--pinterest-red); color: white; }

        /* --- CONTENT --- */
        .container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .header-actions h2 { font-size: 1.8rem; font-weight: 800; letter-spacing: -1px; }

        .btn-new {
            background-color: var(--pinterest-red);
            color: white; border: none;
            padding: 12px 24px; border-radius: 25px;
            font-weight: 700; cursor: pointer;
            transition: transform 0.2s;
            display: flex; align-items: center; gap: 8px;
        }

        .btn-new:hover { transform: scale(1.05); }

        /* --- TABLE STYLE --- */
        .table-card {
            background: white; border-radius: 24px; padding: 20px;
            box-shadow: var(--shadow); border: 1px solid var(--border-light);
        }

        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 15px; font-size: 0.8rem; color: var(--gray-text); text-transform: uppercase; border-bottom: 1px solid var(--border-light); }
        td { padding: 18px 15px; border-bottom: 1px solid var(--border-light); font-size: 0.95rem; font-weight: 500; }

        .grade-pill { background: var(--off-white); padding: 4px 10px; border-radius: 8px; font-family: monospace; font-weight: 700; }
        .moyenne-final { color: var(--pinterest-red); font-weight: 800; }

        /* --- MODAL FORM --- */
        .form-container {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center;
            backdrop-filter: blur(5px);
        }

        .form-box {
            background: white; width: 450px; padding: 40px; border-radius: 32px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.2);
        }

        .form-box h1 { margin-bottom: 25px; font-weight: 800; text-align: center; font-size: 1.5rem; }

        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-size: 0.85rem; font-weight: 700; color: var(--gray-text); }
        
        input, select {
            width: 100%; padding: 12px 18px; border-radius: 16px;
            border: 2px solid var(--border-light); outline: none; transition: 0.3s;
        }

        input:focus, select:focus { border-color: var(--pinterest-red); }

        .form-footer { display: flex; gap: 10px; margin-top: 25px; }
        .btn-submit { flex: 2; background: var(--pinterest-red); color: white; border: none; padding: 14px; border-radius: 25px; font-weight: 700; cursor: pointer; }
        .btn-close { flex: 1; background: var(--off-white); border: none; padding: 14px; border-radius: 25px; font-weight: 700; cursor: pointer; }

    </style>
</head>
<body>

    <header class="navbar">
        <h1><i class="fab fa-pinterest"></i> CAMPUS CONNECT</h1>
        <ul>
            <li><a href="enseignant/accueil.jsp">Accueil</a></li>
            <li><a href="${pageContext.request.contextPath}/ProgrammeSeance">Séances</a></li>
            <li><a href="#" class="active">Notes</a></li>
            <li><a href="${pageContext.request.contextPath}/MoyenneEns">Moyennes</a></li>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </header>

    <div class="container">
        <div class="header-actions">
            <h2>Gestion des Notes</h2>
            <button onclick="toggleForm()" class="btn-new">
                <i class="fas fa-plus-circle"></i> Nouvelle Note
            </button>
        </div>

        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Étudiant</th>
                        <th>Matière</th>
                        <th>Groupe</th>
                        <th>Historique Notes</th>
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
                        <td><strong><%= e.getNom()%> <%= e.getPrenom() %></strong></td>
                        <td style="color: var(--gray-text); font-weight: 600;"><%= e.getCour().toUpperCase() %></td>
                        <td><%= e.getGroupe().toUpperCase() %></td>
                        <td><span class="grade-pill"><%= e.getAllNote()%></span></td>
                        <td class="moyenne-final"><%= e.getMoyenne() %></td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="5" style="text-align: center; padding: 40px; color: var(--gray-text);">Aucun relevé disponible</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <div id="productForm" class="form-container">
        <div class="form-box">
            <h1>Nouvelle Évaluation</h1>
            <form method="post" action="NoteEns">
                <div class="form-group">
                    <label>Note / 20</label>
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
                        <option value="<%=e.getId() %>"><%=e.getNom() %> <%=e.getPrenom() %></option>
                        <% } } %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Groupe d'affectation</label>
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
                    <button type="submit" class="btn-submit">ENREGISTRER</button>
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

        window.onclick = function(event) {
            const modal = document.getElementById("productForm");
            if (event.target == modal) toggleForm();
        }
    </script>
</body>
</html>