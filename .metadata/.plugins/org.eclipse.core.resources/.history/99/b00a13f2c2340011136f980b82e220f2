<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Cour,com.school.model.Enseignant"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Ajouter un nouvelle groupe</h1>
<h3>
<form method="post" action="ServletGroupe">
<input type="text" placeholder="nom du groupe" name="nom">
<input type="text" placeholder="capacite" name="capacite">

<input type="text" placeholder="code du groupe" name="codeG">

<select name="cour">
<%
List<Cour> liste = (List<Cour>) request.getAttribute("cours");

if(liste != null){
    for(Cour e : liste){
%>

<option value="<%=e.getCode() %>"> <%=e.getIntituler() %> </option>

<%
    }
}
%>
</select> 
<select name="responsable">
<%
List<Enseignant> listee = (List<Enseignant>) request.getAttribute("enseignants");

if(listee != null){
    for(Enseignant e : listee){
%>

<option value="<%=e.getId() %>"> <%=e.getNom() %> </option>

<%
    }
}
%>
</select> 
<button type="submit">VALIDER</button>
<p style="color:red"> ${message} </p>
</form>
</h3>
</body>
</html>