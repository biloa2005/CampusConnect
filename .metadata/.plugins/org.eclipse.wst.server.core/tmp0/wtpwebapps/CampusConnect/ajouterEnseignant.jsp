<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<h1>Ajouter un nouvelle enseignant</h1>
<h3>
<form method="post" action="ServletEnseignant">
<input type="text" placeholder="nom" name="name" required/></br></br>
<input type="text" placeholder="prenom" name="prenom" required/></br></br>
<input type="email" placeholder="email" name="email" required/></br></br>
<input type="text" placeholder="numero telephone" name="telephone"  required/></br></br>
<input type="text" placeholder="id" name="id" required/></br></br>
<input type="texte" placeholder="password" name="password" required/></br></br>
<input type="date" placeholder="dateNaissance" name="dateNaissance" required/></br></br>
<input type="text" placeholder="departement" name="departement" required/></br></br>
<input type="text" placeholder="annee academique" name="anneeEtude" required/></br></br>
<select name="statut" required>
<option  value="permanant" >permanant</option>
<option  value="vacataire" >vacataire</option>

<select></br></br>


<button type="submit">VALIDER</button>
</form>
</h3>

</body>
</html>