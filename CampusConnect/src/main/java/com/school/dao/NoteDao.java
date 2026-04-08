package com.school.dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.school.model.*;
public class NoteDao {
	private static final String INSERT_NOTE="INSERT INTO note (coefficient,note,Id_groupe,Id_etudiant) VALUES(?,?,?,?)";
	public void insertNote(Note note) throws SQLException {
		Connection con =ConnexionDao.getConnection();
		PreparedStatement stmt =con.prepareStatement(INSERT_NOTE);
		
		
		stmt.setInt(1,note.getCoef());
		stmt.setInt(2, note.getNote());
		stmt.setInt(3,note.getIdGroupe());
		stmt.setInt(4, note.getIdEtudiant());
	
		stmt.executeUpdate();
	}
	
	}


