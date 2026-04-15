package com.school.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;
import com.school.model.Etudiant;
import com.school.model.MoyenneEtudiant;

public class MoyenneEtudiantDao {
	/**
	 * moyenne de tout les etudiant
	 * @return
	 */
	public List<MoyenneEtudiant> calculMoyenneGenerale() {
		List<MoyenneEtudiant> liste=new ArrayList<>();
		try(Connection conn=ConnexionDao.getConnection();
				
		){
			String sql="SELECT e.nom,e.prenom, AVG(n.note) AS moyenne FROM etudiant e JOIN note n ON e.Id_etudiant=n.Id_etudiant GROUP BY e.Id_etudiant, e.nom, e.prenom ";
		PreparedStatement ps=conn.prepareStatement(sql);
		
		ResultSet rs=ps.executeQuery();
		while(rs.next()) {
			String nom=rs.getString("nom");
			String prenom=rs.getString("prenom");
			double moyenne=rs.getDouble("moyenne");
			liste.add(new MoyenneEtudiant(moyenne,nom,prenom));
		}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return liste;
		}

/**
 * moyenne d' un etudiant
 * @param id
 * @return
 */
	public List<MoyenneEtudiant> calculMoyenneGeneraleEleve(int id) {
		List<MoyenneEtudiant> liste=new ArrayList<>();
		try(Connection conn=ConnexionDao.getConnection();
				
		){
			String sql="SELECT e.nom,e.prenom, AVG(n.note) AS moyenne FROM etudiant e JOIN note n ON e.Id_etudiant=n.Id_etudiant where e.Id_etudiant=?  GROUP BY e.Id_etudiant, e.nom, e.prenom ";
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setInt(1, id);
		ResultSet rs=ps.executeQuery();
		while(rs.next()) {
			String nom=rs.getString("nom");
			String prenom=rs.getString("prenom");
			double moyenne=rs.getDouble("moyenne");
			liste.add(new MoyenneEtudiant(moyenne,nom,prenom));
		}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return liste;
		}

}
