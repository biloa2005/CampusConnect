package com.school.model;
import java.time.*;
public abstract class Personne {
private int id;
private String nom;
private String prenom;
private LocalDate dateNaissance;
private String password;
private String email;
private String statut;
public Personne(String statut,String email,LocalDate dateNaissance,String nom,int id,String prenom,String password) {
	this.dateNaissance=dateNaissance;
	this.email=email;
	this.prenom=prenom;
	this.password=password;
	this.nom=nom;
	this.id=id;
	this.statut=statut;
}
public Personne(String statut,String email,LocalDate dateNaissance,String nom,String prenom,String password) {
	this.dateNaissance=dateNaissance;
	this.email=email;
	this.prenom=prenom;
	this.password=password;
	this.nom=nom;
	
	this.statut=statut;
}

public String getPassword() {
	return password;	
}
public void setPassword(){
	this.password=password;

}
public LocalDate getDateNaissance() {
	return dateNaissance;
}
public void setDateNaissance(LocalDate dateNaissance) {
	this.dateNaissance = dateNaissance;
}
public String getStatut() {
	return statut;
}
public void setStatut(String statut) {
	this.statut = statut;
}
public String getEmail() {
	return email;
}
public void setEmail(String email) {
	this.email = email;
}
public String getNom() {
	return nom;
}
public void setNom(String nom) {
	this.nom = nom;
}
public int getId() {
	return id;
}
public void setId(int id) {
	this.id = id;
}

public String getPrenom() {
	return prenom;
}

public void setPrenom(String prenom) {
	this.prenom = prenom;
}


}
