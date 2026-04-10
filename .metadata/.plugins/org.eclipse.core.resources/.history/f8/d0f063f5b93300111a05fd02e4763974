<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Enseignant"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste Enseignant</title>
 <!-- CSS externe -->
    <link rel="stylesheet" href="css/enseignant.css">

</head>
<body>


<div class="all">
 <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="dashboardAdmin.jsp"> Dashboard</a></li>
            <li class="active">Enseignant</li>
            <li><a href="${pageContext.request.contextPath}/ServletEtudiant">Etudiant</a></li>
            
            <li><a>Seances</a></li>
            <li><a>groupe</a></li>
            <li><a>inscription</a></li>
             <li><a href="${pageContext.request.contextPath}/ServletSalle">Salle</a></li>
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
        <button onclick="toggleForm()" class="new">Ajouter un Enseignant</button>
<table>
<tr>
    <th>ID</th>
    <th>NOM</th>
    <th>PRENOM</th>
    <th>STATUT</th>
    <th>DEPARTEMENT</th>
    <th>DATE D'EMBAUCHE</th>
    <th>EMAIL</th>
    <th>TELEPHONE</th>
    <th>STATUT</th>
    <th>MOT DE PASSE</th>
</tr>

<%
List<Enseignant> liste = (List<Enseignant>) request.getAttribute("enseignants");

if(liste != null){
    for(Enseignant e : liste){
%>

<tr>
    <td><%= e.getId() %></td>
    <td><%= e.getNom().toUpperCase() %></td>
    <td><%= e.getPrenom().toUpperCase() %></td>
    <td><%= e.getStatut() %></td>
    <td><%= e.getDepartement() %></td>
    <td><%= e.getDateNaissance() %></td>
    <td><%= e.getEmail() %></td>
    <td><%= e.getTelephone() %></td>
    <td><%= e.getPassword() %></td>
    <td><%= e.getPassword() %></td>
</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">Aucun enseignant trouve</td>
</tr>

<%
}
%>

</table>
</div>
<!-- FORMULAIRE -->
        <div id="productForm" class="form-container">
            <div class="form-box">
                <h3>
<form method="post" action="ServletEnseignant">
<h1>Nouvelle Enseignant</h1></br>
<input type="text" placeholder="nom" name="name" required/></br>
<input type="text" placeholder="prenom" name="prenom" required/></br>
<input type="email" placeholder="email" name="email" required/></br>
<input type="text" placeholder="numero telephone" name="telephone"  required/></br>

<input type="texte" placeholder="password" name="password" required/></br>
<input type="date" placeholder="dateNaissance" name="dateNaissance" required/></br>
<input type="text" placeholder="departement" name="departement" required/></br>
<input type="text" placeholder="annee academique" name="anneeEtude" required/></br>
<select name="statut" required></br>
<option  value="permanant" >permanant</option>
<option  value="vacataire" >vacataire</option>

<select></br>


</br><button type="submit">VALIDER</button>
</form>
</h3>
                
                <button class="close-btn" onclick="toggleForm()">Fermer</button>
            </div>
       
<!-- JS DIRECT DANS JSP -->
<script>
function toggleForm() {
    let form = document.getElementById("productForm");
    form.style.display = (form.style.display === "flex") ? "none" : "flex";
}


</script>


</div>
</body>
</html>