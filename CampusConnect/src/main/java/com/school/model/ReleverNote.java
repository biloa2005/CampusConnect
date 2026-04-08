package com.school.model;

public class ReleverNote {
	private double moyenne;
	private String prenom;
	private String nom;
	private String groupe;
	private String cour;
	private String allNote;
	public ReleverNote(String nom,String prenom,String cour,String groupe,double moyenne,String allNote){
		this.setCour(cour);
		this.setGroupe(groupe);
		this.setMoyenne(moyenne);
		this.setNom(nom);
		this.setAllNote(allNote);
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
	public String getGroupe() {
		return groupe;
	}
	public void setGroupe(String groupe) {
		this.groupe = groupe;
	}
	public String getCour() {
		return cour;
	}
	public void setCour(String cour) {
		this.cour = cour;
	}
	public String getAllNote() {
		return allNote;
	}
	public void setAllNote(String allNote) {
		this.allNote = allNote;
	}
}
