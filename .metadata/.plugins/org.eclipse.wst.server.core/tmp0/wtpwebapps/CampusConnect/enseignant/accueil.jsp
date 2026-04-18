<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="css/accueil.css">
</head>
<body>
<header>
<!-- navbar -->
<div class=navbar>
<h1>CAMPUS CONNECT</h1>
<ul>
<a > <li>Accueil</li></a>
<a href="${pageContext.request.contextPath}/ProgrammeEtudiant"> <li>Seance</li></a>
<a href="${pageContext.request.contextPath}/NoteEns"> <li>Note</li></a>
<a href="${pageContext.request.contextPath}/MoyenneEns"> <li>Moyenne Etudiant</li></a>
</ul>
<form action="${pageContext.request.contextPath}/Deconnexion" method="get">
    <button type="submit" style="background:transparent;border:none; color:rgb(0, 128, 255);cursor:pointer">Déconnexion</button>
</form>

</div>
</header>
<!-- heroes -->
<div class="hero">
<img class="image" src="image/im1.jpg" alt="hero">
<div class="textAcc">
<h1>Bienvenu dans votre espace d'enseignement</h1>
<p>chaque cour est une opportunite d'inspirer .Commencons!!!</p>
<div style="display:flex;justfy-content:space-between;margin-top:20px">
 <a href="${pageContext.request.contextPath}/ProgrammeEtudiant" style="text-decoration:none"><button style="color:rgb(255, 255, 255);border-color:rgb(0, 128, 192);cursor:pointer; border-radius: 26px;padding:10px 19px; background: rgb(0, 128, 255);display:flex;align-items:center;margin-right:10px;font-size:27px ">Seance</button></a>   
<a href="${pageContext.request.contextPath}/NoteEns" style="text-decoration:none"> <button style="color:rgb(0, 128, 255);border-color:rgb(255, 255, 255);cursor:pointer; border-radius: 26px;padding:10px 19px; background: rgb(255, 255, 255); display:flex;align-items:center;font-size:27px">Note</button></a>
</div>

</div>

</div>
</body>
</html>