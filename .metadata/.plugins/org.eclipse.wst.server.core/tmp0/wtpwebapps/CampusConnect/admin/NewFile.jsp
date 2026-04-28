<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.MoyenneEtudiant"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Moyennes Générales</title>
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
            --success-green: #00875a;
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
        .main-content { margin-left: 280px; width: calc(100% - 280px); padding: 40px; }

        .top-bar { margin-bottom: 30px; }
        .top-bar h1 { font-size: 2rem; font-weight: 700; letter-spacing: -1px; }
        .top-bar p { color: var(--gray-text); font-size: 0.95rem; margin-top: 5px; }

        /* --- TABLE STYLE --- */
        .table-container {
            background: white; border-radius: 24px; padding: 20px;
            box-shadow: var(--shadow); border: 1px solid var(--border-light);
        }

        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 15px; font-size: 0.8rem; color: var(--gray-text); border-bottom: 1px solid var(--border-light); text-transform: uppercase; }
        td { padding: 18px 15px; border-bottom: 1px solid var(--border-light); font-size: 1rem; font-weight: 500; }

        .student-info { display: flex; align-items: center; gap: 12px; }
        .avatar-circle { width: 35px; height: 35px; background: var(--off-white); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: var(--gray-text); font-size: 0.9rem; }

        .moyenne-pill {
            display: inline-block;
            padding: 6px 16px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 0.95rem;
        }
        
        /* Couleurs dynamiques selon la note (Logique visuelle) */
        .excellent { background-color: rgba(0, 135, 90, 0.1); color: var(--success-green); }
        .warning { background-color: rgba(230, 0, 35, 0.1); color: var(--pinterest-red); }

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
            <li class="active-link"><i class="fas fa-chart-line"></i> Moyenne</li>
            <li><a href="${pageContext.request.contextPath}/ServletCour"><i class="fas fa-book"></i> Cours</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletNote"><i class="fas fa-pen-nib"></i> Note</a></li>
        </ul>
    </aside>

    <main class="main-content">
        <div class="top-bar">
            <h1>Classement des Étudiants</h1>
            <p>Calcul automatique des moyennes générales basées sur les coefficients.</p>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Étudiant</th>
                        <th>Nom & Prénom</th>
                        <th style="text-align: right;">Moyenne Générale</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<MoyenneEtudiant> liste = (List<MoyenneEtudiant>) request.getAttribute("moyennes");
                    if(liste != null && !liste.isEmpty()){
                        for(MoyenneEtudiant e : liste){
                            double moy = e.getMoyenne();
                            String classStatus = (moy >= 10) ? "excellent" : "warning";
                    %>
                    <tr>
                        <td style="width: 80px;">
                            <div class="avatar-circle">
                                <i class="fas fa-user"></i>
                            </div>
                        </td>
                        <td>
                            <div style="font-weight: 700; text-transform: uppercase;"><%= e.getNom() %></div>
                            <div style="color: var(--gray-text); font-size: 0.85rem; font-weight: 400;"><%= e.getPrenom() %></div>
                        </td>
                        <td style="text-align: right;">
                            <span class="moyenne-pill <%= classStatus %>">
                                <%= String.format("%.2f", moy) %> / 20
                            </span>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="3" style="text-align: center; padding: 50px; color: var(--gray-text);">Aucun résultat pour le moment</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

</body>
</html>