package com.school.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.school.model.*;
import com.school.model.Cour;

public class SalleDao {
	private static final String INSERT_COUR="INSERT INTO salle (capaciter,type,nom) VALUES(?,?,?)";
	public void insertSalle(Salle salle) throws SQLException {
		Connection con =ConnexionDao.getConnection();
		PreparedStatement stmt =con.prepareStatement(INSERT_COUR);
		stmt.setInt(1, salle.getCapacite());
		stmt.setString(2,salle.getType());
		
		stmt.setString(3,salle.getNomSalle());
		stmt.executeUpdate();
	}
	
	//afficher liste des cour
		public List<Salle> getAllSalle(){
		List<Salle> liste= new ArrayList<>();
		try {
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		String AFFICHE_AllSALLE="SELECT * FROM salle";
		ResultSet rs=stmt.executeQuery(AFFICHE_AllSALLE);
		while(rs.next()) {
			Salle c= new Salle(
					rs.getString("type"),
					rs.getInt("capaciter"),
					rs.getString("Id_salle"),
					rs.getString("nom")
					
					
					);
			liste.add(c);
		}
		}catch(Exception e) {
			e.printStackTrace();}
		return liste;
		}

}
