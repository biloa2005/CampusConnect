<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Enseignant"%>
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
    <th>ID</th>
    <th>NOM</th>
    <th>PRENOM</th>
    <th>STATUT</th>
    <th>DEPARTEMENT</th>
    <th>DATE D'EMBAUCHE</th>
    <th>EMAIL</th>
    <th>TELEPHONE</th>
    <th>STATUT</th>
    <th>MOT DE PASSE</th>
</tr>

<%
List<Enseignant> liste = (List<Enseignant>) request.getAttribute("enseignants");

if(liste != null){
    for(Enseignant e : liste){
%>

<tr>
    <td><%= e.getId() %></td>
    <td><%= e.getNom().toUpperCase() %></td>
    <td><%= e.getPrenom().toUpperCase() %></td>
    <td><%= e.getStatut() %></td>
    <td><%= e.getDepartement() %></td>
    <td><%= e.getDateNaissance() %></td>
    <td><%= e.getEmail() %></td>
    <td><%= e.getTelephone() %></td>
    <td><%= e.getPassword() %></td>
    <td><%= e.getPassword() %></td>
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