<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Etudiant,com.school.model.Cour,com.school.model.Groupe,com.school.model.Inscription"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="etudiant/css/inscription.css"/>
</head>
<body>
<!-- <header> -->
<!-- navbar -->
 <div class=navbar>
<h1>CAMPUS CONNECT</h1>
<ul>
<a href="${pageContext.request.contextPath}/etudiant/accueil.jsp"> <li class="active">Accueil</li></a>

<a href="${pageContext.request.contextPath}/ProgrammeEtudiant"> <li>Seance</li></a>
<a href="${pageContext.request.contextPath}/InscriptionEleve"> <li>Inscription</li></a>
<a href="${pageContext.request.contextPath}/NoteEleve"> <li>relever</li></a>
</ul>
<form action="${pageContext.request.contextPath}/Deconnexion" method="get">
    <button type="submit" style="background:transparent;border:none; color:rgb(0, 128, 255);cursor:pointer">Déconnexion</button>
</form>
</div>
</header>
<div class="centre">
<div>

<form method="post" action="InscriptionEleve" class="for">
<h1 style="color:rgb(0, 128, 255)">Inscription</h1></br></br>
<label>dateInscription: </label></br></br>
<input type="date" placeholder="date" required name="date"/></br></br>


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
</br><button type="submit" style="background:rgb(0, 128, 255);padding:10px 20px; border-radius:6px; color:white">VALIDER</button>

                </div>
</form>
</div>
</div>
</body>
</html>