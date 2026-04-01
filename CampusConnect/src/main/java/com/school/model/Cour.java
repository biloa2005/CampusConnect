package com.school.model;
import java.util.*;
public class Cour {
private int code;
private int heure;
private String intituler;
private String description;
private List <Etudiant> etudiants=new ArrayList<>();
private List <Groupe> groupes= new ArrayList<>();
private List <Note> notes;
public Cour(int code,String description,String intituler,Note notes,int heure) {
	this.setCode(code);
	this.notes=new ArrayList<>();
	this.setIntituler(intituler);
	this.setDescription(description);
	this.setHeure(heure);
}
public Cour(int code,String description,String intituler,int heure) {
	this.setCode(code);
	
	this.setIntituler(intituler);
	this.setDescription(description);
	this.setHeure(heure);
}
public int getCode() {
	return code;
}
public void setCode(int code) {
	this.code = code;
}
public String getIntituler() {
	return intituler;
}
public void setIntituler(String intituler) {
	this.intituler = intituler;
}
public String getDescription() {
	return description;
}
public void setDescription(String description) {
	this.description = description;
}
public int getHeure() {
	return heure;
}
public void setHeure(int heure) {
	this.heure = heure;
}
}
