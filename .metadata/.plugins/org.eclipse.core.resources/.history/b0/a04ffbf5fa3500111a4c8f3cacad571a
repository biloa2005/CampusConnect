package com.school.servlet;
import com.school.dao.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import com.school.model.*;
import java.time.*;
import java.util.List;
/**
 * Servlet implementation class ServletInscription
 */
@WebServlet("/ServletInscription")
public class ServletInscription extends HttpServlet {
	private static final long serialVersionUID = 1L;
	InscriptionDao inscriptiondao = new InscriptionDao();   
    
	public ServletInscription() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		EtudiantDao dao= new EtudiantDao();
		List<Etudiant> liste=dao.getAllEtudiant();
		req.setAttribute("etudiants", liste);
			//liste cour 
		CourDao courdao =new CourDao();
		List <Cour>list= courdao.getAllCour();
		req.setAttribute("cours", list);
		
		//liste groupe
		GroupeDao groupedao =new GroupeDao();
		List <Groupe>listeG= groupedao.getAllGroupeCour();
		req.setAttribute("groupes", listeG);
		req.getRequestDispatcher("Inscrire.jsp").forward(req,resp);
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int idGroupe=Integer.parseInt(req.getParameter("id"));
		int idEtudiant=Integer.parseInt(req.getParameter("idEtudiant"));
		//int idInscription=Integer.parseInt(req.getParameter("idInscription"));
		LocalDate date=LocalDate.parse(req.getParameter("date"));
		Inscription inscription=new Inscription(date,idEtudiant,idGroupe);
		 try {
		        boolean succes = inscriptiondao.inscrire(inscription);
		        if (succes) {
		            resp.sendRedirect("ServletInscription?msg=success");
		        } else {
		            // Optionnel : renvoyer vers la page avec une erreur
		            req.setAttribute("error", "Le groupe est complet !");
		            doGet(req, resp); 
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		        resp.getWriter().println("error :" + e);
		    }

	}

}
