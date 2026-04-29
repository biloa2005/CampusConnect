package com.school.servlet;
import com.school.*;
import com.school.model.*;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.school.dao.EtudiantDao;
import com.school.dao.GroupeDao;
import com.school.dao.InscriptionDao;
import com.school.dao.NoteDao;

/**
 * Servlet implementation class ServletNote
 */
@WebServlet("/ServletNote")
public class ServletNote extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletNote() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    NoteDao notedao = new NoteDao(); 
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		//authentification
				HttpSession session = req.getSession();

				    //  récupérer user depuis la session
				    User user = (User) session.getAttribute("user");

				    if(user == null || (user.getRole().equals("ELEVE") || user.getRole().equals("ENSEIGNANT"))){
				        resp.sendRedirect("login.jsp");
				        return;
				    }

		//afficher etudiant
		EtudiantDao dao= new EtudiantDao();
		List<Etudiant> liste=dao.getListeEtudiantInscrit();
		req.setAttribute("etudiants", liste);
		
	
		//afficher groupe
		GroupeDao groupedao =new GroupeDao();
		List <Groupe>listeG= groupedao.getAllGroupeCour();
		req.setAttribute("groupes", listeG);
		req.getRequestDispatcher("admin/note.jsp").forward(req,resp);
		
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int idGroupe= Integer.parseInt(req.getParameter("idgroupe"));
		int idEtudiant= Integer.parseInt(req.getParameter("idEtudiant"));
		//int id= Integer.parseInt(req.getParameter("idnote"));
		int coef= Integer.parseInt(req.getParameter("coef"));
		int note= Integer.parseInt(req.getParameter("note"));
		Note n=new Note(coef,note,idGroupe,idEtudiant);
		try {
			notedao.insertNote(n);
			resp.sendRedirect("ServletReleverNote");
		}catch(Exception error) {
			error.printStackTrace();
			resp.getWriter().println("error:"+ error.getMessage());
		}
		
		
	}
	

}
