package com.gym.servlet;

import com.gym.dao.MembershipPlanDAO;
import com.gym.model.MembershipPlan;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/plans")
public class MembershipPlanServlet extends HttpServlet {

    private final MembershipPlanDAO dao = new MembershipPlanDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;

        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            dao.deletePlan(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect(req.getContextPath() + "/plans?msg=deleted");
        } else {
            req.setAttribute("plans", dao.getAllPlans());
            req.getRequestDispatcher("/jsp/admin/plans.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;

        MembershipPlan p = new MembershipPlan();
        p.setPlanName(req.getParameter("planName"));
        p.setDurationMonths(Integer.parseInt(req.getParameter("durationMonths")));
        p.setPrice(Double.parseDouble(req.getParameter("price")));
        p.setDescription(req.getParameter("description"));
        p.setActive(true);

        boolean success = dao.addPlan(p);
        resp.sendRedirect(req.getContextPath() + "/plans?msg=" + (success ? "added" : "error"));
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
