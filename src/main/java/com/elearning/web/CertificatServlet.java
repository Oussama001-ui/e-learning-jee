package com.elearning.web;

import com.elearning.dao.UtilisateurDao;
import com.elearning.model.Parcours;
import com.elearning.service.CoursService;
import com.elearning.service.ParcoursService;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

/** Certificat imprimable, disponible quand le parcours est terminé à 100 %. */
@WebServlet("/certificat")
public class CertificatServlet extends HttpServlet {

    private final CoursService coursService = new CoursService();
    private final ParcoursService parcoursService = new ParcoursService();
    private final UtilisateurDao utilisateurDao = new UtilisateurDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long parcoursId = CoursServlet.lireId(req.getParameter("parcours"));
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        if (parcoursId == null || !coursService.certificatDisponible(user.getId(), parcoursId)) {
            Flash.erreur(req, "Terminez tous les micro-cours du parcours pour obtenir le certificat.");
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        Parcours parcours = parcoursService.detail(parcoursId).orElse(null);
        if (parcours == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        req.setAttribute("parcours", parcours);
        req.setAttribute("etudiant", utilisateurDao.findById(user.getId()).orElse(null));
        req.setAttribute("date", LocalDate.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")));
        req.getRequestDispatcher("/WEB-INF/views/certificat.jsp").forward(req, resp);
    }
}
