package com.elearning.web;

import com.elearning.model.Parcours;
import com.elearning.model.Role;
import com.elearning.service.CoursService;
import com.elearning.service.ParcoursService;
import com.elearning.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Optional;

@WebServlet("/parcours/detail")
public class ParcoursDetailServlet extends HttpServlet {

    private final ParcoursService service = new ParcoursService();
    private final CoursService coursService = new CoursService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id;
        try {
            id = Long.valueOf(req.getParameter("id"));
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        Optional<Parcours> parcours = service.detail(id);
        if (parcours.isEmpty()) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        UserSession user = (UserSession) req.getSession().getAttribute("user");
        boolean dejaInscrit = user.getRole() == Role.ETUDIANT
                && service.estInscrit(user.getId(), id);

        req.setAttribute("parcours", parcours.get());
        req.setAttribute("dejaInscrit", dejaInscrit);
        if (dejaInscrit) {
            req.setAttribute("statuts", coursService.statuts(user.getId(), id));
            req.setAttribute("progression", coursService.progression(user.getId(), id).orElse(null));
        }
        Flash.transferer(req);
        req.getRequestDispatcher("/WEB-INF/views/detail.jsp").forward(req, resp);
    }
}