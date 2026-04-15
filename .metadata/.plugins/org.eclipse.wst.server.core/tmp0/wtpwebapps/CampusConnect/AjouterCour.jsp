<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Cour"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <link rel="stylesheet" href="css/seance.css">

</head>
<body>
<!-- debut -->
<!-- <h1>Ajouter un nouvelle cour</h1>
<h3>
<form method="post" action="ServletCour">
<input type="text" placeholder="intituler" name="intituler"/></br></br>
<textarea placeholder="description du cour..." name="description"/></textarea></br></br>
<input type="texte" placeholder="code cour EX:1236" name="code"/></br></br>
<input type="text" placeholder="nombre d'heure Ex:12" name="heure"/></br></br>
<button type="submit">VALIDER</button>
</form>
</h3> -->
<!-- fin -->

<div class="all">
 <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
           <li><a href="${pageContext.request.contextPath}/CompteurServlet"> Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li ><a href="${pageContext.request.contextPath}/ServletSeance"> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">salle</li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">relever de note</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne des Etudiants</a></li>
        <li class="active">cour</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>  
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
        <div>
          <div class=center>
        <button onclick="toggleForm()" class="new">Ajouter un nouvelle cour</button>
        </div>
<table border="1">
<tr>
    <th>INTITULER</th>
    <th>DESCRIPTION</th>
    <th>NOMBRE D'HEURE DU COUR</th>
    <th>CODE DU COUR</th>
   <th>Suppression<th>
</tr>

<%
List<Cour> liste = (List<Cour>) request.getAttribute("cours");

if(liste != null){
    for(Cour e : liste){
%>

<tr>
    
    <td style="background:rgb(128, 0, 255); border-radius:26px padding:40px "><%= e.getIntituler() %></td>
    <td><%= e.getDescription() %></td>
    <td><%= e.getHeure() %> heure</td>
    <td><%= e.getCode() %></td>
     <td>
    <form method="post" action="${pageContext.request.contextPath}/ServletCour">
         <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="<%= e.getCode() %>">
            <button type="submit">Supprimer </button>
      </form>
    <td>
    
   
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
<!-- FORMULAIRE -->
        <div id="productForm" class="form-container">
            <div class="form-box">
                <h3>
<h1>Ajouter un nouvelle cour</h1>
<h3>
<form method="post" action="ServletCour">
<input type="hidden" name="action" value="add">
<input type="text" placeholder="intituler" name="intituler" required/></br></br>
<textarea placeholder="description du cour..." name="description" required/></textarea></br></br>
<input type="texte" placeholder="code cour EX:1236" name="code" required/></br></br>
<input type="text" placeholder="nombre d'heure Ex:12" name="heure" required/></br></br>
<div class="space">
<button type="submit">VALIDER</button>
<button class="close-btn" onclick="toggleForm()">Fermer</button>
</div>
</form>
</h3>


                
                
            </div>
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