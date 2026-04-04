package com.school.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import com.school.model.*;


public class EnseignantDao {
	private static final String INSERT_PROF="INSERT INTO proffesseur(Id_proffesseur,email,nom,prenom,date_naissance,motpasse,departement,telephone,statut) VALUES (?,?,?,?,?,?,?,?,?)";
	public void insertEnseignant(Enseignant enseignant) throws SQLException{
		Connection con= ConnexionDao.getConnection();
		PreparedStatement stmt= con.prepareStatement(INSERT_PROF);
		stmt.setInt(1, enseignant.getId());
		stmt.setString(2, enseignant.getEmail());
		stmt.setString(3, enseignant.getNom());
		stmt.setString(4, enseignant.getPrenom());
		stmt.setDate(5,java.sql.Date.valueOf(enseignant.getDateNaissance()));
		stmt.setString(6, enseignant.getPassword());
		stmt.setString(7, enseignant.getDepartement());
		stmt.setInt(8,enseignant.getTelephone());
		stmt.setString(9,enseignant.getStatut());
		
		stmt.executeUpdate();
		
		
	}
}
