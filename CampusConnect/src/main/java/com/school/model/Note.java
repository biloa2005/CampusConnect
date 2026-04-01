package com.school.model;

public class Note {
private int note;
private int coef;
private Inscription inscription;
public Note(int coef,int note,Inscription inscription) {
	this.setNote(note);
	this.setCoef(coef);
	this.inscription=inscription;
	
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
}
