package com.school.servlet;
import com.school.dao.*;
import com.school.model.Salle;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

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
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String type=req.getParameter("type");
		int capaciter=Integer.parseInt(req.getParameter("capaciter"));
		String id=req.getParameter("id");
		Salle c=new Salle(type,capaciter,id);
		try {
			
			salledao.insertSalle(c);
			resp.sendRedirect("addSalle.jsp");
			
		}catch(Exception e) {
			e.printStackTrace();
			resp.getWriter().println("Error:" + e.getMessage());
		}
	}

}
