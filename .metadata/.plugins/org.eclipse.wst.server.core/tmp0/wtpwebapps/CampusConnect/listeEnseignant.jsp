<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Enseignant"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste Enseignant</title>
 <!-- CSS externe -->
    <link rel="stylesheet" href="css/seance.css">

</head>
<body>


<div class="all">
 <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
           <li><a href="${pageContext.request.contextPath}/CompteurServlet"> Dashboard</a></li>
            <li class="active">Enseignant</li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li ><a href="${pageContext.request.contextPath}/ServletSeance"> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">inscription</li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">relever de note</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne des Etudiants</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletCour">cour</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>  
             
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
         
        
        <div>
          <div class=center>
          
        <button onclick="toggleForm()" class="new">Ajouter un Enseignant</button>
 </div>
<table >
<tr style="background-color: rgb(128, 0, 255)">
   
    <th>NOM</th>
    <th>PRENOM</th>
    
    <th>DEPARTEMENT</th>
    <th>DATE D'EMBAUCHE</th>
    <th>EMAIL</th>
    <th>TELEPHONE</th>
    <th>STATUT</th>
    <th>MOT DE PASSE</th>
     <th>SUPPRIMER</th>
</tr>

<%
List<Enseignant> liste = (List<Enseignant>) request.getAttribute("enseignants");

if(liste != null){
    for(Enseignant e : liste){
%>

<tr>
    <%-- <td> <%= e.getId() %></td> --%>
    <td><%= e.getNom().toUpperCase() %></td>
    <td><%= e.getPrenom().toUpperCase() %></td>
   
    <td><%= e.getDepartement() %></td>
    <td><%= e.getDateNaissance() %></td>
    <td><%= e.getEmail() %></td>
    <td><%= e.getTelephone() %></td>
    <td><%= e.getStatut() %></td>
    <td><span style="color:white;border-color:rgb(0, 128, 192);cursor:pointer; border-radius: 26px;padding:5px 10px; background: rgb(0, 128, 192); "> <%= e.getPassword() %></span>
    </td>
    <td>
    <form method="post" action="${pageContext.request.contextPath}/ServletEnseignant">
         <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="<%= e.getId() %>">
            <button type="submit" style="color:white;border-color:red;cursor:pointer; border-radius: 26px;padding:5px 10px; background: red; ">Supprimer </button>
      </form>
    </td>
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
<input type="hidden" name="action" value="add">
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


</div>
</body>
</html>