<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.MoyenneEtudiant"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste Enseignant</title>
<!-- CSS externe -->
    <link rel="stylesheet" href="css/moyenne.css">
</head>
<body>

<div class="all">
 <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/CompteurServlet"> Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li ><a href="${pageContext.request.contextPath}/ServletSeance"> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">groupe</li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">inscription</li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">relever de note</a></li>
            <li class="active">Moyenne des Etudiants</li>
        <li><a href="${pageContext.request.contextPath}/ServletCour">cour</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>        
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
        <div>
          <div class=center>
        <!-- <button onclick="toggleForm()" class="new">Ajouter un Etudiant</button> -->
 </div>
<!-- <button id="monBouton">Liste de resultat</button> -->



<table border="1">
<tr collapse="3">
<!-- <h2>Liste des resultats</h2> -->
</tr>
<tr>
    
    <th>NOM</th>
    <th>PRENOM</th>
    <th>Moyenne</th>
        
</tr>

<%
List<MoyenneEtudiant> liste = (List<	MoyenneEtudiant>) request.getAttribute("moyennes");

if(liste != null){
    for(	MoyenneEtudiant e : liste){
%>

<tr>
    <td style="background:rgb(128, 0, 255); border-radius:15px padding:10px "><%= e.getNom().toUpperCase()%></td>
    <td><%= e.getPrenom().toUpperCase() %></td>
    <td><%= e.getMoyenne() %></td>
    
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