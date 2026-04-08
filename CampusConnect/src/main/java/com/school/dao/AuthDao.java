package com.school.dao;
import java.sql.PreparedStatement;

import com.school.*;
import com.school.model.*;
import java.sql.*;
public class AuthDao {

    public User login(String email, String password) {
        User user = null;

        try (Connection conn = ConnexionDao.getConnection()) {

            // 🔴 1. Vérifier ADMIN
            String sqlAdmin = "SELECT * FROM administrateur WHERE email=? AND motpasse=?";
            PreparedStatement psAdmin = conn.prepareStatement(sqlAdmin);
            psAdmin.setString(1, email);
            psAdmin.setString(2, password);

            ResultSet rsAdmin = psAdmin.executeQuery();

            if (rsAdmin.next()) {
                user = new User();
                user.setId(rsAdmin.getInt("id"));
                user.setEmail(rsAdmin.getString("email"));
                user.setRole("ADMIN");
                return user;
            }

            // 🔵 2. Vérifier ENSEIGNANT
            String sqlEns = "SELECT * FROM proffesseur WHERE email=? AND motpasse=?";
            PreparedStatement psEns = conn.prepareStatement(sqlEns);
            psEns.setString(1, email);
            psEns.setString(2, password);

            ResultSet rsEns = psEns.executeQuery();

            if (rsEns.next()) {
                user = new User();
                user.setId(rsEns.getInt("Id_proffesseur"));
                user.setEmail(rsEns.getString("email"));
                user.setRole("ENSEIGNANT");
                return user;
            }

            // 🟢 3. Vérifier ELEVE
            String sqlEleve = "SELECT * FROM etudiant WHERE email=? AND motpasse=?";
            PreparedStatement psEleve = conn.prepareStatement(sqlEleve);
            psEleve.setString(1, email);
            psEleve.setString(2, password);

            ResultSet rsEleve = psEleve.executeQuery();

            if (rsEleve.next()) {
                user = new User();
                user.setId(rsEleve.getInt("Id_etudiant"));
                user.setEmail(rsEleve.getString("email"));
                user.setRole("ELEVE");
                return user;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}