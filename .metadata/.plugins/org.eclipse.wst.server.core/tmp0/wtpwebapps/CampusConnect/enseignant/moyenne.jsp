<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.MoyenneEtudiant" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="enseignant/css/moyenne.css">
<!-- <link rel="stylesheet" href="css/moyenne.css"> -->
</head>
<body>
<header>
<!-- navbar -->
<div class=navbar>
<h1>CAMPUS CONNECT</h1>
<ul>
<a href="enseignant/accueil.jsp"> <li>Accueil</li></a>
<a href="${pageContext.request.contextPath}/ProgrammeSeance"> <li class="active">Seance</li></a>
<a href="${pageContext.request.contextPath}/NoteEns"> <li>Note</li></a>
<a > <li>Moyenne Etudiant</li></a>
</ul>
<form action="${pageContext.request.contextPath}/Deconnexion" method="get">
    <button type="submit" style="background:transparent;border:none; color:rgb(0, 128, 255);cursor:pointer">Déconnexion</button>
</form>

</div>
</header>

<!-- TABLEAU MOYENNE -->
<h1>Moyennes des etudiants</h1>
<div class="tableau">

<table>
<tr collapse="3">
<!-- <h2>Liste des resultats</h2> -->
</tr>
<tr>
    
    <th>NOM</th>
    <th>PRENOM</th>
    <th>MOYENNE</th>
        
</tr>

<%
List<MoyenneEtudiant> liste = (List<MoyenneEtudiant>) request.getAttribute("moyennes");

if(liste != null){
    for(	MoyenneEtudiant e : liste){
%>

<tr>
    <td ><%= e.getNom().toUpperCase()%></td>
    <td><%= e.getPrenom().toUpperCase() %></td>
    <td><%= e.getMoyenne() %></td>
    
    </tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">Aucune moyenne trouve</td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>