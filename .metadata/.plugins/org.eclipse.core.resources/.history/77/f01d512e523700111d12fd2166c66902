package com.school.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CrudDao {
	//suprimer un etudiant
	public void deleteEtudiant(int id) {
		try(
				Connection con= ConnexionDao.getConnection();
				PreparedStatement ps=con.prepareStatement(("DELETE FROM etudiant WHERE Id_etudiant=?"));
				){
			ps.setInt(1, id);
			ps.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	//suprimer un enseignant
		public void deleteEnseignant(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement(("DELETE FROM proffesseur WHERE id=?"));
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		
}
