<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote,com.school.model.Etudiant,com.school.model.Groupe"%>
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
             <li><a href="${pageContext.request.contextPath}/CompteurServlet"> Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li ><a href="${pageContext.request.contextPath}/ServletSeance"> Seances</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">groupe</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">salle</a></li>
            <li class="active">relever de note</li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne des Etudiants</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletCour">cour</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>       
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
        <div>
          <div class=center>
         <button onclick="toggleForm()" class="new">Ajouter une Note</button> 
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
List<ReleverNote> lister = (List<ReleverNote>) request.getAttribute("relever");

if(lister != null){
    for(	ReleverNote e : lister){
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
              <h1>Ajouter une note</h1>
<h3>
<form method="post" action="ServletNote">

<input type="texte" required placeholder="note" name="note"/></br></br>
<input type="texte" required placeholder="coefficient" name="coef"/></br></br>

<label>Etudiant</label>

<select name="idEtudiant">
<%
List<Etudiant> liste = (List<Etudiant>) request.getAttribute("etudiants");

if(liste != null){
    for(Etudiant e : liste){
%>

<option value="<%=e.getId() %>"> <%=e.getNom() %> </option>

<%
    }
}
%>
</select> 

<label>Groupe</label>
 <select name="idgroupe">
<%
List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");

if(listeG != null){
    for(Groupe c : listeG){
%>

<option value="<%=c.getIdGroupe() %>"> <%=c.getNom() %> </option>

<%
    }
}
%>
</select>

 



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