
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.school.model.ReleverNote,com.school.model.Etudiant,com.school.model.Groupe"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="enseignant/css/note.css">
</head>
<body>
<header>
<!-- navbar -->
<div class=navbar>
<h1>CAMPUS CONNECT</h1>
<ul>
<a href="enseignant/accueil.jsp"> <li class="active">Accueil</li></a>
<a href="${pageContext.request.contextPath}/ProgrammeSeance"> <li>Seance</li></a>
<a > <li>Note</li></a>
<a  href="${pageContext.request.contextPath}/MoyenneEns"> <li>Moyenne Etudiant</li></a>
</ul>
<form action="${pageContext.request.contextPath}/Deconnexion" method="get">
    <button type="submit" style="background:transparent;border:none; color:rgb(0, 128, 255);cursor:pointer">Déconnexion</button>
</form>

</div>
</header>

  <button onclick="toggleForm()" class="new">Ajouter une Note</button>

<!-- tableau -->
<div class="tableau">
<table>
<tr>
    
    <th>NOM</th>
    <th>PRENOM</th>
     <th>COUR</th>
      <th>GROUPE</th>
      <th>notes</th>
    <th>MOYENNE FINALE</th>
        
</tr>

<%
List<ReleverNote> lister = (List<ReleverNote>) request.getAttribute("relever");

if(lister != null){
    for(	ReleverNote e : lister){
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


</div>

<!-- FORMULAIRE -->
        <div id="productForm" class="form-container">
            <div class="form-box">
              <h1>Ajouter une note</h1>
<h3>
<form method="post" action="NoteEns">

<input type="texte" required placeholder="note" name="note"/></br></br>
<input type="texte" required placeholder="coefficient" name="coef"/></br></br>

<label>Etudiant</label>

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

<label>Groupe</label>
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

 



<div class="space">
</br><button type="submit">VALIDER</button>
<button class="close-btn" onclick="toggleForm()">Fermer</button>
                </div>
</form>
</h3>
                
                
            </div>
       
<!-- JS DIRECT DANS JSP -->
<script>
function toggleForm() {
    let form = document.getElementById("productForm");
    form.style.display = (form.style.display === "flex") ? "none" : "flex";
}


</script>



</body>
</html>