<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Enseignant,com.school.model.Salle,com.school.model.Groupe,com.school.model.Seance"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Connect - Planning</title>
    
    <style>
        :root {
            --primary: #6a11cb;
            --secondary: #2575fc;
            --bg-body: #f8f9fc;
            --white: #ffffff;
            --text-main: #2d3436;
            --text-muted: #636e72;
            --shadow-sm: 0 2px 4px rgba(0,0,0,0.05);
            --shadow-md: 0 10px 25px rgba(106, 17, 203, 0.1);
            --radius: 12px;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', 'Segoe UI', sans-serif; }

        body { background-color: var(--bg-body); color: var(--text-main); overflow-x: hidden; }

        /* Navigation Style ERP */
        header {
            background: var(--white);
            padding: 0.8rem 5%;
            box-shadow: var(--shadow-sm);
            position: sticky; top: 0; z-index: 1000;
            display: flex; justify-content: space-between; align-items: center;
        }

        .brand { font-size: 1.2rem; font-weight: 800; color: var(--primary); letter-spacing: -0.5px; }

        .navbar ul { display: flex; list-style: none; gap: 15px; }

        .navbar a {
            text-decoration: none; color: var(--text-muted);
            font-size: 0.9rem; font-weight: 500; padding: 10px 15px;
            border-radius: var(--radius); transition: 0.2s;
        }

        .navbar a:hover, .active-link {
            background: rgba(106, 17, 203, 0.08); color: var(--primary) !important;
        }

        .btn-logout {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white; border: none; padding: 8px 20px;
            border-radius: 20px; font-size: 0.85rem; font-weight: 600;
            cursor: pointer; box-shadow: 0 4px 12px rgba(106, 17, 203, 0.2);
        }

        /* Hero / Container */
        .container { padding: 40px 8%; }
        
        .header-flex {
            display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px;
        }

        .section-title h1 { font-size: 1.8rem; color: #1e1e2d; }
        .section-title p { color: var(--text-muted); font-size: 0.9rem; }

        /* Cards Design */
        .cards-grid {
            display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 25px;
        }

        .card {
            background: var(--white); border-radius: var(--radius);
            padding: 24px; border: 1px solid #edf2f7;
            transition: all 0.3s ease; position: relative;
        }

        .card:hover { transform: translateY(-5px); box-shadow: var(--shadow-md); border-color: var(--primary); }

        .badge {
            font-size: 0.7rem; font-weight: 700; padding: 4px 10px;
            border-radius: 6px; text-transform: uppercase;
            background: #f0ebff; color: var(--primary);
        }

        .card-body { margin-top: 20px; }
        
        .info-row { display: flex; justify-content: space-between; margin-bottom: 15px; }
        
        .info-group label { display: block; font-size: 0.65rem; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.5px; }
        .info-group span { font-weight: 600; font-size: 0.95rem; color: #2d3748; }

        .time-box {
            display: flex; background: #f8fafc; border-radius: 8px; padding: 12px;
            justify-content: space-around; align-items: center; margin-top: 15px;
        }

        .time-item { text-align: center; }
        .time-val { display: block; font-weight: 700; color: var(--primary); font-size: 1.1rem; }

        .empty-state {
            grid-column: 1 / -1; text-align: center; padding: 60px;
            background: white; border-radius: var(--radius); color: var(--text-muted);
        }
    </style>
</head>
<body>

<header>
    <div class="brand">CAMPUS CONNECT</div>
    <nav class="navbar">
        <ul>
            <li><a href="enseignantfinale/accueil.jsp">Accueil</a></li>
            <li><a href="#" class="active-link">Séances</a></li>
            <li><a href="${pageContext.request.contextPath}/NoteEns">Notes</a></li>
            <li><a href="${pageContext.request.contextPath}/MoyenneEns">Moyennes</a></li>
        </ul>
    </nav>
    <form action="${pageContext.request.contextPath}/Deconnexion" method="get">
        <button type="submit" class="btn-logout">Déconnexion</button>
    </form>
</header>

<main class="container">
    <div class="header-flex">
        <div class="section-title">
            <h1>Emploi du temps</h1>
            <p>Retrouvez vos séances de cours programmées</p>
        </div>
    </div>

    <div class="cards-grid">
        <%
        List<Seance> listeS = (List<Seance>) request.getAttribute("seances");
        if(listeS != null && !listeS.isEmpty()){
            for(Seance e : listeS){
        %>
            <div class="card js-reveal">
                <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                    <span class="badge">Session Live</span>
                    <div style="color: #cbd5e0;"> <%= e.getDate() %></div>
                </div>

                <div class="card-body">
                    <div class="info-row">
                        <div class="info-group">
                            <label>Groupe / Classe</label>
                            <span><%=e.getNomGroupe() %></span>
                        </div>
                        <div class="info-group" style="text-align: right;">
                            <label>Salle</label>
                            <span><%= e.getNomSalle() %></span>
                        </div>
                    </div>
                    
                    <div class="info-group">
                        <label>Enseignant en charge</label>
                        <span><%= e.getNomProf().toUpperCase() %></span>
                    </div>

                    <div class="time-box">
                        <div class="time-item">
                            <label>Début</label>
                            <span class="time-val"><%= e.getHeureDebut() %></span>
                        </div>
                        <div style="color: #cbd5e0;">→</div>
                        <div class="time-item">
                            <label>Fin</label>
                            <span class="time-val"><%= e.getHeureFin() %></span>
                        </div>
                    </div>
                </div>
            </div>
        <%
            }
        } else {
        %>
            <div class="empty-state">
                <p>Aucune séance enregistrée dans votre planning.</p>
            </div>
        <% } %>
    </div>
</main>

<script>
    // Animation d'apparition fluide des cartes
    document.addEventListener('DOMContentLoaded', () => {
        const cards = document.querySelectorAll('.js-reveal');
        cards.forEach((card, index) => {
            card.style.opacity = '0';
            card.style.transform = 'translateY(15px)';
            setTimeout(() => {
                card.style.transition = 'all 0.4s ease-out';
                card.style.opacity = '1';
                card.style.transform = 'translateY(0)';
            }, index * 80);
        });
    });
</script>

</body>
</html>
