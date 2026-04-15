<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote,com.school.model.Etudiant,com.school.model.Groupe, com.school.model.MoyenneEtudiant"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="enseignant/css/note.css">
</head>
<body>

<!-- <header> -->
<!-- navbar -->
 <div class=navbar>
<h1>CAMPUS CONNECT</h1>
<ul>
<a href="etudiant/accueil.jsp"> <li class="active">Accueil</li></a>

<a href="${pageContext.request.contextPath}/ProgrammeEtudiant"> <li>Seance</li></a>
<a href="${pageContext.request.contextPath}/InscriptionEleve"> <li>Inscription</li></a>
<a href="${pageContext.request.contextPath}/NoteEleve"> <li>relever</li></a>
</ul>
<form action="${pageContext.request.contextPath}/Deconnexion" method="get">
    <button type="submit" style="background:transparent;border:none; color:rgb(0, 128, 255);cursor:pointer">Déconnexion</button>
</form>
</div>
</header>
 <!-- AFFICHER LA MOYENNE DE L ELEVE -->
<%
List<MoyenneEtudiant> liste = (List<	MoyenneEtudiant>) request.getAttribute("moyennes");

if(liste != null){
    for(	MoyenneEtudiant e : liste){
%>

<h1>
    
    
    MOYENNE FINALE: <span style="color:rgb(255, 0, 0)"> <%= e.getMoyenne() %></span>
    
    </h1>

<%
    }
} else {
%>

<h1>
    <td colspan="10">Aucune moyenne trouve</td>
</h1>

<%
}
%>

  
<!-- tableau -->
<div class="tableau">
<table>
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
    <td><%= e.getNom()%></td>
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