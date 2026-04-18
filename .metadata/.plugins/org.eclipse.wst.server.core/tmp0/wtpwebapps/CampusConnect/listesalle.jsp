<%@ page language="java" contentType="text/html; charset=UTF-8"
     pageEncoding="UTF-8" import="java.util.*,com.school.model.Salle"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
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
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li ><a href="${pageContext.request.contextPath}/ServletSeance"> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">groupe</li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">inscription</li>
            <li class="active"><span  style="color: white"> salle</span></li>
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
        <button onclick="toggleForm()" class="new">Ajouter une nouvelle Salle</button>
 </div>
<table>
<tr>
    <th >ID</th>
    <th>TYPE SALLE</th>
    <th>CAPACITE</th>
     <th>NOM SALLE</th>
     <th>Suppression</th>
   
</tr>

<%
List<Salle> liste = (List<Salle>) request.getAttribute("salles");

if(liste != null){
    for(Salle e : liste){
%>

<tr>
    
    <td><%= e.getIdSalle() %></td>
    <td><%= e.getType() %></td>
    <td><%= e.getCapacite() %></td>
    <td><%= e.getNomSalle() %></td>
    <td>
    <form method="post" action="${pageContext.request.contextPath}/ServletSalle">
         <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="<%= e.getIdSalle() %>">
            <button type="submit">Supprimer </button>
      </form>
    <td>
       
</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">AucunE SALLE</td>
</tr>

<%
}
%>

</table>
</div>
<!-- FORMULAIRE -->
        <div id="productForm" class="form-container">
            <div class="form-box">
              <h1>Ajouter une nouvelle Salle</h1>
<h3>
<form method="post" action="ServletSalle">
<input type="hidden" name="action" value="add">
<input type="texte" placeholder="capaciter salle" required name="capaciter"/></br></br>
<input type="texte" placeholder="nom salle" required name="nom"/></br></br>

<select name="type" required>
    <option value="Amphi theatre">Amphi theatre</option>
    <option value="Salle de tp">Salle de tp</option>
    <option value="Salle classique">Salle classique</option>
</select></br></br>
<div class="space">
<button type="submit">VALIDER</button>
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