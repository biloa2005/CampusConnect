package com.school.model;

public class Note {
private int note;
private int coef;
private int idNote;
private int idEtudiant;
private int idGroupe;
public Note(int coef,int note,int idGroupe,int idEtudiant,int idNote) {
	this.setNote(note);
	this.setCoef(coef);
	this.setIdEtudiant(idEtudiant);
	this.setIdGroupe(idGroupe);
	this.setIdNote(idNote);
	
	
}
public Note(int coef,int note,int idGroupe,int idEtudiant) {
	this.setNote(note);
	this.setCoef(coef);
	this.setIdEtudiant(idEtudiant);
	this.setIdGroupe(idGroupe);
	
	
	
}
public int getNote() {
	return note;
}
public void setNote(int note) {
	this.note = note;
}
public int getCoef() {
	return coef;
}
public void setCoef(int coef) {
	this.coef = coef;
}
public int getIdNote() {
	return idNote;
}
public void setIdNote(int idNote) {
	this.idNote = idNote;
}
public int getIdEtudiant() {
	return idEtudiant;
}
public void setIdEtudiant(int idEtudiant) {
	this.idEtudiant = idEtudiant;
}
public int getIdGroupe() {
	return idGroupe;
}
public void setIdGroupe(int idGroupe) {
	this.idGroupe = idGroupe;
}
}
