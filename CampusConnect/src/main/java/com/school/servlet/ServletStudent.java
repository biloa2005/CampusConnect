package com.school.servlet;
import com.school.model.*;
import com.school.dao.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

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
		//authentification
				HttpSession session = req.getSession();

				    //  récupérer user depuis la session
				    User user = (User) session.getAttribute("user");

				    if(user == null || (user.getRole().equals("ELEVE") || user.getRole().equals("ENSEIGNANT"))){
				        resp.sendRedirect("login.jsp");
				        return;
				    }

		
		EtudiantDao dao= new EtudiantDao();
		List<Etudiant> liste=dao.getAllEtudiant();
		req.setAttribute("etudiants", liste);
		RequestDispatcher rd=req.getRequestDispatcher("admin/etudiant.jsp");
		rd.forward(req, resp);
		
		//modifier un etudiant
	
			//default://list
				//List<Etudiant> liste= dao.getAllEtudiant();
				//req.setAttribute("etudiants", liste);
				//req.getRequestDispatcher("liste.jsp");
				//rd.forward(req, resp);
				
		
		
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//		String nom=req.getParameter("name");
//		LocalDate dateNaissance=LocalDate.parse(req.getParameter("dateNaissance"));
//		String matricule=req.getParameter("matricule");
//		String statut=req.getParameter("statut");
//		String prenom=req.getParameter("prenom");
//		String email=req.getParameter("email");
//		String filiere=req.getParameter("filiere");
//		int anneeEtude=Integer.parseInt(req.getParameter("anneeEtude"));
//		
//		String password=req.getParameter("password");
//			Etudiant e= new Etudiant(matricule,statut,email,dateNaissance,nom,anneeEtude,filiere,prenom,password);
//	try {
//		etudiantdao.insertStudent(e);
//		resp.sendRedirect("ServletStudent");
//		
//	}catch(Exception error){
//		error.printStackTrace();
//		resp.getWriter().println("Erreur : " + error.getMessage());
//	}	
//	
		String action = req.getParameter("action");

	    if ("add".equals(action)) {
	        // AJOUT
	        String nom = req.getParameter("name");
	        LocalDate dateNaissance = LocalDate.parse(req.getParameter("dateNaissance"));
	        String matricule = req.getParameter("matricule");
	        String statut = req.getParameter("statut");
	        String prenom = req.getParameter("prenom");
	        String email = req.getParameter("email");
	        String filiere = req.getParameter("filiere");
	        int anneeEtude = Integer.parseInt(req.getParameter("anneeEtude"));
	        String password = req.getParameter("password");

	        Etudiant e = new Etudiant(matricule, statut, email, dateNaissance, nom, anneeEtude, filiere, prenom, password);
	        
	        try {
   		etudiantdao.insertStudent(e);
    		
  		
    	}catch(Exception error){
    		error.printStackTrace();
    		resp.getWriter().println("Erreur : " + error.getMessage());
    	}	
	    //	
	    } else if ("delete".equals(action)) {
	        // SUPPRESSION
	        int id = Integer.parseInt(req.getParameter("id"));
	        CrudDao supdao = new CrudDao();
	        try {
	        	supdao.deleteEtudiant(id);
	        		
	      		
	        	}catch(Exception error){
	        		error.printStackTrace();
	        		resp.getWriter().println("Erreur : " + error.getMessage());
	        	}	
	    }

	    resp.sendRedirect("ServletStudent");
	    System.out.println("ACTION = " + action);
	    System.out.println("ID reçu = " + req.getParameter("id"));
	
	}
	

}
