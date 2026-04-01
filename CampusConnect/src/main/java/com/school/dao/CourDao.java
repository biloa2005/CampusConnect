package com.school.dao;
import com.school.model.*;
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

}
