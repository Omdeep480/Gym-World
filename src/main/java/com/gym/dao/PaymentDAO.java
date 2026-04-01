package com.gym.dao;

import com.gym.model.Payment;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PaymentDAO {

    public List<Payment> getAllPayments() {
        List<Payment> list = new ArrayList<>();
        String sql = "SELECT p.*, CONCAT(m.first_name,' ',m.last_name) AS member_name, mp.plan_name " +
                     "FROM payments p " +
                     "JOIN members m ON p.member_id = m.member_id " +
                     "JOIN membership_plans mp ON p.plan_id = mp.plan_id " +
                     "ORDER BY p.payment_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Payment> getPaymentsByMember(int memberId) {
        List<Payment> list = new ArrayList<>();
        String sql = "SELECT p.*, CONCAT(m.first_name,' ',m.last_name) AS member_name, mp.plan_name " +
                     "FROM payments p " +
                     "JOIN members m ON p.member_id = m.member_id " +
                     "JOIN membership_plans mp ON p.plan_id = mp.plan_id " +
                     "WHERE p.member_id = ? ORDER BY p.payment_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, memberId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean addPayment(Payment p) {
        String sql = "INSERT INTO payments (member_id, plan_id, amount, payment_date, " +
                     "payment_method, status, remarks) VALUES (?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getMemberId());
            ps.setInt(2, p.getPlanId());
            ps.setDouble(3, p.getAmount());
            ps.setDate(4, p.getPaymentDate());
            ps.setString(5, p.getPaymentMethod());
            ps.setString(6, p.getStatus());
            ps.setString(7, p.getRemarks());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(amount), 0) FROM payments WHERE status = 'PAID'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public double getMonthlyRevenue() {
        String sql = "SELECT COALESCE(SUM(amount), 0) FROM payments WHERE status='PAID' " +
                     "AND MONTH(payment_date)=MONTH(CURDATE()) AND YEAR(payment_date)=YEAR(CURDATE())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Payment mapRow(ResultSet rs) throws SQLException {
        Payment p = new Payment(
            rs.getInt("payment_id"),
            rs.getInt("member_id"),
            rs.getInt("plan_id"),
            rs.getDouble("amount"),
            rs.getDate("payment_date"),
            rs.getString("payment_method"),
            rs.getString("status"),
            rs.getString("remarks")
        );
        try { p.setMemberName(rs.getString("member_name")); } catch (SQLException ignored) {}
        try { p.setPlanName(rs.getString("plan_name")); } catch (SQLException ignored) {}
        return p;
    }
}
