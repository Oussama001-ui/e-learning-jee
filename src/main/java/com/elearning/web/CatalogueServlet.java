package com.elearning.web;

import com.elearning.model.Niveau;
import com.elearning.model.Role;
import com.elearning.service.ParcoursService;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Set;

@WebServlet("/parcours")
public class CatalogueServlet extends HttpServlet {

    private final ParcoursService service = new ParcoursService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String q = req.getParameter("q");
        Niveau niveau = lireNiveau(req.getParameter("niveau"));
        UserSession user = (UserSession) req.getSession().getAttribute("user");

        req.setAttribute("parcours", service.catalogue(q, niveau));
        req.setAttribute("q", q);
        req.setAttribute("niveau", niveau);
        req.setAttribute("niveaux", Niveau.values());
        Set<Long> inscrits = (user.getRole() == Role.ETUDIANT)
                ? service.idsParcoursInscrits(user.getId())
                : Set.of();
        req.setAttribute("inscrits", inscrits);

        Flash.transferer(req);
        req.getRequestDispatcher("/WEB-INF/views/catalogue.jsp").forward(req, resp);
    }

    private static Niveau lireNiveau(String valeur) {
        if (valeur == null || valeur.isBlank()) {
            return null;
        }
        try {
            return Niveau.valueOf(valeur);
        } catch (IllegalArgumentException e) {
            return null;             // valeur truquée dans l'URL : on ignore le filtre
        }
    }
}