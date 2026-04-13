package com.school.model;
import java.time.*;
import java.util.*;
public class Inscription {
	
	private int id_inscription;
private int id_groupe;
private int id_etudiant;
private LocalDate dateInscription;
private String nom;
private String prenom;
 private String nomGroupe;
public Inscription(LocalDate dateInscription, int id_inscription,int id_etudiant,int id_groupe){
 this.setDateInscription(dateInscription);
 this.setId_inscription(id_inscription);
 this.setId_etudiant(id_etudiant);
 this.setId_groupe(id_groupe);
 
}
 
public Inscription(LocalDate dateInscription, int id_etudiant,int id_groupe){
	 this.setDateInscription(dateInscription);
	 this.setId_inscription(id_inscription);
	 
	 this.setId_groupe(id_groupe);
	 
	}
//constucteur pour afficher les etudiant inscrit
public Inscription(LocalDate dateInscription,String nom,String prenom,String nomGroupe) {
	this.dateInscription=dateInscription;
	this.setNom(nom);
	this.setPrenom(prenom);
	this.setNomGroupe(nomGroupe);
}
public LocalDate getDateInscription() {
	return dateInscription;
}
public void setDateInscription(LocalDate dateInscription) {
	this.dateInscription = dateInscription;
}
public int getId_inscription() {
	return id_inscription;
}
public void setId_inscription(int id_inscription) {
	this.id_inscription = id_inscription;
}
public int getId_groupe() {
	return id_groupe;
}
public void setId_groupe(int id_groupe) {
	this.id_groupe = id_groupe;
}
public int getId_etudiant() {
	return id_etudiant;
}
public void setId_etudiant(int id_etudiant) {
	this.id_etudiant = id_etudiant;
}

public String getNom() {
	return nom;
}

public void setNom(String nom) {
	this.nom = nom;
}

public String getPrenom() {
	return prenom;
}

public void setPrenom(String prenom) {
	this.prenom = prenom;
}

public String getNomGroupe() {
	return nomGroupe;
}

public void setNomGroupe(String nomGroupe) {
	this.nomGroupe = nomGroupe;
}
	
}
