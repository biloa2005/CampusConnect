package com.school.dao;
import com.school.model.*;
import java.sql.*;
public class InscriptionDao {
private final static String INSCRIRE_ETUDIANT="INSERT INTO inscription (date_Inscription,Id_etudiant,Id_groupe) VALUES (?,?,?)";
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

// Modifie aussi ta méthode inscrire pour renvoyer un boolean
public boolean inscrire(Inscription inscription) {
    try (Connection con = ConnexionDao.getConnection();
         PreparedStatement ps = con.prepareStatement(INSCRIRE_ETUDIANT)) {
        
        // Vérification avant insertion
        if (estGroupePlein(inscription.getId_groupe())) {
            return false; 
        }

       
        ps.setDate(1, java.sql.Date.valueOf(inscription.getDateInscription()));
        ps.setInt(2, inscription.getId_etudiant());
        ps.setInt(3, inscription.getId_groupe());
        
        return ps.executeUpdate() > 0;
    } catch (Exception error) {
        error.printStackTrace();
        return false;
    }
}

}
