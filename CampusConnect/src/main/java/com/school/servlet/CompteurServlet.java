package com.school.servlet;
import com.school.dao.*;
import com.school.model.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Servlet implementation class CompteurServlet
 */
@WebServlet("/CompteurServlet")
public class CompteurServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CompteurServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		CompteurDao dao=new CompteurDao();
	List <Compteur> liste=dao.getNbEnseignant();
	req.setAttribute("compteurs",liste);
		
	//nombre d etudiant
	CompteurDao daoE=new CompteurDao();
	List <Compteur> listee=daoE.getNbEtudiant();
	req.setAttribute("compteursE",listee);
	//nombre de cour
	CompteurDao daoC=new CompteurDao();
	List <Compteur> listec=daoC.getNbCour();
	req.setAttribute("compteursC",listec);
	System.out.println(listee.size());
	//nombre de seance
	CompteurDao daoS=new CompteurDao();
	List <Compteur> listes=daoS.getNbSeance();
	req.setAttribute("compteursS",listes);
	
	//NOMBRE D INSCRIPTION
	
	CompteurDao daoI=new CompteurDao();
	List <Compteur> listei=daoI.getNbInscrit();
	req.setAttribute("compteursI",listei);
	RequestDispatcher rd=req.getRequestDispatcher("admin/dashboard.jsp");
	rd.forward(req, resp);

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
