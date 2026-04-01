package com.school.model;
import java.time.*;
public class Seance {
private	LocalTime dateDebut;
private LocalTime dateFin;
private LocalDate date;
public Seance(LocalTime dateDebut,LocalTime dateFin) {
	this.setDateDebut(dateDebut);
			this.setDateFin(dateFin);
			this.date=date;
}
public LocalTime getDateDebut() {
	return dateDebut;
}
public void setDateDebut(LocalTime dateDebut) {
	this.dateDebut = dateDebut;
}
public LocalTime getDateFin() {
	return dateFin;
}
public void setDateFin(LocalTime dateFin) {
	this.dateFin = dateFin;
}

}
