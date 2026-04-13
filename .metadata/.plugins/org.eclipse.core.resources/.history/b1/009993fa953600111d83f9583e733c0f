<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Etudiant,com.school.model.Cour,com.school.model.Groupe,com.school.model.Inscription"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <!-- CSS externe -->
    <link rel="stylesheet" href="css/seance.css">

</head>
<body>
<!-- debut -->

<h3>
<%--  <form method="post" action="ServletInscription">
<input type="date" placeholder="date" required name="date"/></br></br>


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


<select name="id">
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


<select name="">
<%
List<Cour> list = (List<Cour>) request.getAttribute("cours");

if(list != null){
    for(Cour f : list){
%>

<option value="<%=f.getCode() %>"> <%=f.getIntituler() %> </option>

<%
    }
}
%>
</select> 
<button type="submit">VALIDER</button>
</form>
</h3>
 --%><!-- fin -->
 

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
            <li class="active">inscription</li>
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
        <div class="center">
        <button onclick="toggleForm()" class="new">Inscrire un eleve</button>
</div>
<table>
<tr class="tab" style="background:gray">
    
    <th>NOM</th>
    <th>PRENOM</th>
    <th>GROUPE</th>
    <th>DATE</th>
    
</tr>

<%
List<Inscription> listeI = (List<Inscription>) request.getAttribute("inscrits");

if(listeI != null){
    for(Inscription e : listeI){
%>

<tr>
    <td style="background:rgb(128, 0, 255); border-radius:26px padding:40px "><%= e.getNom()%></td>
    <td><%= e.getPrenom() %></td>
    <td><%= e.getNomGroupe() %></td>
    <td><%= e.getDateInscription() %></td>
    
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
<form method="post" action="ServletInscription">
<label>dateInscription: </label>
<input type="date" placeholder="date" required name="date"/></br></br>

<label>Etudiant: </label>
<select name="idEtudiant" required>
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

<label>Groupe: </label>
<select name="id" required>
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


</div>

</body>
</html>