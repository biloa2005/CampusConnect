<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Ajouter une nouvelle Salle</h1>
<h3>
<form method="post" action="ServletInscription">
<input type="date" placeholder="date" required name="date"/></br></br>
<input type="texte" required placeholder="id" name="id"/></br></br>
<select name="cour">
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

<button type="submit">VALIDER</button>
</form>
</h3>

</body>
</html>