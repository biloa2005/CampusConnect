package com.school.model;

public class Groupe {
	private String nom;
	private int idGroupe;
	private int capaciteMax;
	private int cour;
	private int eResponsable;
	private String nomCour;
	private String nomResponsable;
	
	public Groupe(int idGroupe,int capaciteMax,int cour,int eResponsable,String nom){
		this.setCapaciteMax(capaciteMax);
		this.setNom(nom);
		this.eResponsable=eResponsable;
		this.setIdGroupe(idGroupe);
	this.setCour(cour);
	}
	//constructeur pour afficher un etudiant
	public Groupe(int capaciteMax,String nom,String nomResponsable,String nomCour,int idGroupe){
		this.setCapaciteMax(capaciteMax);
		this.setNom(nom);
		this.nomResponsable=nomResponsable;
		this.nomCour=nomCour;
		this.idGroupe=idGroupe;
	}
	public int getIdGroupe() {
		return idGroupe;
	}
	public void setIdGroupe(int idGroupe) {
		this.idGroupe = idGroupe;
	}
	public int getCapaciteMax() {
		return capaciteMax;
	}
	public void setCapaciteMax(int capaciteMax) {
		this.capaciteMax = capaciteMax;
	}
	public int geteResponsable() {
		return eResponsable;
	}
	public void seteResponsable(int eResponsable) {
		this.eResponsable = eResponsable;
	}
	public int getCour() {
		return cour;
	}
	public void setCour(int cour) {
		this.cour = cour;
	}
	public String getNom() {
		return nom;
	}
	public void setNom(String nom) {
		this.nom = nom;
	}

	public String getNomResponsable() {
		return nomResponsable;
	}
	public void setNomResponsable(String nomResponsable) {
		this.nomResponsable = nomResponsable;
	}
	public String getNomCour() {
		return nomCour;
	}
	public void setNomCour(String nomCour) {
		this.nomCour = nomCour;
	}

}
