package com.school.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import com.school.model.*;
import com.school.model.MoyenneEtudiant;

public class ReleverNoteDao {
/**
 * afficher relever de note de tout les eleve	
 * @return
 */
public List<ReleverNote> afficherRelever(){
	List<ReleverNote> liste=new ArrayList<>();
	try(Connection conn=ConnexionDao.getConnection();
			
	){
		String sql="SELECT e.nom,e.prenom,GROUP_CONCAT(n.note SEPARATOR ', ') AS allnotes,c.intituler,g.nom AS nomgroupe,AVG(n.note) AS moyenne FROM etudiant e JOIN note n ON e.Id_etudiant = n.Id_etudiant JOIN groupe g ON n.Id_groupe = g.Id_groupe JOIN cour c ON g.code_cour = c.code_cour GROUP BY e.Id_etudiant, e.nom, e.prenom, c.intituler, g.nom";
	PreparedStatement ps=conn.prepareStatement(sql);
	
	ResultSet rs=ps.executeQuery();
	while(rs.next()) {
		String nom=rs.getString("nom");
		String prenom=rs.getString("prenom");
		String cour=rs.getString("intituler");
		String groupe=rs.getString("nomgroupe");
		double moyenne=rs.getDouble("moyenne");
		String notes=rs.getString("allnotes");
		liste.add(new ReleverNote(nom,prenom,cour,groupe,moyenne,notes));
	}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return liste; 

}


public List<ReleverNote> afficherReleverEleve(int id){
	List<ReleverNote> liste=new ArrayList<>();
	try(Connection conn=ConnexionDao.getConnection();
			
	){
		String sql="SELECT e.nom, e.prenom,\r\n"
				+ "GROUP_CONCAT(n.note SEPARATOR ', ') AS allnotes,\r\n"
				+ "c.intituler,\r\n"
				+ "g.nom AS nomgroupe,\r\n"
				+ "AVG(n.note) AS moyenne\r\n"
				+ "FROM etudiant e\r\n"
				+ "JOIN note n ON e.Id_etudiant = n.Id_etudiant\r\n"
				+ "JOIN groupe g ON n.Id_groupe = g.Id_groupe\r\n"
				+ "JOIN cour c ON g.code_cour = c.code_cour\r\n"
				+ "WHERE e.Id_etudiant = ?   -- ✅ ici la condition\r\n"
				+ "GROUP BY e.Id_etudiant, e.nom, e.prenom, c.intituler, g.nom";
	PreparedStatement ps=conn.prepareStatement(sql);
	ps.setInt(1, id);
	ResultSet rs=ps.executeQuery();
	while(rs.next()) {
		String nom=rs.getString("nom");
		String prenom=rs.getString("prenom");
		String cour=rs.getString("intituler");
		String groupe=rs.getString("nomgroupe");
		double moyenne=rs.getDouble("moyenne");
		String notes=rs.getString("allnotes");
		liste.add(new ReleverNote(nom,prenom,cour,groupe,moyenne,notes));
	}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return liste; 

}

}
