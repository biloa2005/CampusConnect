<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Ajouter une Note</title>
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
        .sidebar ul li a {
            padding: 12px 25px; display: block; text-decoration: none;
            color: var(--text-dim); font-size: 0.95rem; transition: all 0.2s;
        }

        .sidebar ul li a:hover { background-color: var(--hover-bg); color: var(--text-main); }
        .sidebar ul li.active a {
            background-color: rgba(47, 129, 247, 0.1); color: var(--accent-blue);
            border-left: 3px solid var(--accent-blue); font-weight: 600;
        }

        /* --- MAIN CONTENT --- */
        .main-content { 
            margin-left: 260px; 
            width: calc(100% - 260px); 
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
        }

        .form-box {
            background: var(--card-bg);
            padding: 40px;
            border-radius: 16px;
            width: 100%;
            max-width: 500px;
            border: 1px solid var(--border-color);
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        h1 { 
            font-size: 1.6rem; 
            margin-bottom: 25px; 
            text-align: center;
            color: var(--text-main);
        }

        .form-group { margin-bottom: 20px; }
        
        label { 
            display: block; 
            margin-bottom: 8px; 
            color: var(--text-dim); 
            font-size: 0.85rem; 
        }
        
        input, select {
            width: 100%; 
            padding: 12px; 
            background: var(--bg-deep);
            border: 1px solid var(--border-color); 
            border-radius: 8px; 
            color: white;
            font-size: 1rem;
            outline: none;
            transition: border-color 0.2s;
        }

        input:focus, select:focus { border-color: var(--accent-blue); }

        .btn-submit { 
            background: var(--accent-blue); 
            color: white; 
            border: none; 
            width: 100%;
            padding: 14px; 
            border-radius: 8px; 
            cursor: pointer; 
            font-weight: bold; 
            font-size: 1rem;
            margin-top: 10px;
            transition: opacity 0.2s;
        }

        .btn-submit:hover { opacity: 0.9; }

        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }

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
            <li><a href="${pageContext.request.contextPath}/ServletInscription">Inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">Salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">Relevé de notes</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour">Cours</a></li>
            <li class="active"><a href="#">Note</a></li>       
        </ul>
    </aside> 

    <!-- MAIN CONTENT -->
    <main class="main-content">
        <div class="form-box">
            <h1>Saisie d'une Note</h1>
            
            <form method="post" action="ServletNote">
                
                <div class="grid-2">
                    <div class="form-group">
                        <label>Note /20</label>
                        <input type="text" required placeholder="Ex: 14.5" name="note"/>
                    </div>
                    <div class="form-group">
                        <label>Coefficient</label>
                        <input type="text" required placeholder="Ex: 2" name="coef"/>
                    </div>
                </div>

                <div class="form-group">
                    <label>Étudiant</label>
                    <select name="idEtudiant" required>
                        <option value="" disabled selected>Choisir un étudiant</option>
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
                    <label>Groupe / Classe</label>
                    <select name="idgroupe" required>
                        <option value="" disabled selected>Choisir un groupe</option>
                        <%
                        List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");
                        if(listeG != null){
                            for(Groupe c : listeG){
                        %>
                        <option value="<%=c.getIdGroupe() %>"><%=c.getNom() %></option>
                        <% } } %>
                    </select>
                </div>

                <button type="submit" class="btn-submit">Valider la note</button>
            </form>
        </div>
    </main>

</body>
</html>
