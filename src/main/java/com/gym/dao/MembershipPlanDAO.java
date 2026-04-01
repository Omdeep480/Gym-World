package com.gym.dao;

import com.gym.model.MembershipPlan;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MembershipPlanDAO {

    public List<MembershipPlan> getAllPlans() {
        List<MembershipPlan> list = new ArrayList<>();
        String sql = "SELECT * FROM membership_plans ORDER BY price ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<MembershipPlan> getActivePlans() {
        List<MembershipPlan> list = new ArrayList<>();
        String sql = "SELECT * FROM membership_plans WHERE is_active = TRUE ORDER BY price ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public MembershipPlan getPlanById(int id) {
        String sql = "SELECT * FROM membership_plans WHERE plan_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean addPlan(MembershipPlan p) {
        String sql = "INSERT INTO membership_plans (plan_name, duration_months, price, description, is_active) " +
                     "VALUES (?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getPlanName());
            ps.setInt(2, p.getDurationMonths());
            ps.setDouble(3, p.getPrice());
            ps.setString(4, p.getDescription());
            ps.setBoolean(5, p.isActive());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updatePlan(MembershipPlan p) {
        String sql = "UPDATE membership_plans SET plan_name=?, duration_months=?, price=?, " +
                     "description=?, is_active=? WHERE plan_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getPlanName());
            ps.setInt(2, p.getDurationMonths());
            ps.setDouble(3, p.getPrice());
            ps.setString(4, p.getDescription());
            ps.setBoolean(5, p.isActive());
            ps.setInt(6, p.getPlanId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deletePlan(int id) {
        String sql = "DELETE FROM membership_plans WHERE plan_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    private MembershipPlan mapRow(ResultSet rs) throws SQLException {
        return new MembershipPlan(
            rs.getInt("plan_id"),
            rs.getString("plan_name"),
            rs.getInt("duration_months"),
            rs.getDouble("price"),
            rs.getString("description"),
            rs.getBoolean("is_active")
        );
    }
}
