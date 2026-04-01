package com.school.servlet;
import com.school.*;
import com.school.model.*;
import com.school.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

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
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String intituler= req.getParameter("intituler");
		String description=req.getParameter("description");
		int code=Integer.parseInt(req.getParameter("code"));
		int heure=Integer.parseInt(req.getParameter("heure"));
		Cour c=new Cour(code,description,intituler,heure);
		try {
			
			courdao.insertCour(c);
			resp.sendRedirect("AjouterCour.jsp");
			
		}catch(Exception e) {
			e.printStackTrace();
			resp.getWriter().println("Error:" + e.getMessage());
		}
	}

}
