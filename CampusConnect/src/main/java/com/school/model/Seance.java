package com.school.model;
import java.time.*;
public class Seance {
private	LocalTime heureDebut;
private LocalTime heureFin;
private LocalDate date;
private int idSalle;
private int idGroupe;
private int id;
private int idProffesseur;
private String nomProf;
private String nomGroupe;
private String nomSalle;

public Seance(LocalTime heureDebut,LocalTime heureFin,LocalDate date,int id,int idSalle,int idGroupe,int idProffesseur) {
	  this.setDate(date);
			this.setHeureFin(heureFin) ;
			this.setHeureDebut(heureDebut);
			this.setId(id);
			this.setIdGroupe(idGroupe);
			this.setIdSalle(idSalle);
			this.setIdProffesseur(idProffesseur);
}
// constructeur pour affichage
public Seance(LocalTime heureDebut,LocalTime heureFin,LocalDate date,String nomGroupe,String nomProf,String nomSalle,int Id_seance) {
	this.setDate(date);
	this.setHeureFin(heureFin) ;
	this.setHeureDebut(heureDebut);
this.nomGroupe=nomGroupe;
this.nomProf=nomProf;
this.nomSalle=nomSalle;
this.id=Id_seance;
}

public Seance(LocalTime heureDebut,LocalTime heureFin,LocalDate date,int idSalle,int idGroupe,int idProffesseur) {
	  this.setDate(date);
			this.setHeureFin(heureFin) ;
			this.setHeureDebut(heureDebut);
			
			this.setIdGroupe(idGroupe);
			this.setIdSalle(idSalle);
			this.setIdProffesseur(idProffesseur);
}


public LocalTime getHeureDebut() {
	return heureDebut;
}

public void setHeureDebut(LocalTime heureDebut) {
	this.heureDebut = heureDebut;
}

public LocalDate getDate() {
	return date;
}

public void setDate(LocalDate date) {
	this.date = date;
}

public LocalTime getHeureFin() {
	return heureFin;
}

public void setHeureFin(LocalTime heureFin) {
	this.heureFin = heureFin;
}

public int getIdSalle() {
	return idSalle;
}

public void setIdSalle(int idSalle) {
	this.idSalle = idSalle;
}

public int getIdGroupe() {
	return idGroupe;
}

public void setIdGroupe(int idGroupe) {
	this.idGroupe = idGroupe;
}

public int getId() {
	return id;
}

public void setId(int id) {
	this.id = id;
}

public int getIdProffesseur() {
	return idProffesseur;
}

public void setIdProffesseur(int idProffesseur) {
	this.idProffesseur = idProffesseur;
}
public String getNomProf() {
	return nomProf;
}
public void setNomProf(String nomProf) {
	this.nomProf = nomProf;
}
public String getNomGroupe() {
	return nomGroupe;
}
public void setNomGroupe(String nomGroupe) {
	this.nomGroupe = nomGroupe;
}
public String getNomSalle() {
	return nomSalle;
}
public void setNomSalle(String nomSalle) {
	this.nomSalle = nomSalle;
}

}
