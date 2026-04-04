package com.school.dao;
import java.sql.*;
import java.util.*;
import com.school.model.*;
import java.util.*;
import java.time.*;


import com.school.model.*;
public class EtudiantDao {
	
	//creer un n etudiant
private static final String INSERT_STUDENT="INSERT INTO etudiant(id_etudiant,email,nom,prenom,date_naissance,matricule,motpasse,annee,statut,filiere) VALUES (?,?,?,?,?,?,?,?,?,?)";
public void insertStudent(Etudiant etudiant) throws SQLException{
	Connection con= ConnexionDao.getConnection();
	PreparedStatement stmt= con.prepareStatement(INSERT_STUDENT);
	stmt.setInt(1, etudiant.getId());
	stmt.setString(2, etudiant.getEmail());
	stmt.setString(3, etudiant.getNom());
	stmt.setString(4, etudiant.getPrenom());
	stmt.setDate(5,java.sql.Date.valueOf(etudiant.getDateNaissance()));
	stmt.setString(6, etudiant.getMatricule());
	stmt.setString(7, etudiant.getPassword());
	stmt.setInt(8,etudiant.getAnneeEtude() );
	stmt.setString(9,etudiant.getStatut());
	stmt.setString(10,etudiant.getFiliere());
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

}
