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
		
		//modifier un etudiant
		String action=req.getParameter("action");
		if(action==null) action="list";
		switch(action) {
		case "delete":
			int idDelete=
			Integer.parseInt(req.getParameter("id"));
			etudiantdao.deleteEtudiant(idDelete);
			resp.sendRedirect("etudiant");
			break;
			//cas modifier
		case "edit":
			int idEdit=Integer.parseInt(req.getParameter("id"));
			Etudiant e= dao.getEtudiantById(idEdit);
			req.setAttribute("etudiant", e);
			req.getRequestDispatcher("edit.jsp");
			rd.forward(req, resp);
			break;
			//default://list
				//List<Etudiant> liste= dao.getAllEtudiant();
				//req.setAttribute("etudiants", liste);
				//req.getRequestDispatcher("liste.jsp");
				//rd.forward(req, resp);
				
		
		}
		
		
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
