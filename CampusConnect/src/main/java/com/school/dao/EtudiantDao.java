package com.school.dao;
import java.sql.*;
import java.util.*;
import com.school.model.*;
import java.util.*;
import java.time.*;


import com.school.model.*;
public class EtudiantDao {
	
	//creer un n etudiant
private static final String INSERT_STUDENT="INSERT INTO etudiant(email,nom,prenom,date_naissance,matricule,motpasse,annee,statut,filiere) VALUES (?,?,?,?,?,?,?,?,?)";
public void insertStudent(Etudiant etudiant) throws SQLException{
	Connection con= ConnexionDao.getConnection();
	PreparedStatement stmt= con.prepareStatement(INSERT_STUDENT);
	
	stmt.setString(1, etudiant.getEmail());
	stmt.setString(2, etudiant.getNom());
	stmt.setString(3, etudiant.getPrenom());
	stmt.setDate(4,java.sql.Date.valueOf(etudiant.getDateNaissance()));
	stmt.setString(5, etudiant.getMatricule());
	stmt.setString(6, etudiant.getPassword());
	stmt.setInt(7,etudiant.getAnneeEtude() );
	stmt.setString(8,etudiant.getStatut());
	stmt.setString(9,etudiant.getFiliere());
	stmt.executeUpdate();
	
	
}
//afficher tout les etudiant
public List <Etudiant> getAllEtudiant(){
	List<Etudiant> liste= new ArrayList<>();
	try {
		Connection con=	ConnexionDao.getConnection();
		String AFFICHAGE_SQL="SELECT * FROM etudiant";
		Statement st=con.createStatement();
		ResultSet rs=st.executeQuery(AFFICHAGE_SQL);
		while(rs.next()) {
			Etudiant e=new Etudiant(
					rs.getString("matricule"),
					rs.getString("statut"),
					rs.getString("email"),
					rs.getDate("date_naissance").toLocalDate(),
					rs.getString("nom"),
					rs.getInt("Id_etudiant"),
					rs.getInt("annee"),
					rs.getString("filiere"),
					rs.getString("prenom"),
					rs.getString("motpasse")
					);
			liste.add(e);
		}
		con.close();
	}catch(Exception error){
		error.printStackTrace();
	}
	return liste;
	
} 

//suprimer un etudiant
public void deleteEtudiant(int id) {
	try(
			Connection con= ConnexionDao.getConnection();
			PreparedStatement ps=con.prepareStatement(("DELETE FROM etudiant WHERE id=?"));
			){
		ps.setInt(1, id);
		ps.executeUpdate();
	}catch(Exception e) {
		e.printStackTrace();
	}
}
//modification
public Etudiant getEtudiantById(int id) {
	Etudiant e =null;
	try(Connection con=ConnexionDao.getConnection();
			PreparedStatement ps=con.prepareStatement("SELECT * FROM etudiant WHERE id=?")
			){
		ps.setInt(1, id);
		ResultSet rs=ps.executeQuery();
		if(rs.next()) {
			e=new Etudiant(
					rs.getString("matricule"),
					rs.getString("statut"),
					rs.getString("email"),
					rs.getDate("date_naissance").toLocalDate(),
					rs.getString("nom"),
					rs.getInt("Id_etudiant"),
					rs.getInt("annee"),
					rs.getString("filiere"),
					rs.getString("prenom"),
					rs.getString("motpasse")
					);
		}
		
	}catch(Exception ex){
		ex.printStackTrace();
	}
	return e;
		
	}
//ACTUALISER
public void updateEtudiant(Etudiant e) {
	try(Connection con=ConnexionDao.getConnection();
			PreparedStatement ps= con.prepareStatement("UPDATE eutudiant SET matricule=?,statut=?,email=?,date_naissance=?,Id_etudiant=?,annee=?,filiere=?,prenom=?,motpasse=?");
			){
ps.setString(1,e.getNom());
ps.setString(2, e.getMatricule());
ps.setString(3, e.getStatut());
ps.setString(4,e.getEmail());
ps.setDate(5,java.sql.Date.valueOf(e.getDateNaissance()) );
ps.setString(6, e.getMatricule());
ps.setString(7, e.getPassword());
ps.setInt(8,e.getAnneeEtude() );
ps.setString(9,e.getStatut());
ps.setString(10,e.getFiliere());
ps.executeUpdate();

	}catch(Exception error) {
		error.printStackTrace();
	}
}


public List <Etudiant> getListeEtudiantInscrit() {
	List <Etudiant> liste= new ArrayList <>();
	try {
		String ALLINSCRIT="SELECT * FROM etudiant JOIN inscription ON etudiant.Id_etudiant=inscription.Id_etudiant ";
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		ResultSet rs=stmt.executeQuery(ALLINSCRIT);
		while(rs.next()) {
			Etudiant etudiant= new Etudiant(
					rs.getString("matricule"),
					rs.getString("statut"),
					rs.getString("email"),
					rs.getDate("date_naissance").toLocalDate(),
					rs.getString("nom"),
					rs.getInt("Id_etudiant"),
					rs.getInt("annee"),
					rs.getString("filiere"),
					rs.getString("prenom"),
					rs.getString("motpasse")
					
					);
			liste.add(etudiant);
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return liste;
}


}


