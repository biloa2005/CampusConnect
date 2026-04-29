package com.school.servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.school.dao.MoyenneEtudiantDao;
import com.school.model.MoyenneEtudiant;
import com.school.model.User;

/**
 * Servlet implementation class MoyenneEns
 */
@WebServlet("/MoyenneEns")
public class MoyenneEns extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public MoyenneEns() {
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

		    if(user == null || (user.getRole().equals("ELEVE"))){
		        resp.sendRedirect("login.jsp");
		        return;
		    }

		
		
		MoyenneEtudiantDao moyenne= new MoyenneEtudiantDao();
		List<MoyenneEtudiant> liste=moyenne.calculMoyenneGenerale();
		System.out.println("TAILLE LISTE = " + liste.size());
		req.setAttribute("moyennes", liste);
		RequestDispatcher rd=req.getRequestDispatcher("proff/moyenne.jsp");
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
