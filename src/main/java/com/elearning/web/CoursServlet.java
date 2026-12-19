package com.elearning.web;

import com.elearning.model.MicroCours;
import com.elearning.model.Role;
import com.elearning.model.StatutProgression;
import com.elearning.service.CoursService;
import com.elearning.service.QuizService;
import com.elearning.service.ServiceException;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;

/** GET /cours?id=... : lire un micro-cours.  POST /cours : le marquer comme terminé. */
@WebServlet("/cours")
public class CoursServlet extends HttpServlet {

    private final CoursService coursService = new CoursService();
    private final QuizService quizService = new QuizService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id = lireId(req.getParameter("id"));
        if (id == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        MicroCours cours;
        try {
            cours = coursService.ouvrir(user, id);
        } catch (ServiceException e) {
            Flash.erreur(req, e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/parcours");
            return;
        }

        Long parcoursId = cours.getParcours().getId();
        List<MicroCours> tous = coursService.coursDuParcours(parcoursId);
        int position = 0;
        for (int i = 0; i < tous.size(); i++) {
            if (tous.get(i).getId().equals(id)) {
                position = i;
            }
        }

        req.setAttribute("cours", cours);
        req.setAttribute("position", position + 1);
        req.setAttribute("total", tous.size());
        req.setAttribute("precedent", position > 0 ? tous.get(position - 1) : null);
        req.setAttribute("suivant", position < tous.size() - 1 ? tous.get(position + 1) : null);
        req.setAttribute("plan", tous);
        req.setAttribute("quiz", quizService.quizDuCours(id).orElse(null));
        if (user.getRole() == Role.ETUDIANT) {
            Map<Long, StatutProgression> statuts = coursService.statuts(user.getId(), parcoursId);
            req.setAttribute("statuts", statuts);
            req.setAttribute("statut", statuts.get(id));
        }
        Flash.transferer(req);
        req.getRequestDispatcher("/WEB-INF/views/cours.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long id = lireId(req.getParameter("id"));
        if (id == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        try {
            coursService.terminer(user, id);
            Flash.info(req, "Bravo, ce micro-cours est terminé !");
        } catch (ServiceException e) {
            Flash.erreur(req, e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/cours?id=" + id);
    }

    static Long lireId(String valeur) {
        try {
            return Long.valueOf(valeur);
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
