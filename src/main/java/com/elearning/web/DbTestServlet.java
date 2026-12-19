package com.elearning.web;

import com.elearning.model.Parcours;
import com.elearning.model.Utilisateur;
import com.elearning.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/db-test")
public class DbTestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        EntityManager em = null;
        try {
            em = JpaUtil.createEntityManager();

            List<Utilisateur> users = em.createQuery(
                    "SELECT u FROM Utilisateur u ORDER BY u.id", Utilisateur.class).getResultList();
            out.println("<h2>Utilisateurs</h2><ul>");
            for (Utilisateur u : users) {
                out.println("<li>" + u.getPrenom() + " " + u.getNom()
                        + " (" + u.getRole() + ") - " + u.getEmail() + "</li>");
            }
            out.println("</ul>");

            List<Parcours> parcours = em.createQuery(
                    "SELECT p FROM Parcours p ORDER BY p.id", Parcours.class).getResultList();
            out.println("<h2>Parcours</h2><ul>");
            for (Parcours p : parcours) {
                out.println("<li>" + p.getTitre() + " - prof : " + p.getProf().getNom()
                        + " - " + p.getMicroCours().size() + " micro-cours</li>");
            }
            out.println("</ul>");
        } catch (Exception e) {
            resp.setStatus(500);
            out.println("<h1>Erreur</h1><pre>" + e + "</pre>");
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }
}