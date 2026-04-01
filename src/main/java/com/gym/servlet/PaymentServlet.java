package com.gym.servlet;

import com.gym.dao.*;
import com.gym.model.Payment;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/payments")
public class PaymentServlet extends HttpServlet {

    private final PaymentDAO paymentDAO     = new PaymentDAO();
    private final MemberDAO memberDAO       = new MemberDAO();
    private final MembershipPlanDAO planDAO = new MembershipPlanDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;

        String action = req.getParameter("action");
        if ("add".equals(action)) {
            req.setAttribute("members", memberDAO.getAllMembers());
            req.setAttribute("plans",   planDAO.getActivePlans());
            req.getRequestDispatcher("/jsp/admin/addPayment.jsp").forward(req, resp);
        } else {
            req.setAttribute("payments", paymentDAO.getAllPayments());
            req.getRequestDispatcher("/jsp/admin/payments.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;

        Payment p = new Payment();
        p.setMemberId(Integer.parseInt(req.getParameter("memberId")));
        p.setPlanId(Integer.parseInt(req.getParameter("planId")));
        p.setAmount(Double.parseDouble(req.getParameter("amount")));
        p.setPaymentDate(Date.valueOf(req.getParameter("paymentDate")));
        p.setPaymentMethod(req.getParameter("paymentMethod"));
        p.setStatus(req.getParameter("status"));
        p.setRemarks(req.getParameter("remarks"));

        boolean success = paymentDAO.addPayment(p);
        resp.sendRedirect(req.getContextPath() + "/payments?msg=" + (success ? "added" : "error"));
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
