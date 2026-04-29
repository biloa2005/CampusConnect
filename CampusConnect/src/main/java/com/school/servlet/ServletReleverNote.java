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
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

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
		//authentification
				HttpSession session = req.getSession();

				    //  récupérer user depuis la session
				    User user = (User) session.getAttribute("user");

				    if(user == null || (user.getRole().equals("ELEVE") || user.getRole().equals("ENSEIGNANT"))){
				        resp.sendRedirect("login.jsp");
				        return;
				    }

		
		/**
		 * AFFICHER LES INFORMATION SUR LES NOTES ET MOYENNE LES ETUDIANT
		 */
		
		ReleverNoteDao relever= new ReleverNoteDao();
		List<ReleverNote> lister=relever.afficherRelever();
		System.out.println("TAILLE LISTE = " + lister.size());
		req.setAttribute("relever", lister);
		
		
		//afficher etudiant
				EtudiantDao dao= new EtudiantDao();
				List<Etudiant> liste=dao.getListeEtudiantInscrit();
				req.setAttribute("etudiants", liste);
				
			
				//afficher groupe
				GroupeDao groupedao =new GroupeDao();
				List <Groupe>listeG= groupedao.getAllGroupeCour();
				req.setAttribute("groupes", listeG);
				req.getRequestDispatcher("admin/relever.jsp").forward(req,resp);
				

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
