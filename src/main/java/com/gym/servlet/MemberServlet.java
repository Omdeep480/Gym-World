package com.gym.servlet;

import com.gym.dao.*;
import com.gym.model.Member;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/members")
public class MemberServlet extends HttpServlet {

    private final MemberDAO memberDAO   = new MemberDAO();
    private final TrainerDAO trainerDAO = new TrainerDAO();
    private final MembershipPlanDAO planDAO = new MembershipPlanDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;  // FIX: return after redirect

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add":
                req.setAttribute("plans", planDAO.getActivePlans());
                req.setAttribute("trainers", trainerDAO.getAllTrainers());
                req.getRequestDispatcher("/jsp/admin/addMember.jsp").forward(req, resp);
                break;

            case "edit":
                int editId = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("member", memberDAO.getMemberById(editId));
                req.setAttribute("plans", planDAO.getActivePlans());
                req.setAttribute("trainers", trainerDAO.getAllTrainers());
                req.getRequestDispatcher("/jsp/admin/editMember.jsp").forward(req, resp);
                break;

            case "delete":
                int delId = Integer.parseInt(req.getParameter("id"));
                memberDAO.deleteMember(delId);
                resp.sendRedirect(req.getContextPath() + "/members?msg=deleted");
                break;

            case "search":
                String keyword = req.getParameter("q");
                req.setAttribute("members", memberDAO.searchMembers(keyword));
                req.setAttribute("searchQuery", keyword);
                req.getRequestDispatcher("/jsp/admin/members.jsp").forward(req, resp);
                break;

            default:
                req.setAttribute("members", memberDAO.getAllMembers());
                req.getRequestDispatcher("/jsp/admin/members.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isAuthenticated(req, resp)) return;  // FIX: return after redirect

        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Member m = buildMemberFromRequest(req);
            boolean success = memberDAO.addMember(m);
            resp.sendRedirect(req.getContextPath() + "/members?msg=" + (success ? "added" : "error"));

        } else if ("edit".equals(action)) {
            Member m = buildMemberFromRequest(req);
            m.setMemberId(Integer.parseInt(req.getParameter("memberId")));
            boolean success = memberDAO.updateMember(m);
            resp.sendRedirect(req.getContextPath() + "/members?msg=" + (success ? "updated" : "error"));
        }
    }

    private Member buildMemberFromRequest(HttpServletRequest req) {
        Member m = new Member();
        m.setFirstName(req.getParameter("firstName"));
        m.setLastName(req.getParameter("lastName"));
        m.setEmail(req.getParameter("email"));
        m.setPhone(req.getParameter("phone"));
        m.setAddress(req.getParameter("address"));
        m.setGender(req.getParameter("gender"));
        m.setStatus(req.getParameter("status"));

        String dob = req.getParameter("dateOfBirth");
        if (dob != null && !dob.isEmpty()) m.setDateOfBirth(Date.valueOf(dob));

        String joinDate = req.getParameter("joinDate");
        if (joinDate != null && !joinDate.isEmpty()) m.setJoinDate(Date.valueOf(joinDate));

        String endDate = req.getParameter("membershipEndDate");
        if (endDate != null && !endDate.isEmpty()) m.setMembershipEndDate(Date.valueOf(endDate));

        String planId = req.getParameter("planId");
        if (planId != null && !planId.isEmpty()) m.setPlanId(Integer.parseInt(planId));

        String trainerId = req.getParameter("trainerId");
        if (trainerId != null && !trainerId.isEmpty()) m.setTrainerId(Integer.parseInt(trainerId));

        return m;
    }

    // FIX: returns boolean so callers can do "if (!isAuthenticated(...)) return;"
    private boolean isAuthenticated(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return false;
        }
        return true;
    }
}
