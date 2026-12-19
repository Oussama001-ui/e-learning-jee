package com.elearning.web;

import com.elearning.model.Role;
import com.elearning.service.AdminService;
import com.elearning.service.ServiceException;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/** Gestion des comptes par l'administrateur (protégé par AuthFilter : /admin/*). */
@WebServlet("/admin/utilisateurs")
public class AdminUtilisateursServlet extends HttpServlet {

    private final AdminService adminService = new AdminService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("utilisateurs", adminService.utilisateurs());
        req.setAttribute("roles", Role.values());
        Flash.transferer(req);
        req.getRequestDispatcher("/WEB-INF/views/admin/utilisateurs.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        UserSession admin = (UserSession) req.getSession().getAttribute("user");
        Long id = CoursServlet.lireId(req.getParameter("id"));
        try {
            adminService.modifier(admin.getId(), id, req.getParameter("role"),
                    req.getParameter("actif") != null);
            Flash.info(req, "Compte mis à jour.");
        } catch (ServiceException e) {
            Flash.erreur(req, e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/admin/utilisateurs");
    }
}
