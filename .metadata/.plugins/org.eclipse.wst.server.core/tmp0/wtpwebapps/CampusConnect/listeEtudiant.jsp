<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste etudiants</title>
</head>
<body>

<h2>Liste des etudiants</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>NOM</th>
    <th>PRENOM</th>
    <th>MATRICULE</th>
    <th>FILIERE</th>
    <th>DATE DE NAISSANCE</th>
    <th>EMAIL</th>
    <th>ANNEE D'ETUDE</th>
    <th>STATUT</th>
    <th>MOT DE PASSE</th>
</tr>

<%
List<Etudiant> liste = (List<Etudiant>) request.getAttribute("etudiants");

if(liste != null){
    for(Etudiant e : liste){
%>

<tr>
    <td><%= e.getId() %></td>
    <td><%= e.getNom() %></td>
    <td><%= e.getPrenom() %></td>
    <td><%= e.getMatricule() %></td>
    <td><%= e.getFiliere() %></td>
    <td><%= e.getDateNaissance() %></td>
    <td><%= e.getEmail() %></td>
    <td><%= e.getAnneeEtude() %></td>
    <td><%= e.getStatut() %></td>
    <td><%= e.getPassword() %></td>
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