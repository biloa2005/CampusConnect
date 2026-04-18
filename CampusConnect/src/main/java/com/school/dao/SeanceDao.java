package com.school.dao;
import java.sql.*;
import java.util.*;
import com.school.model.*;
import java.time.*;
public class SeanceDao {
//private static final int new ArrayList = 0;

//verifier le conflict de creation de seance
	public boolean hasConflict(Seance s) throws SQLException{
		String sql= "Select * FROM SEANCE WHERE (date_seance= ? AND (heure_debut< ? AND heure_fin >?)) AND Id_Salle= ? AND Id_proffesseur= ? AND Id_groupe=?";   
	Connection con=ConnexionDao.getConnection();
	PreparedStatement ps=con.prepareStatement(sql);
	ps.setDate(1,java.sql.Date.valueOf(s.getDate()));
	ps.setTime(2,java.sql.Time.valueOf(s.getHeureFin()));
	ps.setTime(3,java.sql.Time.valueOf(s.getHeureDebut()) );
	ps.setInt(4, s.getIdSalle());
	ps.setInt(5, s.getIdProffesseur());
	ps.setInt(6, s.getIdGroupe());
	ResultSet rs=ps.executeQuery();
	return rs.next();  // sera sup vrai si on retourne des ligne
	}
	//verifier conflit capaciter de salle
	public boolean checkCapacite(int idSalle,int idGroupe) throws SQLException{
		String sql="SELECT s.capaciter AS capSalle, g.capacite_max AS capGroupe From salle s, "+
	"groupe g WHERE s.Id_salle=? ANd g.Id_groupe=?";
		Connection con=ConnexionDao.getConnection();
		PreparedStatement ps=con.prepareStatement(sql);
		ps.setInt(1, idSalle);
		ps.setInt(2, idGroupe);
		ResultSet rs=ps.executeQuery();
if(rs.next()){
	return rs.getInt("capSalle") >= rs.getInt("capGroupe");
}		
return false;
}
//ajouter une nouvelle seance
public boolean ajouterSeance(Seance s) throws SQLException{
	if(hasConflict(s)) {
		System.out.println("conflict de temp ou de date detecte");
		return false;
	}
	if(!checkCapacite(s.getIdSalle(),s.getIdGroupe())) {
		System.out.println("capasiter salle insuffisante");
		return false;
	}
	String sql= "INSERT INTO seance(Id_proffesseur,Id_salle,Id_groupe,heure_debut,heure_fin,date_seance) "+
	"VALUES(?,?,?,?,?,?)";
			Connection con=ConnexionDao.getConnection();
	PreparedStatement ps=con.prepareStatement(sql);
	ps.setInt(1, s.getIdProffesseur());
	ps.setInt(2, s.getIdSalle());
	ps.setInt(3, s.getIdGroupe());
	ps.setTime(4, java.sql.Time.valueOf(s.getHeureDebut()));
	ps.setTime(5, java.sql.Time.valueOf(s.getHeureFin()));
	ps.setDate(6, java.sql.Date.valueOf(s.getDate()));
return ps.executeUpdate() > 0;
}
/**
 * afficher la liste des seance programmer
 * @return
 */
public List<Seance> afficherSeance(){
	
List<Seance> liste=new ArrayList<>();
try {
String sqli="SELECT p.nom AS nomprof,s.Id_seance,i.nom AS nomsale,g.nom AS nomgroupe,heure_debut,heure_fin,date_seance From seance s JOIN proffesseur p ON p.Id_proffesseur=s.Id_proffesseur JOIN groupe g ON g.Id_groupe=s.Id_groupe JOIN salle i ON s.Id_salle=i.Id_salle";
Connection con=ConnexionDao.getConnection();
PreparedStatement ps=con.prepareStatement(sqli);

ResultSet rs=ps.executeQuery();
while(rs.next()) {
Seance seance=new Seance(
		rs.getTime("heure_debut").toLocalTime(),
		rs.getTime("heure_fin").toLocalTime(),
		rs.getDate("date_seance").toLocalDate(),
		rs.getString("nomgroupe"),
		rs.getString("nomprof"),
		rs.getString("nomsale"),
		rs.getInt("Id_seance")
		);
liste.add(seance);
}con.close();

}catch(Exception e) {
	e.printStackTrace();
}
return liste;
}

	}
	

