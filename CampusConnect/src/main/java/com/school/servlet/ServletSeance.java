package com.school.servlet;
import com.school.model.*;

import java.time.*;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import com.school.*;
import com.school.dao.*;

/**
 * Servlet implementation class ServletSeance
 */
@WebServlet("/ServletSeance")
public class ServletSeance extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletSeance() {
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

		//liste salle
		SalleDao Salledao =new SalleDao();
		List <Salle>liste= Salledao.getAllSalle() ;
		req.setAttribute("salles", liste);
		
		//liste Enseignant
		 EnseignantDao enseignantdao = new EnseignantDao();
		List<Enseignant> listee=enseignantdao.allEnseignant();
		req.setAttribute("enseignants", listee);
		
		
		//liste Groupe
		GroupeDao groupedao =new GroupeDao();
		List <Groupe>listeG= groupedao.getAllGroupeCour();
		req.setAttribute("groupes", listeG);
		
		//liste DE SEANCE:
		SeanceDao dao= new SeanceDao();
		List<Seance> listeS=dao.afficherSeance();
		req.setAttribute("seances", listeS);
		req.getRequestDispatcher("admin/seance.jsp").forward(req,resp);
		
	
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		/**
		 * recupere l action que l utilisateur souhaite faire
		 */
		String actio=req.getParameter("actio");
//si c' est creer une seance
	    if ("ajout".equals(actio)) {
        // AJOUT

		int idProf=Integer.parseInt(req.getParameter("idProf"));
		int idSalle=Integer.parseInt(req.getParameter("idSalle"));
		
	int idGroupe=Integer.parseInt(req.getParameter("idGroupe"));
	LocalTime hDebut=LocalTime.parse(req.getParameter("hDebut"));
		LocalTime hFin=LocalTime.parse(req.getParameter("hFin"));
		LocalDate date=LocalDate.parse(req.getParameter("date"));
		
		Seance s=new Seance(hDebut,hFin,date,idSalle,idGroupe,idProf);
		SeanceDao seancedao=new SeanceDao();
		try {
		boolean res=seancedao.ajouterSeance(s);
		if(res){
		    System.out.println("Insertion OK");
		    resp.sendRedirect("ServletSeance");
		}else{
		    System.out.println("creation échouée");
		    resp.sendRedirect("ServletSeance");
		}
		}catch(Exception e) {
			e.printStackTrace();
			resp.getWriter().println("error:"+ e.getMessage());
		}
	
	
	    } else if ("delete".equals(actio)) {
	        // SUPPRESSION
	        int id = Integer.parseInt(req.getParameter("id"));
	        CrudDao supdao = new CrudDao();
	        try {
	        	supdao.deleteSeanceById(id);
	        	resp.sendRedirect("ServletSeance");
	        	  		
	        	}catch(Exception error){
	        		error.printStackTrace();
	        		resp.getWriter().println("Erreur : " + error.getMessage());
	        	}	
	    }

   
	    System.out.println("ACTION = " + actio);
	    //System.out.println("ID reçu = " + req.getParameter("id"));
	    

	
	    
	}


}
