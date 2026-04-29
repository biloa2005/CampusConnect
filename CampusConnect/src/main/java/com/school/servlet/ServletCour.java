package com.school.servlet;
import com.school.*;
import com.school.model.*;
import com.school.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.*;
/**
 * Servlet implementation class ServletCour
 */
@WebServlet("/ServletCour")
public class ServletCour extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
	CourDao courdao =new CourDao(); 
    public ServletCour() {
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

		
		CourDao courdao =new CourDao();
		List <Cour>liste= courdao.getAllCour();
		req.setAttribute("cours", liste);
		req.getRequestDispatcher("admin/cour.jsp").forward(req,resp);
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String action = req.getParameter("action");

	    if ("add".equals(action)) {
	        // AJOUT
		String intituler= req.getParameter("intituler");
		String description=req.getParameter("description");
		int code=Integer.parseInt(req.getParameter("code"));
		int heure=Integer.parseInt(req.getParameter("heure"));
		Cour c=new Cour(code,description,intituler,heure);
		try {
			
			courdao.insertCour(c);
			
			
		}catch(Exception e) {
			e.printStackTrace();
			resp.getWriter().println("Error:" + e.getMessage());
		}
	    } else if ("delete".equals(action)) {
	        // SUPPRESSION
	        int id = Integer.parseInt(req.getParameter("id"));
	        CrudDao supdao = new CrudDao();
	        try {
	        	supdao.deleteCour(id);
	        		
	      		
	        	}catch(Exception error){
	        		error.printStackTrace();
	        		resp.getWriter().println("Erreur : " + error.getMessage());
	        	}	
	    }

	    resp.sendRedirect("ServletCour");
	    System.out.println("ACTION = " + action);
	    System.out.println("ID reçu = " + req.getParameter("id"));
	
	}
	    
	    

}
