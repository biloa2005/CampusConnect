<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Enseignant,com.school.model.Salle,com.school.model.Groupe,com.school.model.Seance"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<link rel="stylesheet" href="enseignant/css/seanc.css">
</head>
<body>
<header>
<!-- navbar -->
<div class=navbar>
<h1>CAMPUS CONNECT</h1>
<ul>
<a href="etudiant/accueil.jsp"> <li>Accueil</li></a>

<a href="${pageContext.request.contextPath}/ProgrammeEtudiant"> <li>Seance</li></a>
<a href="${pageContext.request.contextPath}/InscriptionEleve"> <li >Inscription</li></a>
<a href="${pageContext.request.contextPath}/NoteEleve"> <li>relever</li></a>
</ul>
<form action="${pageContext.request.contextPath}/Deconnexion" method="get">
    <button type="submit" style="background:transparent;border:none; color:rgb(0, 128, 255);cursor:pointer">Déconnexion</button>
</form>
</div>
</header>
<!-- heroes -->
<!-- grille seance -->
<div style="background:rgb(192, 192, 192)">
<h1>SEANCE PROGRAMMER</h1>
<div class="cards">
  <%
List<Seance> listeS = (List<Seance>) request.getAttribute("seances");

if(listeS != null){
    for(Seance e : listeS){
%>


<div class="card" style="background:rgb(255, 255, 255)">         
<p><span class=progr>SEANCE</span></br></br></br></p>
<div class="space">
    <p> NOM GROUPE: </br></br><span class=prog><%=e.getNomGroupe() %></span> </p>
    <p> NOM PROFESSEUR </br></br><span class=prog> <%= e.getNomProf().toUpperCase() %></span></p>
    
    </div>
    <hr>
    <div class="space">
    <p> NOM SALLE:  </br><span class=prog><%= e.getNomSalle() %></span></p>
    <p> DATE:  </br></br><span class=prog> <%= e.getDate() %></span></p>
    </div>
    <hr>
    <div class="space">
    
    <p> HEURE DE DEBUT: </br></br> <span class=prog><%= e.getHeureDebut() %></span></p>
    <p> Heure DE FIN </br></br> <span class=prog><%= e.getHeureFin() %></span></p>
    </div>
</div>
<%
    }
    }else {
%>
<div class="card">
pas de seances
</div>
<%
}
%>
           
           </div>
        
</div>
       


</body>
</html>