<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Saisie des Notes</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --pinterest-red: #e60023;
            --deep-black: #111111;
            --soft-white: #ffffff;
            --off-white: #f0f0f0;
            --gray-text: #5f5f5f;
            --border-light: #efefef;
            --shadow: 0 10px 40px rgba(0,0,0,0.08);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }

        body { background-color: var(--soft-white); color: var(--deep-black); display: flex; min-height: 100vh; }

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
        .main-content { 
            margin-left: 280px; 
            width: calc(100% - 280px); 
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
        }

        .form-card {
            background: white;
            padding: 45px;
            border-radius: 32px;
            width: 100%;
            max-width: 550px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border-light);
        }

        .form-card h1 { 
            font-size: 1.8rem; 
            margin-bottom: 30px; 
            text-align: center;
            font-weight: 700;
            letter-spacing: -1px;
        }

        .form-group { margin-bottom: 20px; }
        
        label { 
            display: block; 
            margin-bottom: 8px; 
            color: var(--gray-text); 
            font-size: 0.85rem;
            font-weight: 700;
            text-transform: uppercase;
        }
        
        input, select {
            width: 100%; 
            padding: 14px 20px; 
            background: var(--off-white);
            border: 2px solid transparent; 
            border-radius: 16px; 
            color: var(--deep-black);
            font-size: 1rem;
            font-weight: 500;
            outline: none;
            transition: 0.3s;
        }

        input:focus, select:focus { 
            border-color: var(--pinterest-red); 
            background: white;
            box-shadow: 0 0 0 4px rgba(230, 0, 35, 0.05);
        }

        .btn-submit { 
            background: var(--pinterest-red); 
            color: white; 
            border: none; 
            width: 100%;
            padding: 16px; 
            border-radius: 25px; 
            cursor: pointer; 
            font-weight: 700; 
            font-size: 1rem;
            margin-top: 15px;
            transition: transform 0.2s, background-color 0.2s;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
        }

        .btn-submit:hover { 
            background-color: #ad001a;
            transform: scale(1.02);
        }

        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }

        .input-icon-wrapper { position: relative; }
        .input-icon-wrapper i {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray-text);
        }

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
            <li><a href="${pageContext.request.contextPath}/ServletSalle"><i class="fas fa-door-open"></i> Salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote"><i class="fas fa-file-invoice"></i> Relevé</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant"><i class="fas fa-chart-line"></i> Moyenne</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletCour"><i class="fas fa-book"></i> Cours</a></li>
            <li class="active-link"><i class="fas fa-pen-nib"></i> Note</li>       
        </ul>
    </aside> 

    <main class="main-content">
        <div class="form-card">
            <h1><i class="fas fa-star" style="color: var(--pinterest-red); font-size: 1.2rem;"></i> Saisie d'une Note</h1>
            
            <form method="post" action="ServletNote">
                
                <div class="grid-2">
                    <div class="form-group">
                        <label>Note / 20</label>
                        <div class="input-icon-wrapper">
                            <input type="text" required placeholder="14.5" name="note"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Coefficient</label>
                        <div class="input-icon-wrapper">
                            <input type="text" required placeholder="2" name="coef"/>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label>Étudiant concerné</label>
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
                    <label>Groupe / Classe d'affectation</label>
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

                <button type="submit" class="btn-submit">
                    <i class="fas fa-check-circle"></i> ENREGISTRER LA NOTE
                </button>
            </form>
        </div>
    </main>

</body>
</html>