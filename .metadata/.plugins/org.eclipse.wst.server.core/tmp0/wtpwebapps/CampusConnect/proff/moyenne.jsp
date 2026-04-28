<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.MoyenneEtudiant" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Moyennes Étudiants | CampusConnect</title>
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

        .navbar ul {
            display: flex;
            list-style: none;
            gap: 25px;
        }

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

        .btn-logout:hover {
            background: var(--pinterest-red);
            color: white;
        }

        /* --- MAIN CONTENT --- */
        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .header-section {
            margin-bottom: 30px;
            text-align: center;
        }

        .header-section h2 {
            font-size: 2.2rem;
            font-weight: 800;
            letter-spacing: -1px;
        }

        /* --- TABLE STYLE --- */
        .table-card {
            background: white;
            border-radius: 24px;
            padding: 20px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border-light);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            text-align: left;
            padding: 15px;
            font-size: 0.8rem;
            color: var(--gray-text);
            text-transform: uppercase;
            border-bottom: 1px solid var(--border-light);
        }

        td {
            padding: 18px 15px;
            border-bottom: 1px solid var(--border-light);
            font-size: 1rem;
            font-weight: 500;
        }

        tr:last-child td { border-bottom: none; }

        .student-name {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar {
            width: 35px;
            height: 35px;
            background: var(--off-white);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--gray-text);
        }

        .moyenne-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 15px;
            font-weight: 800;
            font-size: 0.9rem;
        }

        .pass { background: rgba(0, 135, 90, 0.1); color: var(--success-green); }
        .fail { background: rgba(230, 0, 35, 0.1); color: var(--pinterest-red); }

    </style>
</head>
<body>

    <header class="navbar">
        <h1><i class="fab fa-pinterest"></i> CAMPUS CONNECT</h1>
        <ul>
            <li><a href="enseignant/accueil.jsp">Accueil</a></li>
            <li><a href="${pageContext.request.contextPath}/ProgrammeSeance">Séances</a></li>
            <li><a href="${pageContext.request.contextPath}/NoteEns">Notes</a></li>
            <li><a href="#" class="active">Moyennes</a></li>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </header>

    <div class="container">
        <div class="header-section">
            <h2>Résultats des Étudiants</h2>
            <p style="color: var(--gray-text); margin-top: 5px;">Moyennes générales calculées par étudiant.</p>
        </div>

        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Étudiant</th>
                        <th>Prénom</th>
                        <th style="text-align: right;">Moyenne</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<MoyenneEtudiant> liste = (List<MoyenneEtudiant>) request.getAttribute("moyennes");
                    if(liste != null && !liste.isEmpty()){
                        for(MoyenneEtudiant e : liste){
                            double m = e.getMoyenne();
                            String statusClass = (m >= 10) ? "pass" : "fail";
                    %>
                    <tr>
                        <td>
                            <div class="student-name">
                                <div class="avatar"><i class="fas fa-user"></i></div>
                                <strong><%= e.getNom().toUpperCase() %></strong>
                            </div>
                        </td>
                        <td><%= e.getPrenom().toUpperCase() %></td>
                        <td style="text-align: right;">
                            <span class="moyenne-badge <%= statusClass %>">
                                <%= String.format("%.2f", m) %> / 20
                            </span>
                        </td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="3" style="text-align: center; padding: 40px; color: var(--gray-text);">
                            <i class="fas fa-info-circle"></i> Aucune moyenne trouvée.
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>