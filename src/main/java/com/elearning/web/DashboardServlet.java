package com.elearning.web;

import com.elearning.model.Role;
import com.elearning.service.AdminService;
import com.elearning.service.CoursService;
import com.elearning.service.ParcoursService;
import com.elearning.service.ProfService;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final ParcoursService parcoursService = new ParcoursService();
    private final CoursService coursService = new CoursService();
    private final ProfService profService = new ProfService();
    private final AdminService adminService = new AdminService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        UserSession user = (UserSession) req.getSession().getAttribute("user");
        if (user.getRole() == Role.ETUDIANT) {
            req.setAttribute("mesParcours", parcoursService.mesParcours(user.getId()));
            req.setAttribute("badges", coursService.badges(user.getId()));
        } else if (user.getRole() == Role.PROF) {
            req.setAttribute("parcoursProf", profService.mesParcours(user.getId()));
        } else {
            req.setAttribute("stats", adminService.statistiques());
            req.setAttribute("parcoursProf", profService.tousLesParcours());
        }
        Flash.transferer(req);
        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}
