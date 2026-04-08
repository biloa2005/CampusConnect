<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste Enseignant</title>
</head>
<body>

<h2>RELEVER NOTES</h2>

<table border="1">
<tr>
    
    <th>NOM</th>
    <th>PRENOM</th>
     <th>COUR</th>
      <th>GROUPE</th>
      <th>notes</th>
    <th>MOYENNE FINALE</th>
        
</tr>

<%
List<ReleverNote> liste = (List<ReleverNote>) request.getAttribute("relever");

if(liste != null){
    for(	ReleverNote e : liste){
%>

<tr>
    <td><%= e.getNom()%></td>
    <td><%= e.getPrenom() %></td>
     <td><%= e.getCour().toUpperCase() %></td>
 <td><%= e.getGroupe().toUpperCase() %></td>
    <td><%= e.getAllNote()%></td>
    <td><%= e.getMoyenne() %></td>
    
    </tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">Aucun Relever trouve</td>
</tr>

<%
}
%>

</table>

</body>
</html>