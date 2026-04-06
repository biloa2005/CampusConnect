package com.school.dao;
import com.school.model.*;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.*;
public class GroupeDao {
public void ajouterGroupe (Groupe groupe) {
	String AJOUTER_GROUPE="INSERT INTO groupe (Id_groupe,capacite_max,Id_proffesseur,code_cour,nom) VALUES(?,?,?,?,?)";
	try( 
			Connection con=ConnexionDao.getConnection(); 
			PreparedStatement ps= con.prepareStatement(AJOUTER_GROUPE);
			){
		ps.setInt(1, groupe.getIdGroupe());
		ps.setInt(2, groupe.getCapaciteMax());
		ps.setInt(3, groupe.geteResponsable());
		ps.setInt(4, groupe.getCour());
		ps.setString(5, groupe.getNom());
		ps.executeUpdate();
		
		
	}catch(Exception e) {
		e.printStackTrace();
	}
	
}
}
