package com.school.servlet;
import com.school.dao.*;
import com.school.model.Cour;
import com.school.model.Salle;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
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
		SalleDao Salledao =new SalleDao();
		List <Salle>liste= Salledao.getAllSalle() ;
		req.setAttribute("salles", liste);
		req.getRequestDispatcher("listesalle.jsp").forward(req,resp);
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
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
		}
		 System.out.println(nom);
	}

}
