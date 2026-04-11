<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
<title>Liste etudiants</title>
</head>
<body>

<div class="all">
 <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="dashboardAdmin.jsp" style="color:white,text-decoration:none">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant" style="color:white,text-decoration:none">Enseignant</a></li>
            <li class="active" style="color:white,text-decoration:none">Etudiant</li>
            <li><a href="">Seances</a></li>
            <li><a href="" style="color:white,text-decoration:none">groupe</a></li>
            <li><a href="" style="color:white,text-decoration:none">inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle" style="color:white,text-decoration:none">Salle</a></li>
        
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
        <button onclick="toggleForm()" class="new">Ajouter un Etudiant</button>
<!-- <button id="monBouton">Liste etudiant</button> -->

<div id="monContenu">
<table>
<tr class="tab">
    <th>ID</th>
    <th>NOM</th>
    <th>PRENOM</th>
    <th>MATRICULE</th>
    <th>FILIERE</th>
    <th>DATE DE NAISSANCE</th>
    <th>EMAIL</th>
    <th>ANNEE D'ETUDE</th>
    <th>STATUT</th>
    <th>MOT DE PASSE</th>
   
</tr>

<%
List<Etudiant> liste = (List<Etudiant>) request.getAttribute("etudiants");

if(liste != null){
    for(Etudiant e : liste){
%>

<tr>
    <td><%= e.getId() %></td>
    <td><%= e.getNom() %></td>
    <td><%= e.getPrenom() %></td>
    <td><%= e.getMatricule() %></td>
    <td><%= e.getFiliere() %></td>
    <td><%= e.getDateNaissance() %></td>
    <td><%= e.getEmail() %></td>
    <td><%= e.getAnneeEtude() %></td>
    <td><%= e.getStatut() %></td>
    <td><%= e.getPassword() %></td>
    
</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">Aucun etudiant trouve</td>
</tr>

<%
}
%>

</table>
</div>
</div>
<!-- FORMULAIRE -->
        <div id="productForm" class="form-container">
            <div class="form-box">
               <h1>Ajouter un nouvelle etudiant</h1>
<h3>
<form method="post" action="ServletStudent">
<div class="space">
<input type="text" placeholder="nom" name="name" required/></br>
<input type="text" placeholder="prenom" name="prenom" required/></br>
</div>
<div class="space">
<input type="email" placeholder="email" name="email" required/></br>
<input type="text" placeholder="matricule" name="matricule" required/></br>
</div>
<div class="space">
<input type="texte" placeholder="password" name="password" required/></br>
<input type="date" placeholder="dateNaissance" name="dateNaissance" required/></br>
</div>
<div class="space">
<input type="text" placeholder="filiere" name="filiere" required/></br>
<input type="text" placeholder="annee academique" name="anneeEtude" required/></br>
</div>
<div class="space">
  <button class="close-btn" onclick="toggleForm()">Fermer</button>
     
<input type="text" placeholder="statut" name="statut"/></br>
<button type="submit">VALIDER</button>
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

const bouton = document.getElementById('monBouton');
const contenu = document.getElementById('monContenu');

bouton.addEventListener('click', () => {
  // On bascule la classe 'hidden'
  contenu.classList.toggle('hidden');

  // Optionnel : Changer le texte du bouton selon l'état
  if (contenu.classList.contains('hidden')) {
    bouton.textContent = "Afficher le texte";
  } else {
    bouton.textContent = "Masquer le texte";
  }
});

</script>


</body>
</html>