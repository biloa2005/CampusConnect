package com.school.dao;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.school.model.Compteur;
import com.school.model.Etudiant;

public class CompteurDao {
	public List<Compteur> getNbEnseignant(){
		List<Compteur> liste=new ArrayList<>();
		
		try {
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		String AFFICHE_NB="SELECT COUNT(*) AS nb FROM proffesseur";
		ResultSet rs=stmt.executeQuery(AFFICHE_NB);
		while(rs.next()) {
		Compteur co=new Compteur(rs.getInt("nb"));
		liste.add(co);
			
		}
		}catch(Exception e) {
			e.printStackTrace();
			}
		return liste;
		}
	
	public List<Compteur> getNbEtudiant(){
		List<Compteur> liste=new ArrayList<>();
		
		try {
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		String AFFICHE_NB="SELECT COUNT(*) AS nb FROM etudiant";
		ResultSet rs=stmt.executeQuery(AFFICHE_NB);
		while(rs.next()) {
			Compteur co=new Compteur(rs.getInt("nb"));
		liste.add(co);
			
		}
		}catch(Exception e) {
			e.printStackTrace();
			}
		return liste;
		}
	
	
	public List<Compteur> getNbCour(){
		List<Compteur> liste=new ArrayList<>();
		
		try {
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		String AFFICHE_NB="SELECT COUNT(*) AS nb FROM cour";
		ResultSet rs=stmt.executeQuery(AFFICHE_NB);
		while(rs.next()) {
			Compteur co=new Compteur(rs.getInt("nb"));
		liste.add(co);
			
		}
		}catch(Exception e) {
			e.printStackTrace();
			}
		return liste;
		}
	
	
	public List<Compteur> getNbSeance(){
		List<Compteur> liste=new ArrayList<>();
		
		try {
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		String AFFICHE_NB="SELECT COUNT(*) AS nb FROM seance";
		ResultSet rs=stmt.executeQuery(AFFICHE_NB);
		while(rs.next()) {
			Compteur co=new Compteur(rs.getInt("nb"));
		liste.add(co);
			
		}
		}catch(Exception e) {
			e.printStackTrace();
			}
		return liste;
		}
	public List<Compteur> getNbInscrit(){
		List<Compteur> liste=new ArrayList<>();
		
		try {
		Connection con=ConnexionDao.getConnection();
		Statement stmt=con.createStatement();
		String AFFICHE_NB="SELECT COUNT(*) AS nb FROM inscription";
		ResultSet rs=stmt.executeQuery(AFFICHE_NB);
		while(rs.next()) {
			Compteur co=new Compteur(rs.getInt("nb"));
		liste.add(co);
			
		}
		}catch(Exception e) {
			e.printStackTrace();
			}
		return liste;
		}
}
