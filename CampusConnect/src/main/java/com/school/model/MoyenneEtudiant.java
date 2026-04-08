package com.school.model;

public class MoyenneEtudiant {
private double moyenne;
private String prenom;
private String nom;
	public MoyenneEtudiant(double moyenne,String nom,String prenom) {
		this.setMoyenne(moyenne);
		this.setPrenom(prenom);
		this.setNom(nom);
	}
	public double getMoyenne() {
		return moyenne;
	}
	public void setMoyenne(double moyenne) {
		this.moyenne = moyenne;
	}
	public String getPrenom() {
		return prenom;
	}
	public void setPrenom(String prenom) {
		this.prenom = prenom;
	}
	public String getNom() {
		return nom;
	}
	public void setNom(String nom) {
		this.nom = nom;
	}
}
