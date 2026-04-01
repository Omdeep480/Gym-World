package com.gym.servlet;

import com.gym.dao.TrainerDAO;
import com.gym.model.Trainer;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/trainers")
public class TrainerServlet extends HttpServlet {

    private final TrainerDAO dao = new TrainerDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add":
                req.getRequestDispatcher("/jsp/admin/addTrainer.jsp").forward(req, resp);
                break;
            case "delete":
                dao.deleteTrainer(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/trainers?msg=deleted");
                break;
            default:
                req.setAttribute("trainers", dao.getAllTrainers());
                req.getRequestDispatcher("/jsp/admin/trainers.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;

        Trainer t = new Trainer();
        t.setFirstName(req.getParameter("firstName"));
        t.setLastName(req.getParameter("lastName"));
        t.setEmail(req.getParameter("email"));
        t.setPhone(req.getParameter("phone"));
        t.setSpecialization(req.getParameter("specialization"));
        t.setExperienceYears(Integer.parseInt(req.getParameter("experienceYears")));
        t.setSalary(Double.parseDouble(req.getParameter("salary")));
        t.setJoiningDate(Date.valueOf(req.getParameter("joiningDate")));
        t.setActive(true);

        boolean success = dao.addTrainer(t);
        resp.sendRedirect(req.getContextPath() + "/trainers?msg=" + (success ? "added" : "error"));
    }

    private boolean isAuthenticated(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return false;
        }
        return true;
    }
}
