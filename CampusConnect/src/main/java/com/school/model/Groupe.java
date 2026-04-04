package com.school.model;

public class Groupe {
	private String nom;
	private int idGroupe;
	private int capaciteMax;
	private int cour;
	private int eResponsable;
	
	public Groupe(int idGroupe,int capaciteMax,int cour,int eResponsable,String nom){
		this.setCapaciteMax(capaciteMax);
		this.setNom(nom);
		this.eResponsable=eResponsable;
		this.setIdGroupe(idGroupe);
	this.setCour(cour);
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

}
