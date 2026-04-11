<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.school.model.Compteur,java.util.*"%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Pro</title>

    <!-- CSS externe -->
    <link rel="stylesheet" href="css/dashboardAdmin.css">

   
</head>

<body>

<div class="container">

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li class="active">Dashboard</li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSeance">Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">groupe</li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">inscription</li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">relever de note</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne des Etudiants</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletCour">cour</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>
        </ul>
    </aside>

    <!-- MAIN -->
    <main class="main">

       

        <!-- HEADER -->
        <div class="header">
            <h1>Bonjour</h1>

            <div class="right">
                <div class="notification"></div>

                <div class="profile">
                    
                    <span>Steve</span>
                </div>
           </div>
        </div>

        <!-- CARDS -->
       <div class="cards">
            <div class="card">
                <h3>PROFESSEUR</h3>
                <p class="value">
                <%
                    List<Compteur> liste = (List<Compteur>) request.getAttribute("compteurs");
                    if(liste != null && !liste.isEmpty()){
                        for(Compteur e : liste){
                %>
                    <%= e.getNb() %>
                <% 
                        } // Fermeture du for
                    } else { 
                %>0
                <% } // Fermeture du if %>
                </p>
            </div>
            <div class="card"><h3>Etudiant</h3><p class="value">
            <%
                    List<Compteur> listee = (List<Compteur>) request.getAttribute("compteursE");
                    if(listee != null && !liste.isEmpty()){
                        for(Compteur e : listee){
                %>
                    <%= e.getNb() %>
                <% 
                        } // Fermeture du for
                    } else { 
                %>0
                <% } // Fermeture du if %>
            </p></div>
            <div class="card"><h3>Cour</h3><p class="value">
            <%
                    List<Compteur> listec = (List<Compteur>) request.getAttribute("compteursC");
                    if(listec != null && !liste.isEmpty()){
                        for(Compteur e : listec){
                %>
                    <%= e.getNb() %>
                <% 
                        } // Fermeture du for
                    } else { 
                %>0
                <% } // Fermeture du if %>
            </p></div>
            <div class="card"><h3>Seance</h3><p class="value">
            <%
                    List<Compteur> listes = (List<Compteur>) request.getAttribute("compteursS");
                    if(listes != null && !liste.isEmpty()){
                        for(Compteur e : listes){
                %>
                    <%= e.getNb() %>
                <% 
                        } // Fermeture du for
                    } else { 
                %>0
                <% } // Fermeture du if %>
            </p></div>
        </div>

       

        <!-- TABLE -->
        <div class="table-container">
            <table>
                <tr>
                    <th>Name</th>
                    <th>City</th>
                    <th>Status</th>
                    <th>Price</th>
                </tr>
                <tr>
                    <td>Press</td>
                    <td>London</td>
                    <td class="success">Delivered</td>
                    <td>$920</td>
                </tr>
                <tr>
                    <td>Maria</td>
                    <td>Man City</td>
                    <td class="pending">Processing</td>
                    <td>$452</td>
                </tr>
            </table>
        </div>

    </main>
</div>

<!-- ✅ JS DIRECT DANS JSP -->
<script>
function toggleForm() {
    let form = document.getElementById("productForm");
    form.style.display = (form.style.display === "flex") ? "none" : "flex";
}


</script>

</body>
</html>