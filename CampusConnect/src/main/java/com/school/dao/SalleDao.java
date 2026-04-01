package com.school.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import com.school.model.*;
import com.school.model.Cour;

public class SalleDao {
	private static final String INSERT_COUR="INSERT INTO salle (capaciter,type,Id_salle) VALUES(?,?,?)";
	public void insertSalle(Salle salle) throws SQLException {
		Connection con =ConnexionDao.getConnection();
		PreparedStatement stmt =con.prepareStatement(INSERT_COUR);
		stmt.setInt(1, salle.getCapacite());
		stmt.setString(2,salle.getType());
		stmt.setString(3,salle.getIdSalle());
		
		stmt.executeUpdate();
	}
}
