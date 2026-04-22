<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.MoyenneEtudiant" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusConnect - Moyennes Générales</title>
    <style>
        :root {
            --primary-violet: #6d28d9;
            --soft-violet: #f5f3ff;
            --border-gray: #e2e8f0;
            --text-dark: #1e293b;
            --text-light: #64748b;
            --white: #ffffff;
            --bg-page: #f8fafc;
        }

        * {
            margin: 0; padding: 0; box-sizing: border-box;
            font-family: 'Inter', -apple-system, sans-serif;
        }

        body {
            background-color: var(--bg-page);
            color: var(--text-dark);
            line-height: 1.5;
        }

        /* --- NAVIGATION --- */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 5%;
            background: var(--white);
            border-bottom: 1px solid var(--border-gray);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar h1 {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--primary-violet);
            letter-spacing: -0.5px;
        }

        .navbar ul {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        .navbar ul a {
            text-decoration: none;
            color: var(--text-light);
            font-size: 0.9rem;
            font-weight: 500;
            transition: color 0.2s;
        }

        .navbar ul a:hover, .navbar ul li.active a {
            color: var(--primary-violet);
        }

        .btn-logout {
            background: transparent;
            border: 1px solid var(--border-gray);
            padding: 0.5rem 1rem;
            border-radius: 6px;
            color: var(--text-light);
            cursor: pointer;
            font-size: 0.85rem;
            transition: all 0.2s;
        }

        .btn-logout:hover {
            border-color: var(--primary-violet);
            color: var(--primary-violet);
        }

        /* --- CONTENT --- */
        .container {
            max-width: 900px;
            margin: 4rem auto;
            padding: 0 20px;
        }

        .page-header {
            margin-bottom: 2.5rem;
            text-align: left;
            border-left: 4px solid var(--primary-violet);
            padding-left: 1.5rem;
        }

        .page-header h2 {
            font-size: 1.75rem;
            font-weight: 800;
            color: var(--text-dark);
        }

        .page-header p {
            color: var(--text-light);
            font-size: 0.95rem;
        }

        /* --- TABLE CARD --- */
        .table-card {
            background: var(--white);
            border: 1px solid var(--border-gray);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th {
            background: #fafafa;
            padding: 1.25rem 1.5rem;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: var(--text-light);
            border-bottom: 1px solid var(--border-gray);
        }

        td {
            padding: 1.25rem 1.5rem;
            font-size: 0.95rem;
            border-bottom: 1px solid var(--border-gray);
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:hover td {
            background-color: var(--soft-violet);
        }

        .moyenne-value {
            font-weight: 700;
            color: var(--primary-violet);
            font-size: 1.1rem;
        }

        .name-cell {
            font-weight: 600;
            letter-spacing: 0.3px;
        }

        .empty-state {
            padding: 4rem;
            text-align: center;
            color: var(--text-light);
        }

    </style>
</head>
<body>

    <nav class="navbar">
        <h1>CAMPUSCONNECT</h1>
        <ul>
            <li><a href="enseignantfinale/accueil.jsp">Accueil</a></li>
            <li><a href="${pageContext.request.contextPath}/ProgrammeSeance">Séance</a></li>
            <li><a href="${pageContext.request.contextPath}/NoteEns">Note</a></li>
            <li class="active"><a href="#">Moyenne Étudiant</a></li>
        </ul>
        <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
            <button type="submit" class="btn-logout">Déconnexion</button>
        </form>
    </nav>

    <div class="container">
        <div class="page-header">
            <h2>Moyennes des étudiants</h2>
            <p>Récapitulatif des performances académiques globales</p>
        </div>

        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Nom de l'étudiant</th>
                        <th>Prénom</th>
                        <th style="text-align: right;">Moyenne Générale</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<MoyenneEtudiant> liste = (List<MoyenneEtudiant>) request.getAttribute("moyennes");

                    if(liste != null && !liste.isEmpty()){
                        for(MoyenneEtudiant e : liste){
                    %>
                    <tr>
                        <td class="name-cell"><%= e.getNom().toUpperCase()%></td>
                        <td><%= e.getPrenom().toUpperCase() %></td>
                        <td class="moyenne-value" style="text-align: right;"><%= e.getMoyenne() %></td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="3" class="empty-state">Aucun résultat consolidé n'a été trouvé.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>
