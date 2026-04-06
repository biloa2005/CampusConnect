<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Enseignant,com.school.model.Salle,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Ajouter une nouvelle seance</h1>
<h3>
<form method="post" action="ServletSeance">
<input type="date" placeholder="12/10/2021" name="date"/></br></br>

<input type="time" placeholder="7:30" name="hDebut"/></br></br>
<input type="time" placeholder="12:30" name="hFin"/></br></br>


<select name="idSalle">
<%
List<Salle> liste = (List<Salle>) request.getAttribute("salles");

if(liste != null){
    for(Salle e : liste){
%>

<option value="<%=e.getIdSalle() %>"> <%=e.getType() %> </option>

<%
    }
}
%>
</select> 


<select name="idGroupe">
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


<select name="idProf">
<%
List<Enseignant> listee = (List<Enseignant>) request.getAttribute("enseignants");

if(listee != null){
    for(Enseignant f : listee){
%>

<option value="<%=f.getId() %>"> <%=f.getNom() %> <%=f.getPrenom() %> </option>

<%
    }
}
%>
</select></br></br>

<button type="submit">VALIDER</button>
</form>
</h3>
<p style="color:red"> ${message} </p>
</body>
</html>