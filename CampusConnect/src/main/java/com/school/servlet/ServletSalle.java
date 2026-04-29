package com.school.servlet;
import com.school.dao.*;
import com.school.model.Cour;
import com.school.model.Salle;
import com.school.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Servlet implementation class ServletSalle
 */
@WebServlet("/ServletSalle")
public class ServletSalle extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
	SalleDao salledao= new 	SalleDao(); 
    public ServletSalle() {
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

		//salle
		SalleDao Salledao =new SalleDao();
		List <Salle>liste= Salledao.getAllSalle() ;
		req.setAttribute("salles", liste);
		req.getRequestDispatcher("admin/salle.jsp").forward(req,resp);
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		/**
		 * controleur pour ajout et suppression de salle
		 */
		String action = req.getParameter("action");
		 if ("add".equals(action)) {
		        // AJOUT
		String type=req.getParameter("type");
		int capaciter=Integer.parseInt(req.getParameter("capaciter"));
		String nom=req.getParameter("nom");
		Salle c=new Salle(type,capaciter,nom);
		try {
			
			salledao.insertSalle(c);
			resp.sendRedirect("ServletSalle");
			
		}catch(Exception e) {
			e.printStackTrace();
			resp.getWriter().println("Error:" + e.getMessage());
		} } else if ("delete".equals(action)) {
	        // SUPPRESSION
	        int id = Integer.parseInt(req.getParameter("id"));
	        CrudDao supdao = new CrudDao();
	        try {
	        	supdao.deleteSalle(id);
	        		
	      		
	        	}catch(Exception error){
	        		error.printStackTrace();
	        		resp.getWriter().println("Erreur : " + error.getMessage());
	        	}	
	    }

	    resp.sendRedirect("ServletSalle");
	    System.out.println("ACTION = " + action);
	    System.out.println("ID reçu = " + req.getParameter("id"));

	}

}
