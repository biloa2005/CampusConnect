
	package com.school.model;

import java.util.ArrayList;
import java.util.List;
import java.time.*;
public class Etudiant extends Personne {
	private String matricule;
	private int anneeEtude;
	private String filiere;
	private List <Cour> cours=new ArrayList<>();
	
	//constructeur nb:  n'est pas passer au constructeur
	public Etudiant(String matricule,String statut,String email,LocalDate dateNaissance,String nom,int id,int anneeEtude,
			String filiere,String prenom,String password){
		super(statut,email,dateNaissance,nom,id,prenom,password);
		this.setMatricule(matricule);
		this.setAnneeEtude(anneeEtude);
		this.setFiliere(filiere);
		
		}
	public Etudiant(String matricule,String statut,String email,LocalDate dateNaissance,String nom,int anneeEtude,
			String filiere,String prenom,String password){
		super(statut,email,dateNaissance,nom,prenom,password);
		this.setMatricule(matricule);
		this.setAnneeEtude(anneeEtude);
		this.setFiliere(filiere);
		
		}
	
	public String getMatricule() {
		return matricule;
	}
	public void setMatricule(String matricule) {
		this.matricule = matricule;
	}
	public int getAnneeEtude() {
		return anneeEtude;
	}
	public void setAnneeEtude(int anneeEtude) {
		this.anneeEtude = anneeEtude;
	}
	public String getFiliere() {
		return filiere;
	}
	public void setFiliere(String filiere) {
		this.filiere = filiere;
	}

	}


