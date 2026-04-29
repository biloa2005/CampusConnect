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
 * Servlet implementation class ServletGroupe
 */
@WebServlet("/ServletGroupe")
public class ServletGroupe extends HttpServlet {
	private static final long serialVersionUID = 1L;
       GroupeDao groupedao= new GroupeDao(); 
       EnseignantDao enseignantdao = new EnseignantDao();
    public ServletGroupe() {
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

		//afficher les cour dans les quelle on va creer  les groupe
		CourDao courdao =new CourDao();
		List <Cour>liste= courdao.getAllCour();
		req.setAttribute("cours", liste);
		
		//afficher les enseignant responsable d'un cour
		
		List<Enseignant> listee=enseignantdao.allEnseignant();
		req.setAttribute("enseignants", listee);
		
		//liste groupe
				GroupeDao groupedao =new GroupeDao();
				List <Groupe>listeG= groupedao.getAllGroupeCour();
				req.setAttribute("groupes", listeG);
				RequestDispatcher rd=req.getRequestDispatcher("admin/groupe.jsp");
				rd.forward(req, resp);
				
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int responsable=Integer.parseInt( req.getParameter("responsable"));
		int codeGp= Integer.parseInt(req.getParameter("codeG"));
		int cour= Integer.parseInt(req.getParameter( "cour"));
		int capacite= Integer.parseInt(req.getParameter( "capacite"));
		String nom= req.getParameter("nom");
		Groupe groupe=new Groupe(codeGp,capacite,cour,responsable,nom);
		
		try {
			boolean rs=groupedao.ajouterGroupe(groupe);
			
			if(rs) {
			req.setAttribute("message"," groupe creer avec succes");
			}else {
				req.setAttribute("message","Erreur groupe non creer");
			}
			resp.sendRedirect("ServletGroupe");
		}catch(Exception e) {
			e.printStackTrace();
			resp.getWriter().println("Erreur : " + e.getMessage());
			
		}
	}

}
