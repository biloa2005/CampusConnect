package com.school.servlet;
import com.school.model.Etudiant;
import com.school.model.MoyenneEtudiant;
import com.school.model.ReleverNote;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.school.dao.EtudiantDao;
import com.school.dao.MoyenneEtudiantDao;
import com.school.dao.ReleverNoteDao;
import com.school.model.Etudiant;
import com.school.model.ReleverNote;
import com.school.model.User;
/**
 * Servlet implementation class NoteEleve
 */
@WebServlet("/NoteEleve")
public class NoteEleve extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public NoteEleve() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
/**
 * afficher les note de l eleve qui se connecte
 */
		 HttpSession session = req.getSession();

		    //  récupérer user depuis la session
		    User user = (User) session.getAttribute("user");

		    if(user == null || (user.getRole().equals("ENSEIGNANT"))){
		        resp.sendRedirect("login.jsp");
		        return;
		    }

		    ReleverNoteDao relever = new ReleverNoteDao();

		    // appel correct
		    List<ReleverNote> lister = relever.afficherReleverEleve(user.getId());

		    System.out.println("TAILLE LISTE = " + lister.size());

		    req.setAttribute("relever", lister);
		    /**
		     * afficher la moyenne de l eleve qui se connecte
		     */
		    MoyenneEtudiantDao moyenne= new MoyenneEtudiantDao();
			List<MoyenneEtudiant> liste=moyenne.calculMoyenneGeneraleEleve(user.getId());
			System.out.println("TAILLE LISTE = " + liste.size());
			req.setAttribute("moyennes", liste);

		    //  LE FORWARD
		    req.getRequestDispatcher("eleve/relever.jsp").forward(req, resp);
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
