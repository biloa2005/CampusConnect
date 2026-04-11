<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Etudiant,com.school.model.Cour,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <!-- CSS externe -->
    <link rel="stylesheet" href="css/enseignant.css">

</head>
<body>
<!-- debut -->
<h1>inscrire</h1>
<h3>
<%-- <form method="post" action="ServletInscription">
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
        <button onclick="toggleForm()" class="new">Inscrire un eleve</button>
<%-- <table >
<tr class="tab" style="background:gray">
    <th>ID</th>
    <th>NOM</th>
    <th>PRENOM</th>
    <th>STATUT</th>
    <th>DEPARTEMENT</th>
    <th>DATE D'EMBAUCHE</th>
    <th>EMAIL</th>
    <th>TELEPHONE</th>
    <th>STATUT</th>
    <th>MOT DE PASSE</th>
</tr>

<%
List<Enseignant> liste = (List<Enseignant>) request.getAttribute("enseignants");

if(liste != null){
    for(Enseignant e : liste){
%>

<tr class"tabl">
    <td><%= e.getId() %></td>
    <td><%= e.getNom().toUpperCase() %></td>
    <td><%= e.getPrenom().toUpperCase() %></td>
    <td><%= e.getStatut() %></td>
    <td><%= e.getDepartement() %></td>
    <td><%= e.getDateNaissance() %></td>
    <td><%= e.getEmail() %></td>
    <td><%= e.getTelephone() %></td>
    <td ><%= e.getPassword() %></td>
    <td><%= e.getPassword() %></td>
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
 --%>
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

<label>Cour: </label>
<select name="" required>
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