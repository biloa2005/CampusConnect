package com.school.model;

public class Salle {
	private String idSalle;
	private int capacite;
	private String type;
	private String nomSalle;
	public Salle(String type,int capacite, String nomSalle) {
		this.setCapacite(capacite);
		this.setType(type);
		this.setIdSalle(idSalle);
		this.nomSalle=nomSalle;
	
	}
	public Salle(String type,int capacite, String idSalle,String nomSalle) {
		this.setCapacite(capacite);
		this.setType(type);
		this.setIdSalle(idSalle);
		this.nomSalle=nomSalle;
	}
	public String getIdSalle() {
		return idSalle;
	}
	public void setIdSalle(String idSalle) {
		this.idSalle = idSalle;
	}
	public int getCapacite() {
		return capacite;
	}
	public void setCapacite(int capacite) {
		this.capacite = capacite;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public String getNomSalle() {
		return nomSalle;
	}
	public void setNomSalle(String nomSalle) {
		this.nomSalle = nomSalle;
	}

}
