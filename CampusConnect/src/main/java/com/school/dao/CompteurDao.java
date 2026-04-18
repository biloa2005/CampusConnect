package com.school.dao;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.school.model.Compteur;
import com.school.model.Etudiant;

public class CompteurDao {
	/**
	 * COMPTER LE NOMBRE D ENSEIGNANT
	 */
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
	
	/**
	 * COMPTER LE NOMBRE D ETUDIANT
	 */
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
	
	/**
	 * COMPTER LE NOMBRE DE COUR
	 */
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
	
	/**
	 * COMPTER LE NOMBRE DE SEANCE
	 */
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
	/**
	 * COMPTER LE NOMBRE D INSCRIPTION
	 */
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
