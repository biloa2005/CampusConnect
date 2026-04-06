package com.school.dao;
import com.school.model.*;
import java.sql.*;
public class InscriptionDao {
private final static String INSCRIRE_ETUDIANT="INSERT INTO inscription (Id_inscription,dateInscription,Id_etudiant,Id_groupe) VALUES (?,?,?,?)";
public void inscrire(Inscription inscription) {
	try(
			Connection con=ConnexionDao.getConnection();
			PreparedStatement ps=con.prepareStatement(INSCRIRE_ETUDIANT);
			) {
	ps.setInt(1,inscription.getId_inscription());
	ps.setDate(2, java.sql.Date.valueOf(inscription.getDateInscription()));
	ps.setInt(3,inscription.getId_etudiant());
	ps.setInt(3,inscription.getId_groupe());
	ps.executeUpdate();
	}catch(Exception error) {
				error.printStackTrace();
			}
}
}
