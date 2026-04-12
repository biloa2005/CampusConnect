<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>relever note</title>
<!-- CSS externe -->
    <link rel="stylesheet" href="css/relever.css">
</head>
<body>

<div class="all">
 <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="dashboardAdmin.jsp"> Dashboard</a></li>
            <li class="active"> Enseignant</li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            
            <li><a>Seances</a></li>
            <li><a>groupe</a></li>
            <li><a>inscription</a></li>
             <li><a href="${pageContext.request.contextPath}/ServletSalle">Salle</a></li>
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
        <div>
          <div class=center>
        <!-- <button onclick="toggleForm()" class="new">Ajouter un Enseignant</button> -->
 </div>
<!-- <h2>RELEVER NOTES</h2> -->

<table border="1">
<tr>
    
    <th>NOM</th>
    <th>PRENOM</th>
     <th>COUR</th>
      <th>GROUPE</th>
      <th>notes</th>
    <th>MOYENNE FINALE</th>
        
</tr>

<%
List<ReleverNote> liste = (List<ReleverNote>) request.getAttribute("relever");

if(liste != null){
    for(	ReleverNote e : liste){
%>

<tr>
    <td style="background:rgb(128, 0, 255); border-radius:15px padding:10px "><%= e.getNom()%></td>
    <td><%= e.getPrenom() %></td>
     <td><%= e.getCour().toUpperCase() %></td>
 <td><%= e.getGroupe().toUpperCase() %></td>
    <td><%= e.getAllNote()%></td>
    <td><%= e.getMoyenne() %></td>
    
    </tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">Aucun Relever trouve</td>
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
<div class="space">
<input type="text" placeholder="nom" name="name" required/></br>
<input type="text" placeholder="prenom" name="prenom" required/></br>
</div>
<div class="space">
<input type="email" placeholder="email" name="email" required/></br>
<input type="text" placeholder="numero telephone" name="telephone"  required/></br>
</div>
<div class="space">
<input type="texte" placeholder="password" name="password" required/></br>
<input type="date" placeholder="12/10/2026" name="dateNaissance" required/></br>
</div>
<div class="space">
<input type="text" placeholder="departement" name="departement" required/></br>
<input type="text" placeholder="annee academique" name="anneeEtude" required/></br>
</div>
<div class="cent">
<select name="statut" required></br>
</div>
<option  value="permanant" >permanant</option>
<option  value="vacataire" >vacataire</option>

<select></br>
</div>
<div class="space">
</br><button type="submit">VALIDER</button>
<button class="close-btn" onclick="toggleForm()">Fermer</button>
                </div>
</form>
</h3>
                
                
            </div>
       
<!-- JS DIRECT DANS JSP -->
<script>
function toggleForm() {
    let form = document.getElementById("productForm");
    form.style.display = (form.style.display === "flex") ? "none" : "flex";
}


</script>




</body>
</html>