<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Enseignant,com.school.model.Salle,com.school.model.Groupe,com.school.model.Seance"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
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
            <li class="active">Seances</li>
            <li><a href="${pageContext.request.contextPath}/ServletGroupe">groupe</li>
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
<button onclick="toggleForm()" class="new">Ajouter une nouvelle Seance</button>        
      </div>
<table border=1>
<tr class="tab" style="background:gray">
    <th>NOM GROUPE</th>
    <th>NOM PROFESSEUR</th>
    <th>NOM SALLE</th>
    <th>DATE</th>
    <th>HEURE DEBUT</th>
    <th>HEURE FIN</th>
    <th>SUPPRIMER</th>
    
</tr>

<%
List<Seance> listeS = (List<Seance>) request.getAttribute("seances");

if(listeS != null){
    for(Seance e : listeS){
%>

<tr class"tabl">
    <td><%= e.getNomGroupe() %></td>
    <td><%= e.getNomProf().toUpperCase() %></td>
    <td ><%= e.getNomSalle() %></td>
    <td><%= e.getDate() %></td>
    <td><%= e.getHeureDebut() %></td>
    <td><%= e.getHeureFin() %></td>
    <td>
     <form method="post" action="${pageContext.request.contextPath}/ServletSeance">
         <input type="hidden" name="actio" value="delete">
            <input type="hidden" name="id" value="<%= e.getId() %>">
            <button type="submit" style="color:white;border-color:red;cursor:pointer; border-radius: 26px;padding:5px 10px; background: red; ">Supprimer </button>
      </form>
    </td>
</tr>
<%
    }
    }else {
%>
<tr colspan="6"><td>vide</td></tr>
<%
}
%>

</table>
</div>
</div>
<!-- FORMULAIRE -->
        <div id="productForm" class="form-container">
            <div class="form-box">
<h1>Ajouter une nouvelle seance</h1>
<h3>
<form method="post" action="${pageContext.request.contextPath}/ServletSeance">
 <input type="hidden" name="actio" value="ajout">
<label>Date: </label><input type="date" placeholder="12/10/2021" name="date" required/></br></br>
<div class="space">
<label>Heure debut:</label><input type="time" placeholder="7:30" name="hDebut" required/></br></br>
<label>Heure de fin:</label><input type="time" placeholder="12:30" name="hFin" required/></br></br>
</div>
<label>SALLE</label>
<select name="idSalle" required>
<%
List<Salle> liste = (List<Salle>) request.getAttribute("salles");

if(liste != null){
    for(Salle e : liste){
%>

<option value="<%=e.getIdSalle() %>"> <%=e.getType() %> CAPACITER: <%=e.getCapacite() %> </option>

<%
    }
}
%>
</select> 

<label>GROUPE</label>
<select name="idGroupe" required>
<%
List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");

if(listeG != null){
    for(Groupe c : listeG){
%>

<option value="<%=c.getIdGroupe() %>"> <%=c.getNom() %> CAPACITER: <%=c.getCapaciteMax() %> </option>

<%
    }
}
%>
</select>

<label>PROF</label>
<select name="idProf" required>
<%
List<Enseignant> listee = (List<Enseignant>) request.getAttribute("enseignants");

if(listee != null){
    for(Enseignant f : listee){
%>

<option value="<%=f.getId() %>"> <%=f.getNom() %> <%=f.getPrenom() %> </option>

<%
    }
}
%>
</select></br></br>
<div class="space">
<button type="submit">VALIDER</button>
  <button class="close-btn" onclick="toggleForm()">Fermer</button>
     </div>


</form>
</h3>
<p style="color:red"> ${message} </p>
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