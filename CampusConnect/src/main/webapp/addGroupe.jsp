<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Cour,com.school.model.Enseignant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<!-- CSS externe -->
    <link rel="stylesheet" href="css/seance.css">
</head>
<body>
<%-- <h1>Ajouter un nouvelle groupe</h1>
<h3>
<form method="post" action="ServletGroupe">
<input type="text" placeholder="nom du groupe" name="nom">
<input type="text" placeholder="capacite" name="capacite">

<input type="text" placeholder="code du groupe" name="codeG">

<select name="cour">
<%
List<Cour> liste = (List<Cour>) request.getAttribute("cours");

if(liste != null){
    for(Cour e : liste){
%>

<option value="<%=e.getCode() %>"> <%=e.getIntituler() %> </option>

<%
    }
}
%>
</select> 
<select name="responsable">
<%
List<Enseignant> listee = (List<Enseignant>) request.getAttribute("enseignants");

if(listee != null){
    for(Enseignant e : listee){
%>

<option value="<%=e.getId() %>"> <%=e.getNom() %> </option>

<%
    }
}
%>
</select> 
<button type="submit">VALIDER</button>
<p style="color:red"> ${message} </p>
</form>
</h3>
 --%>




<div class="all">
 <!-- SIDEBAR -->
    <aside class="sidebar">
        <h2 class="logo">CampusConnect</h2>
        <ul>
           <li><a href="${pageContext.request.contextPath}/CompteurServlet"> Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletEnseignant">Enseignant</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletStudent">Etudiant</a></li>
            <li ><a href="${pageContext.request.contextPath}/ServletSeance"> Seances</a></li>
            <li class="active">groupe</li>
            <li><a href="${pageContext.request.contextPath}/ServletInscription">inscription</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletSalle">salle</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletReleverNote">relever de note</a></li>
            <li><a href="${pageContext.request.contextPath}/ServletMoyenneEtudiant">Moyenne des Etudiants</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletCour">cour</a></li>
        <li><a href="${pageContext.request.contextPath}/ServletNote">Note</a></li>        
        </ul>
    </aside> 

       
 
<!-- TABLE -->
        <div class="table-container">
       <div class=center>
        <div>
        <button onclick="toggleForm()" class="new">Ajouter un Goupe</button>
</div>

<table>
<tr class="tab" style="background:gray">
    
    <th>NOM</th>
    <th>Cour</th>
    <th>Capaciter du groupe</th>
    <th>NOM enseignant responsable</th>
    
</tr>

<%
List<Groupe> listeG = (List<Groupe>) request.getAttribute("groupes");

if(listeG != null){
    for(Groupe e : listeG){
%>

<tr >
<td><%= e.getNom()%></td>
    <td><%= e.getNomCour() %></td>
    <td><%= e.getCapaciteMax() %></td>
  <td><%= e.getNomResponsable() %></td>
   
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
<form method="post" action="ServletGroupe">
<div class="space">
<input type="text" placeholder="nom du groupe" name="nom" required>
<input type="text" placeholder="capacite" name="capacite" required>
</div>
<div class="space">
<input type="text" placeholder="code du groupe" name="codeG" required>
<label>Cour</label>
<select name="cour" required>
<%
List<Cour> liste = (List<Cour>) request.getAttribute("cours");

if(liste != null){
    for(Cour e : liste){
%>

<option value="<%=e.getCode() %>"> <%=e.getIntituler() %> </option>

<%
    }
}
%>
</select> 
</div>
<div class="space">
<label>Enseignant</label>
<select name="responsable" required>
<%
List<Enseignant> listee = (List<Enseignant>) request.getAttribute("enseignants");

if(listee != null){
    for(Enseignant e : listee){
%>

<option value="<%=e.getId() %>"> <%=e.getNom() %> </option>

<%
    }
}
%>
</select> 

<p style="color:red"> ${message} </p>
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