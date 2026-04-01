package com.gym.dao;

import com.gym.model.Member;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MemberDAO {

    public List<Member> getAllMembers() {
        List<Member> members = new ArrayList<>();
        String sql = "SELECT m.*, mp.plan_name, CONCAT(t.first_name,' ',t.last_name) AS trainer_name " +
                     "FROM members m " +
                     "LEFT JOIN membership_plans mp ON m.plan_id = mp.plan_id " +
                     "LEFT JOIN trainers t ON m.trainer_id = t.trainer_id " +
                     "ORDER BY m.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) members.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return members;
    }

    public Member getMemberById(int memberId) {
        String sql = "SELECT m.*, mp.plan_name, CONCAT(t.first_name,' ',t.last_name) AS trainer_name " +
                     "FROM members m " +
                     "LEFT JOIN membership_plans mp ON m.plan_id = mp.plan_id " +
                     "LEFT JOIN trainers t ON m.trainer_id = t.trainer_id " +
                     "WHERE m.member_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, memberId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean addMember(Member m) {
        String sql = "INSERT INTO members (first_name, last_name, email, phone, address, " +
                     "date_of_birth, gender, plan_id, trainer_id, join_date, membership_end_date, status) " +
                     "VALUES (?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getFirstName());
            ps.setString(2, m.getLastName());
            ps.setString(3, m.getEmail());
            ps.setString(4, m.getPhone());
            ps.setString(5, m.getAddress());
            ps.setDate(6, m.getDateOfBirth());
            ps.setString(7, m.getGender());
            // FIX: use setNull if planId/trainerId is 0 (not selected)
            if (m.getPlanId() > 0) ps.setInt(8, m.getPlanId()); else ps.setNull(8, Types.INTEGER);
            if (m.getTrainerId() > 0) ps.setInt(9, m.getTrainerId()); else ps.setNull(9, Types.INTEGER);
            ps.setDate(10, m.getJoinDate());
            ps.setDate(11, m.getMembershipEndDate());
            ps.setString(12, m.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateMember(Member m) {
        String sql = "UPDATE members SET first_name=?, last_name=?, email=?, phone=?, address=?, " +
                     "date_of_birth=?, gender=?, plan_id=?, trainer_id=?, join_date=?, " +
                     "membership_end_date=?, status=? WHERE member_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getFirstName());
            ps.setString(2, m.getLastName());
            ps.setString(3, m.getEmail());
            ps.setString(4, m.getPhone());
            ps.setString(5, m.getAddress());
            ps.setDate(6, m.getDateOfBirth());
            ps.setString(7, m.getGender());
            if (m.getPlanId() > 0) ps.setInt(8, m.getPlanId()); else ps.setNull(8, Types.INTEGER);
            if (m.getTrainerId() > 0) ps.setInt(9, m.getTrainerId()); else ps.setNull(9, Types.INTEGER);
            ps.setDate(10, m.getJoinDate());
            ps.setDate(11, m.getMembershipEndDate());
            ps.setString(12, m.getStatus());
            ps.setInt(13, m.getMemberId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteMember(int memberId) {
        String sql = "DELETE FROM members WHERE member_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, memberId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<Member> searchMembers(String keyword) {
        List<Member> members = new ArrayList<>();
        if (keyword == null || keyword.trim().isEmpty()) return getAllMembers();
        String sql = "SELECT m.*, mp.plan_name, CONCAT(t.first_name,' ',t.last_name) AS trainer_name " +
                     "FROM members m " +
                     "LEFT JOIN membership_plans mp ON m.plan_id = mp.plan_id " +
                     "LEFT JOIN trainers t ON m.trainer_id = t.trainer_id " +
                     "WHERE m.first_name LIKE ? OR m.last_name LIKE ? OR m.email LIKE ? OR m.phone LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String kw = "%" + keyword.trim() + "%";
            ps.setString(1, kw); ps.setString(2, kw);
            ps.setString(3, kw); ps.setString(4, kw);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) members.add(mapRow(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return members;
    }

    public int countActiveMembers() {
        String sql = "SELECT COUNT(*) FROM members WHERE status = 'ACTIVE'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Member mapRow(ResultSet rs) throws SQLException {
        Member m = new Member();
        m.setMemberId(rs.getInt("member_id"));
        m.setFirstName(rs.getString("first_name"));
        m.setLastName(rs.getString("last_name"));
        m.setEmail(rs.getString("email"));
        m.setPhone(rs.getString("phone"));
        m.setAddress(rs.getString("address"));
        m.setDateOfBirth(rs.getDate("date_of_birth"));
        m.setGender(rs.getString("gender"));
        m.setPlanId(rs.getInt("plan_id"));
        m.setTrainerId(rs.getInt("trainer_id"));
        m.setJoinDate(rs.getDate("join_date"));
        m.setMembershipEndDate(rs.getDate("membership_end_date"));
        m.setStatus(rs.getString("status"));
        try { m.setPlanName(rs.getString("plan_name")); } catch (SQLException ignored) {}
        try { m.setTrainerName(rs.getString("trainer_name")); } catch (SQLException ignored) {}
        return m;
    }
}
