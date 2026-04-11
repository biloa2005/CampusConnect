<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Cour"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Liste des cours</h2>

<table border="1">
<tr>
    <th>INTITULER</th>
    <th>DESCRIPTION</th>
    <th>NOMBRE D'HEURE DU COUR</th>
    <th>CODE DU COUR</th>
   
</tr>

<%
List<Cour> liste = (List<Cour>) request.getAttribute("cours");

if(liste != null){
    for(Cour e : liste){
%>

<tr>
    
    <td style="background:rgb(128, 0, 255); border-radius:15px padding:10px "><%= e.getIntituler() %></td>
    <td><%= e.getDescription() %></td>
    <td><%= e.getHeure() %> heure</td>
    <td><%= e.getCode() %></td>
   
</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">Aucun etudiant trouve</td>
</tr>

<%
}
%>

</table>

</body>
</html>