package com.school.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CrudDao {
	
	//suprimer les Notes
		public void deleteNotes(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement(("DELETE FROM note WHERE Id_etudiant=?"));
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
	//suprimer une inscription
		public void deleteInscription(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement(("DELETE FROM inscription WHERE Id_etudiant=?"));
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
	//suprimer un etudiant
	public void deleteEtudiant(int id) {
		try(
				Connection con= ConnexionDao.getConnection();
				PreparedStatement ps=con.prepareStatement(("DELETE FROM etudiant WHERE Id_etudiant=?"));
				){
			deleteNotes(id);
			deleteInscription(id);
			ps.setInt(1, id);
			ps.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	/**
	 * supprimer un enseignant
	 * @param id
	 */
		public void deleteEnseignant(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement("DELETE FROM proffesseur WHERE Id_proffesseur=?"))
			{
				deleteSeance(id);
						deleteNoteByIdEnseignant(id);
						deleteInscriptionByIdEnseignant(id);
						deleteGroupe(id);
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		/**
		 * supprimer une seance a partir de l ider de l enseignant
		 * 
		 */
		public void deleteSeance(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement(("DELETE FROM seance WHERE Id_proffesseur=?"));
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
			
		}
		
		/**
		 * supprimer un groupe a partir de l idee de l enseignant
		 */		
		public void deleteGroupe(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement("DELETE FROM groupe WHERE Id_proffesseur=?");
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		/**
		 * supprimer note  a partir de l idee de l enseignant
		 */		
		public void deleteNoteByIdEnseignant(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement("DELETE FROM note WHERE Id_groupe IN (SELECT Id_groupe FROM groupe WHERE Id_proffesseur = ?)");
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		
		/**
		 * supprimer inscription  a partir de l idee de l enseignant
		 */		
		public void deleteInscriptionByIdEnseignant(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement("DELETE FROM inscription WHERE Id_groupe IN (SELECT Id_groupe FROM groupe WHERE Id_proffesseur =?)");
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		
		
		/**
		 * supprimer une salle
		 * 
		 */		
		public void deleteSalle(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement(("DELETE FROM salle WHERE Id_salle=?"));
					){
				deleteSeanceByIdSalle(id);
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}
		}
		
		/**
		 * supprimer seance a partir de l id de la salle
		 */
		public void deleteSeanceByIdSalle(int id) {
			try(
					Connection con= ConnexionDao.getConnection();
					PreparedStatement ps=con.prepareStatement(("DELETE FROM seance WHERE Id_salle=?"));
					){
				ps.setInt(1, id);
				ps.executeUpdate();
			}catch(Exception e) {
				e.printStackTrace();
			}}
			/**
			 * SUPPRIMER UN COUR ET TOUT LES GROUPE LIER
			 */
			
			public void deleteCour(int id) {
				try(
						Connection con= ConnexionDao.getConnection();
						PreparedStatement ps=con.prepareStatement(("DELETE FROM cour WHERE code_cour=?"));
						){
					deleteGroupeByCourId(id);
					ps.setInt(1, id);
					ps.executeUpdate();
				}catch(Exception e) {
					e.printStackTrace();
				}
		}
			/**
			 * Supprimer un groupe a partir de id du cour
			 */
			public void deleteGroupeByCourId(int id) {
				try(
						Connection con= ConnexionDao.getConnection();
						PreparedStatement ps=con.prepareStatement(("DELETE FROM groupe WHERE code_cour=?"));
						){
					ps.setInt(1, id);
					ps.executeUpdate();
				}catch(Exception e) {
					e.printStackTrace();
				}}
				/**
				 * SUPPRIMER UNE SEANCE
				 */
				public void deleteSeanceById(int id) {
					try(
							Connection con= ConnexionDao.getConnection();
							PreparedStatement ps=con.prepareStatement(("DELETE FROM seance WHERE Id_seance=?"));
							){
						ps.setInt(1, id);
						ps.executeUpdate();
					}catch(Exception e) {
						e.printStackTrace();
					}
		}
		
}
