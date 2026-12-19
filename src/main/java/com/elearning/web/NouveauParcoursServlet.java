package com.elearning.web;

import com.elearning.model.Niveau;
import com.elearning.service.ProfService;
import com.elearning.service.ServiceException;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/** Création d'un parcours par un professeur (protégé par AuthFilter : /prof/*). */
@WebServlet("/prof/parcours/nouveau")
public class NouveauParcoursServlet extends HttpServlet {

    private final ProfService profService = new ProfService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("niveaux", Niveau.values());
        req.getRequestDispatcher("/WEB-INF/views/prof/nouveau-parcours.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        try {
            Long id = profService.creerParcours(user.getId(), req.getParameter("titre"),
                    req.getParameter("description"), req.getParameter("niveau"));
            Flash.info(req, "Parcours créé. Ajoutez maintenant des micro-cours.");
            resp.sendRedirect(req.getContextPath() + "/prof/parcours?id=" + id);
        } catch (ServiceException e) {
            req.setAttribute("erreur", e.getMessage());
            req.setAttribute("titre", req.getParameter("titre"));
            req.setAttribute("description", req.getParameter("description"));
            req.setAttribute("niveaux", Niveau.values());
            req.getRequestDispatcher("/WEB-INF/views/prof/nouveau-parcours.jsp").forward(req, resp);
        }
    }
}
