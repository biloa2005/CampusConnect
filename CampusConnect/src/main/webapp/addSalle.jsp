<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Ajouter une nouvelle Salle</h1>
<h3>
<form method="post" action="ServletSalle">
<input type="texte" placeholder="capaciter salle" required name="capaciter"/></br></br>

<input type="texte" required placeholder="identifiant salle" name="id"/></br></br>
<select name="type" required>
    <option value="Amphi theatre">Amphi theatre</option>
    <option value="Salle de tp">Salle de tp</option>
    <option value="Salle classique">Salle classique</option>
</select></br></br>
<button type="submit">VALIDER</button>
</form>
</h3>
</body>
</html>