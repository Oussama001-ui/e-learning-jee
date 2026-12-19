package com.elearning.web;

import com.elearning.model.MicroCours;
import com.elearning.model.Parcours;
import com.elearning.service.ProfService;
import com.elearning.service.QuizService;
import com.elearning.service.ServiceException;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/**
 * Page de gestion d'un parcours : liste des micro-cours, ajout d'un micro-cours,
 * ajout d'une question de quiz et publication.
 */
@WebServlet("/prof/parcours")
public class GestionParcoursServlet extends HttpServlet {

    private final ProfService profService = new ProfService();
    private final QuizService quizService = new QuizService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id = CoursServlet.lireId(req.getParameter("id"));
        if (id == null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        Parcours parcours;
        try {
            parcours = profService.parcoursAGerer(user, id);
        } catch (ServiceException e) {
            Flash.erreur(req, e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        // nombre de questions du quiz de chaque micro-cours
        Map<Long, Integer> nbQuestions = new HashMap<>();
        for (MicroCours m : parcours.getMicroCours()) {
            nbQuestions.put(m.getId(),
                    quizService.quizDuCours(m.getId()).map(q -> q.getQuestions().size()).orElse(0));
        }

        req.setAttribute("parcours", parcours);
        req.setAttribute("nbQuestions", nbQuestions);
        Flash.transferer(req);
        req.getRequestDispatcher("/WEB-INF/views/prof/gestion-parcours.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        Long id = CoursServlet.lireId(req.getParameter("id"));
        if (id == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        String action = req.getParameter("action");
        try {
            if ("microcours".equals(action)) {
                profService.ajouterMicroCours(user, id, req.getParameter("titre"),
                        req.getParameter("contenu"), req.getParameter("duree"));
                Flash.info(req, "Micro-cours ajouté.");
            } else if ("question".equals(action)) {
                profService.ajouterQuestion(user, CoursServlet.lireId(req.getParameter("microCours")),
                        req.getParameter("enonce"), req.getParameterValues("choix"),
                        req.getParameter("correct"));
                Flash.info(req, "Question ajoutée au quiz.");
            } else if ("publier".equals(action)) {
                profService.changerPublication(user, id, true);
                Flash.info(req, "Le parcours est maintenant visible dans le catalogue.");
            } else if ("depublier".equals(action)) {
                profService.changerPublication(user, id, false);
                Flash.info(req, "Le parcours n'est plus visible dans le catalogue.");
            }
        } catch (ServiceException e) {
            Flash.erreur(req, e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/prof/parcours?id=" + id);
    }
}
