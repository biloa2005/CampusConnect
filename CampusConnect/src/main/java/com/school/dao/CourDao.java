package com.school.dao;
import com.school.model.*;
import java.util.*;
import com.school.model.Cour;
import java.sql.*;
public class CourDao {
	private static final String INSERT_COUR="INSERT INTO cour (code_cour,intituler,descriptioncour,heure) VALUES(?,?,?,?)";
	public void insertCour(Cour cour) throws SQLException {
		Connection con =ConnexionDao.getConnection();
		PreparedStatement stmt =con.prepareStatement(INSERT_COUR);
		stmt.setInt(1, cour.getCode());
		stmt.setString(2,cour.getIntituler());
		stmt.setString(3,cour.getDescription());
		stmt.setInt(4, cour.getHeure());
		stmt.executeUpdate();
	}
//afficher liste des cour
	public List<Cour> getAllCour(){
	List<Cour> liste= new ArrayList<>();
	try {
	Connection con=ConnexionDao.getConnection();
	Statement stmt=con.createStatement();
	String AFFICHE_AllCOUR="SELECT * FROM cour";
	ResultSet rs=stmt.executeQuery(AFFICHE_AllCOUR);
	while(rs.next()) {
		Cour c= new Cour(
				rs.getInt("code_cour"),
				rs.getString("descriptioncour"),
				rs.getString("intituler"),
				rs.getInt("heure")
				
				);
		liste.add(c);
	}
	}catch(Exception e) {
		e.printStackTrace();}
	return liste;
	}
	
}
