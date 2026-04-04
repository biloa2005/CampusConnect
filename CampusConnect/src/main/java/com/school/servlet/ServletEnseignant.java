package com.school.servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import com.school.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

import com.school.model.*;
import com.school.dao.*;
import com.school.model.Etudiant;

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
		
		List<Enseignant> liste=enseignantdao.allEnseignant();
		req.setAttribute("enseignants", liste);
		RequestDispatcher rd=req.getRequestDispatcher("listeEnseignant.jsp");
		rd.forward(req, resp);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String nom=req.getParameter("name");
		LocalDate dateNaissance=LocalDate.parse(req.getParameter("dateNaissance"));
		String departement=req.getParameter("departement");
		String statut=req.getParameter("statut");
		String prenom=req.getParameter("prenom");
		String email=req.getParameter("email");
		int telephone=Integer.parseInt(req.getParameter("telephone"));
		int anneeEtude=Integer.parseInt(req.getParameter("anneeEtude"));
		int id=Integer.parseInt(req.getParameter("id"));
		String password=req.getParameter("password");
			Enseignant e= new Enseignant(statut,email,dateNaissance,nom,departement,id,prenom,password,telephone);
	try {
		enseignantdao.insertEnseignant(e);
		resp.sendRedirect("ajouterEnseignant.jsp");
		
	}catch(Exception error){
		error.printStackTrace();
		resp.getWriter().println("Erreur : " + error.getMessage());
	}	
	}

}
