<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Ajouter un nouvelle etudiant</h1>
<h3>
<form method="post" action="ServletStudent">
<input type="text" placeholder="nom" name="name"/></br></br>
<input type="text" placeholder="prenom" name="prenom"/></br></br>
<input type="email" placeholder="email" name="email"/></br></br>
<input type="text" placeholder="matricule" name="matricule"/></br></br>
<input type="text" placeholder="id" name="id"/></br></br>
<input type="texte" placeholder="password" name="password"/></br></br>
<input type="date" placeholder="dateNaissance" name="dateNaissance"/></br></br>
<input type="text" placeholder="filiere" name="filiere"/></br></br>
<input type="text" placeholder="annee academique" name="anneeEtude"/></br></br>
<input type="text" placeholder="statut" name="statut"/></br></br>
<button type="submit">VALIDER</button>
</form>
</h3>
</body>
</html>