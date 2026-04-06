package com.school.dao;
import java.util.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.school.model.*;


public class EnseignantDao {
	private static final String INSERT_PROF="INSERT INTO proffesseur(email,nom,prenom,date_naissance,motpasse,departement,telephone,statut) VALUES (?,?,?,?,?,?,?,?)";
	private static final String ALL_PROF="SELECT* FROM proffesseur";
	public void insertEnseignant(Enseignant enseignant) throws SQLException{
		Connection con= ConnexionDao.getConnection();
		PreparedStatement stmt= con.prepareStatement(INSERT_PROF);
		
		stmt.setString(1, enseignant.getEmail());
		stmt.setString(2, enseignant.getNom());
		stmt.setString(3, enseignant.getPrenom());
		stmt.setDate(4,java.sql.Date.valueOf(enseignant.getDateNaissance()));
		stmt.setString(5, enseignant.getPassword());
		stmt.setString(6, enseignant.getDepartement());
		stmt.setInt(7,enseignant.getTelephone());
		stmt.setString(8,enseignant.getStatut());
		
		stmt.executeUpdate();
		
		
	}
	
	public List<Enseignant> allEnseignant(){
		List<Enseignant> liste=new ArrayList<>();
		try(
				Connection con=ConnexionDao.getConnection();
			Statement st = con.createStatement();
				ResultSet rs= st.executeQuery(ALL_PROF);
				){
			
			while(rs.next()){
				Enseignant s=new Enseignant(
						rs.getString("statut"),
						rs.getString("email"),
						rs.getDate("date_naissance").toLocalDate(),
						rs.getString("nom"),
						rs.getString("departement"),
						rs.getInt("Id_proffesseur"),
						rs.getString("prenom"),
						rs.getString("motpasse"),
						rs.getInt("telephone")
						);
				liste.add(s);
			}
			
	}catch(Exception e) {
		e.printStackTrace();
	} 
		return liste;
}
}