package com.school.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

import com.school.dao.CourDao;
import com.school.dao.EtudiantDao;
import com.school.dao.GroupeDao;
import com.school.dao.InscriptionDao;
import com.school.model.Cour;
import com.school.model.Etudiant;
import com.school.model.Groupe;
import com.school.model.Inscription;
import com.school.model.User;

/**
 * Servlet implementation class InscripionEleve
 */
@WebServlet("/InscriptionEleve")
public class InscriptionEleve extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
	InscriptionDao inscriptiondao = new InscriptionDao();
    public InscriptionEleve() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 HttpSession session = req.getSession();

		    //  récupérer user depuis la session
		    User user = (User) session.getAttribute("user");

		    if(user == null || (user.getRole().equals("ENSEIGNANT"))){
		        resp.sendRedirect("login.jsp");
		        return;
		    }
		   
				//liste cour 
			CourDao courdao =new CourDao();
			List <Cour>list= courdao.getAllCour();
			req.setAttribute("cours", list);
			
			//liste Inscrit
					InscriptionDao inscriptiondao =new InscriptionDao();
					List <Inscription>listeI= inscriptiondao.getAllInscrit();
					req.setAttribute("inscrits", listeI);
			//liste groupe
			GroupeDao groupedao =new GroupeDao();
			List <Groupe>listeG= groupedao.getAllGroupeCour();
			req.setAttribute("groupes", listeG);
			
		req.getRequestDispatcher("eleve/inscription.jsp").forward(req, resp);;
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		/**
		 * inscription d un eleve a partir de son compte
		 */
		 HttpSession session = req.getSession();

		    //  récupérer user depuis la session
		    User user = (User) session.getAttribute("user");

		    if(user == null){
		        resp.sendRedirect("login.jsp");
		        return;
		    }

		
		int idGroupe=Integer.parseInt(req.getParameter("id"));
		int idEtudiant=user.getId();
		LocalDate date=LocalDate.parse(req.getParameter("date"));
		Inscription inscription=new Inscription(date,idEtudiant,idGroupe);
		
		 try {
		     boolean rs=  inscriptiondao.inscrireEleve(inscription);
		       
		            resp.sendRedirect("eleve/accueil.jsp");
		    
		    } catch (Exception e) {
		        e.printStackTrace();
		        resp.getWriter().println("error :" + e);
		    }
		 System.out.println(idGroupe);
	 System.out.println(idEtudiant);
		 System.out.println(date);
	}

}
