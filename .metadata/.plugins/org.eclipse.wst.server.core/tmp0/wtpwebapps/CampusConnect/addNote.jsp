<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste etudiants</title>
</head>
<body>

<h1>Ajouter une note</h1>
<h3>
<form method="post" action="ServletNote">

<input type="texte" required placeholder="note" name="note"/></br></br>
<input type="texte" required placeholder="coefficient" name="coef"/></br></br>



<select name="idEtudiant">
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


 <select name="idgroupe">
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

 
<button type="submit">VALIDER</button>
</form>
</h3>
</body>
</html>