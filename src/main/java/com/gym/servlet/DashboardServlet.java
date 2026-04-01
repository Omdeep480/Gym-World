package com.gym.servlet;

import com.gym.dao.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        MemberDAO memberDAO       = new MemberDAO();
        TrainerDAO trainerDAO     = new TrainerDAO();
        PaymentDAO paymentDAO     = new PaymentDAO();
        MembershipPlanDAO planDAO = new MembershipPlanDAO();

        req.setAttribute("activeMembers",  memberDAO.countActiveMembers());
        req.setAttribute("activeTrainers", trainerDAO.countActiveTrainers());
        req.setAttribute("totalRevenue",   paymentDAO.getTotalRevenue());
        req.setAttribute("monthlyRevenue", paymentDAO.getMonthlyRevenue());
        req.setAttribute("recentPayments", paymentDAO.getAllPayments());
        req.setAttribute("activePlans",    planDAO.getActivePlans().size());

        req.getRequestDispatcher("/jsp/admin/dashboard.jsp").forward(req, resp);
    }
}
