package com.school.servlet;
import com.school.*;
import com.school.model.*;
import com.school.dao.*;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.school.dao.MoyenneEtudiantDao;
import com.school.dao.ReleverNoteDao;
import com.school.model.MoyenneEtudiant;

/**
 * Servlet implementation class ServletReleverNote
 */
@WebServlet("/ServletReleverNote")
public class ServletReleverNote extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletReleverNote() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		ReleverNoteDao relever= new ReleverNoteDao();
		List<ReleverNote> liste=relever.afficherRelever();
		System.out.println("TAILLE LISTE = " + liste.size());
		req.setAttribute("relever", liste);
		RequestDispatcher rd=req.getRequestDispatcher("relever.jsp");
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
