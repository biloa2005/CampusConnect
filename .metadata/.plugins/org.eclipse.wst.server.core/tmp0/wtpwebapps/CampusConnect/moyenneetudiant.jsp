<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.MoyenneEtudiant"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste Enseignant</title>
</head>
<body>

<h2>Liste des enseignant</h2>

<table border="1">
<tr>
    
    <th>NOM</th>
    <th>PRENOM</th>
    <th>Moyenne</th>
        
</tr>

<%
List<MoyenneEtudiant> liste = (List<	MoyenneEtudiant>) request.getAttribute("moyennes");

if(liste != null){
    for(	MoyenneEtudiant e : liste){
%>

<tr>
    <td><%= e.getNom().toUpperCase()%></td>
    <td><%= e.getPrenom().toUpperCase() %></td>
    <td><%= e.getMoyenne() %></td>
    
    </tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">Aucun enseignant trouve</td>
</tr>

<%
}
%>

</table>

</body>
</html>