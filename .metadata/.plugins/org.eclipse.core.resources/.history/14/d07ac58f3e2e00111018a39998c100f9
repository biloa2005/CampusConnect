package com.school.servlet;
import com.school.model.*;
import com.school.dao.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.*;
import java.util.*;
/**
 * Servlet implementation class ServletStudent
 */
@WebServlet("/ServletStudent")
public class ServletStudent extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
	EtudiantDao etudiantdao= new EtudiantDao();
    public ServletStudent() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		EtudiantDao dao= new EtudiantDao();
		List<Etudiant> liste=dao.getAllEtudiant();
		req.setAttribute("etudiants", liste);
		RequestDispatcher rd=req.getRequestDispatcher("listeEtudiant.jsp");
		rd.forward(req, resp);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String nom=req.getParameter("name");
		LocalDate dateNaissance=LocalDate.parse(req.getParameter("dateNaissance"));
		String matricule=req.getParameter("matricule");
		String statut=req.getParameter("statut");
		String prenom=req.getParameter("prenom");
		String email=req.getParameter("email");
		String filiere=req.getParameter("filiere");
		int anneeEtude=Integer.parseInt(req.getParameter("anneeEtude"));
		int id=Integer.parseInt(req.getParameter("id"));
		String password=req.getParameter("password");
			Etudiant e= new Etudiant(matricule,statut,email,dateNaissance,nom,id,anneeEtude,filiere,prenom,password);
	try {
		etudiantdao.insertStudent(e);
		resp.sendRedirect("AjouterEtudiant.jsp");
		
	}catch(Exception error){
		error.printStackTrace();
		resp.getWriter().println("Erreur : " + error.getMessage());
	}	
	}

}
