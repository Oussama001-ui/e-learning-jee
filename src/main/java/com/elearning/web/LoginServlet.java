package com.elearning.web;

import com.elearning.model.Utilisateur;
import com.elearning.service.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Optional;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String email = req.getParameter("email");
        String motDePasse = req.getParameter("motDePasse");

        Optional<Utilisateur> utilisateur = authService.authentifier(email, motDePasse);
        if (utilisateur.isPresent()) {
            HttpSession ancienne = req.getSession(false);
            if (ancienne != null) {
                ancienne.invalidate();               // nouvelle session après login (sécurité)
            }
            req.getSession(true).setAttribute("user", new UserSession(utilisateur.get()));
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        } else {
            req.setAttribute("erreur", "E-mail ou mot de passe incorrect.");
            req.setAttribute("email", email);
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
        }
    }
}