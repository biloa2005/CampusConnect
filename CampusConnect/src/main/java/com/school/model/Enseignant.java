package com.school.model;
import java.time.*;
import java.util.ArrayList;
import java.util.List;

public class Enseignant extends Personne {
	private String departement;
	private int telephone;
	private List <Groupe>groupes= new ArrayList<>(); 
	private List <Cour> cours=new ArrayList<>();
	public Enseignant(String statut,String email,LocalDate dateNaissance,String nom,String departement,int id,String prenom,String password,int telephone){
		super(statut,email,dateNaissance,nom,id,prenom,password);
		this.setDepartement(departement);
      this.setTelephone(telephone);
	}
	public Enseignant(String statut,String email,LocalDate dateNaissance,String nom,String departement,String prenom,String password,int telephone){
		super(statut,email,dateNaissance,nom,prenom,password);
		this.setDepartement(departement);
      this.setTelephone(telephone);
	}
	public String getDepartement() {
		return departement;
	}
	public void setDepartement(String departement) {
		this.departement = departement;
	}
	public int getTelephone() {
		return telephone;
	}
	public void setTelephone(int telephone) {
		this.telephone = telephone;
	}

}
