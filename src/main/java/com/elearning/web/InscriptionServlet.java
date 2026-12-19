package com.elearning.web;

import com.elearning.service.ParcoursService;
import com.elearning.service.ServiceException;
import com.elearning.util.Flash;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/parcours/inscription")
public class InscriptionServlet extends HttpServlet {

    private final ParcoursService service = new ParcoursService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        UserSession user = (UserSession) req.getSession().getAttribute("user");

        Long parcoursId;
        try {
            parcoursId = Long.valueOf(req.getParameter("id"));
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        try {
            service.sInscrire(user.getId(), user.getRole(), parcoursId);
            Flash.info(req, "Inscription réussie. Bon apprentissage !");
        } catch (ServiceException e) {
            Flash.erreur(req, e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/parcours/detail?id=" + parcoursId);
    }
}