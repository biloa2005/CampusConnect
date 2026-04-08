<%@ page language="java" contentType="text/html; charset=UTF-8"
     pageEncoding="UTF-8" import="java.util.*,com.school.model.Salle"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Liste des SALLES</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>TYPE SALLE</th>
    <th>CAPACITE</th>
    
   
</tr>

<%
List<Salle> liste = (List<Salle>) request.getAttribute("salles");

if(liste != null){
    for(Salle e : liste){
%>

<tr>
    
    <td><%= e.getIdSalle() %></td>
    <td><%= e.getType() %></td>
    <td><%= e.getCapacite() %></td>
       
</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="10">AucunE SALLE</td>
</tr>

<%
}
%>

</table>

</body>
</html>