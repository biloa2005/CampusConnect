package com.school.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.school.dao.SeanceDao;
import com.school.model.Seance;
import com.school.model.User;

/**
 * Servlet implementation class ProgrammeEtudiant
 */
@WebServlet("/ProgrammeEtudiant")
public class ProgrammeEtudiant extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ProgrammeEtudiant() {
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

		    if(user == null || (user.getRole().equals("ENSEIGNANT"))){
		        resp.sendRedirect("login.jsp");
		        return;
		    }

		//liste DE SEANCE:
		SeanceDao dao= new SeanceDao();
		List<Seance> listeS=dao.afficherSeance();
		req.setAttribute("seances", listeS);
		req.getRequestDispatcher("eleve/seance.jsp").forward(req,resp);
		System.out.println(dao.afficherSeance().size());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
