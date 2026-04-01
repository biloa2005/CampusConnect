<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Ajouter un nouvelle cour</h1>
<h3>
<form method="post" action="ServletCour">
<input type="text" placeholder="intituler" name="intituler"/></br></br>
<textarea placeholder="description du cour..." name="description"/></textarea></br></br>
<input type="texte" placeholder="code cour EX:1236" name="code"/></br></br>
<input type="text" placeholder="nombre d'heure Ex:12" name="heure"/></br></br>
<button type="submit">VALIDER</button>
</form>
</h3>
</body>
</html>