package com.elearning.web;

import com.elearning.model.MicroCours;
import com.elearning.model.Question;
import com.elearning.model.Quiz;
import com.elearning.model.Role;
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
import java.util.HashMap;
import java.util.Map;

/** GET /quiz?cours=... : afficher le quiz.  POST : corriger et afficher le résultat. */
@WebServlet("/quiz")
public class QuizServlet extends HttpServlet {

    private final CoursService coursService = new CoursService();
    private final QuizService quizService = new QuizService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Quiz quiz = charger(req, resp);
        if (quiz == null) {
            return;
        }
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        req.setAttribute("quiz", quiz);
        req.setAttribute("tentatives", quizService.tentatives(user.getId(), quiz.getId()));
        req.getRequestDispatcher("/WEB-INF/views/quiz.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Quiz quiz = charger(req, resp);
        if (quiz == null) {
            return;
        }
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        if (user.getRole() != Role.ETUDIANT) {
            Flash.erreur(req, "Seuls les étudiants peuvent passer un quiz.");
            resp.sendRedirect(req.getContextPath() + "/cours?id=" + quiz.getMicroCours().getId());
            return;
        }

        // les boutons radio s'appellent "q<id de la question>" et valent l'id du choix
        Map<Long, Long> reponses = new HashMap<>();
        for (Question q : quiz.getQuestions()) {
            Long choix = CoursServlet.lireId(req.getParameter("q" + q.getId()));
            if (choix != null) {
                reponses.put(q.getId(), choix);
            }
        }
        double note = quizService.corriger(user.getId(), quiz, reponses);

        req.setAttribute("quiz", quiz);
        req.setAttribute("reponses", reponses);
        req.setAttribute("note", note);
        req.setAttribute("reussi", note >= quiz.getNoteReussite());
        req.getRequestDispatcher("/WEB-INF/views/resultat.jsp").forward(req, resp);
    }

    /** Vérifie l'accès au cours puis charge son quiz. Retourne null si la réponse est déjà envoyée. */
    private Quiz charger(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long coursId = CoursServlet.lireId(req.getParameter("cours"));
        if (coursId == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return null;
        }
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        try {
            MicroCours cours = coursService.ouvrir(user, coursId);
            req.setAttribute("cours", cours);
        } catch (ServiceException e) {
            Flash.erreur(req, e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/parcours");
            return null;
        }
        Quiz quiz = quizService.quizDuCours(coursId).orElse(null);
        if (quiz == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
        return quiz;
    }
}
