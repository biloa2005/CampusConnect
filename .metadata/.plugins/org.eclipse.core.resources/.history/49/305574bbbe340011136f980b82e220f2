<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.school.model.Etudiant,com.school.model.Cour,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>inscrire</h1>
<h3>
<form method="post" action="ServletInscription">
<input type="date" placeholder="date" required name="date"/></br></br>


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


<select name="id">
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


<select name="">
<%
List<Cour> list = (List<Cour>) request.getAttribute("cours");

if(list != null){
    for(Cour f : list){
%>

<option value="<%=f.getCode() %>"> <%=f.getIntituler() %> </option>

<%
    }
}
%>
</select> 
<button type="submit">VALIDER</button>
</form>
</h3>
--faire un tableau de cour et de groupe;
</body>
</html>