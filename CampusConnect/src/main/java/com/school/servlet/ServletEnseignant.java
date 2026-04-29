package com.school.servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import com.school.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

import com.school.model.*;
import com.school.dao.*;

/**
 * Servlet implementation class ServletEnseignant
 */
@WebServlet("/ServletEnseignant")
public class ServletEnseignant extends HttpServlet {
	private static final long serialVersionUID = 1L;
    EnseignantDao enseignantdao=new EnseignantDao();   
	
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletEnseignant() {
        super();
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

		//afficher la liste d enseignant
		List<Enseignant> liste=enseignantdao.allEnseignant();
		req.setAttribute("enseignants", liste);
		RequestDispatcher rd=req.getRequestDispatcher("admin/enseignant.jsp");
		rd.forward(req, resp);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		/**
		 * servlet permettant de controller les action ajouter et supprimer un enseignant
		 * */
		String action = req.getParameter("action");
		if ("add".equals(action)) {
		String nom=req.getParameter("name");
		LocalDate dateNaissance=LocalDate.parse(req.getParameter("dateNaissance"));
		String departement=req.getParameter("departement");
		String statut=req.getParameter("statut");
		String prenom=req.getParameter("prenom");
		String email=req.getParameter("email");
		int telephone=Integer.parseInt(req.getParameter("telephone"));
		int anneeEtude=Integer.parseInt(req.getParameter("anneeEtude"));
		
		String password=req.getParameter("password");
			Enseignant e= new Enseignant(statut,email,dateNaissance,nom,departement,prenom,password,telephone);
	try {
		enseignantdao.insertEnseignant(e);
		
		
	}catch(Exception error){
		error.printStackTrace();
		resp.getWriter().println("Erreur : " + error.getMessage());
	}	} else if ("delete".equals(action)) {
        // SUPPRESSION
        int id = Integer.parseInt(req.getParameter("id"));
        CrudDao supdao = new CrudDao();
        try {
        	supdao.deleteEnseignant(id);
        		
      		
        	}catch(Exception error){
        		error.printStackTrace();
        		resp.getWriter().println("Erreur : " + error.getMessage());
        	}	
    }

    resp.sendRedirect("ServletEnseignant");
    System.out.println("ACTION = " + action);
    System.out.println("ID reçu = " + req.getParameter("id"));
	}

}
