package com.school.dao;
import com.school.model.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class InscriptionDao {
private final static String INSCRIRE_ETUDIANT="INSERT INTO inscription (date_inscription,Id_etudiant,Id_groupe) VALUES (?,?,?)";
//verifie que le groupe est pas plein
public boolean estGroupePlein(int idGroupe) throws SQLException {
    String sql = "SELECT (SELECT COUNT(*) FROM inscription WHERE Id_groupe = ?) AS inscrits, " +
                 "       (SELECT capacite_max FROM groupe WHERE Id_groupe = ?) AS max";
    
    try (Connection con = ConnexionDao.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        
        ps.setInt(1, idGroupe);
        ps.setInt(2, idGroupe);
        
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                int inscrits = rs.getInt("inscrits");
                int max = rs.getInt("max");
                return inscrits >= max; // Retourne vrai si on a atteint ou dépassé la limite
            }
        }
    }
 
    return false;
}

//  inscrire 
public boolean inscrireEleve(Inscription inscription){
	try {
        // 1. Vérifier d'abord si le groupe est plein
        if (estGroupePlein(inscription.getId_groupe())) {
            System.out.println("Erreur : Le groupe est complet.");
            return false;
        }

    try(Connection con = ConnexionDao.getConnection();
            PreparedStatement ps = con.prepareStatement(INSCRIRE_ETUDIANT)){
    	
    	
        ps.setDate(1, java.sql.Date.valueOf(inscription.getDateInscription()));
        ps.setInt(2, inscription.getId_etudiant());
        ps.setInt(3, inscription.getId_groupe());
       return  ps.executeUpdate()>0;
        
    }} catch (Exception error) {
        error.printStackTrace();
         return false;
    }
    
}
// all etudiant inscrit
public List <Inscription> getAllInscrit() {
	List <Inscription> liste= new ArrayList <>();
	try {
		String all="SELECT e.nom,g.nom as nomGroupe,e.prenom,date_inscription FROM inscription i join etudiant e on i.Id_etudiant=e.Id_etudiant join groupe g on g.Id_groupe=i.Id_groupe  ";
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		ResultSet rs=stmt.executeQuery(all);
		while(rs.next()) {
			Inscription inscrit= new Inscription(
					
					rs.getDate("date_inscription").toLocalDate(),
					rs.getString("nom"),
					rs.getString("prenom"),
					rs.getString("nomGroupe")
					);
			liste.add(inscrit);
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return liste;
}


}
