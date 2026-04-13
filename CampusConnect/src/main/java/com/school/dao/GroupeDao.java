package com.school.dao;
import com.school.model.*;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.*;
public class GroupeDao {
public boolean ajouterGroupe (Groupe groupe) throws SQLException {
	String AJOUTER_GROUPE="INSERT INTO groupe (Id_groupe,capacite_max,Id_proffesseur,code_cour,nom) VALUES(?,?,?,?,?)";
	
			Connection con=ConnexionDao.getConnection(); 
			PreparedStatement ps= con.prepareStatement(AJOUTER_GROUPE);
			
		
		ps.setInt(1, groupe.getIdGroupe());
		ps.setInt(2, groupe.getCapaciteMax());
		ps.setInt(3, groupe.geteResponsable());
		ps.setInt(4, groupe.getCour());
		ps.setString(5, groupe.getNom());
		return ps.executeUpdate()>0;
		
			
}
public List <Groupe> getAllGroupeCour() {
	List <Groupe> liste= new ArrayList <>();
	try {
		String allGroupe="SELECT * FROM groupe JOIN cour ON groupe.code_cour=cour.code_cour join proffesseur on proffesseur.Id_proffesseur=groupe.Id_proffesseur";
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		ResultSet rs=stmt.executeQuery(allGroupe);
		while(rs.next()) {
			Groupe groupe= new Groupe(
					
					rs.getInt("capacite_max"),
					rs.getString("groupe.nom"),
					rs.getString("proffesseur.nom"),
					rs.getString("intituler"),
					rs.getInt("Id_groupe")
					);
			liste.add(groupe);
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return liste;
}

//verifier si le groupe  n' est pas plein
//verifier conflit capaciter 
	public boolean checkCapaciteG(int Id_groupe) throws SQLException{
		String sql="SELECT capacite_max where Id_groupe=?";
		Connection con=ConnexionDao.getConnection();
		PreparedStatement ps=con.prepareStatement(sql);
		
		ps.setInt(2, Id_groupe);
		ResultSet rs=ps.executeQuery();
if(rs.next()){
	return rs.getInt("Id_groupe") < rs.getInt("Id_groupe")+1;
	
}else {		
return false;}
}

}
