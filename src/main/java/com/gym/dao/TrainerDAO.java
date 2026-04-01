package com.gym.dao;

import com.gym.model.Trainer;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TrainerDAO {

    public List<Trainer> getAllTrainers() {
        List<Trainer> list = new ArrayList<>();
        String sql = "SELECT * FROM trainers ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Trainer getTrainerById(int id) {
        String sql = "SELECT * FROM trainers WHERE trainer_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean addTrainer(Trainer t) {
        String sql = "INSERT INTO trainers (first_name, last_name, email, phone, specialization, " +
                     "experience_years, salary, joining_date, is_active) VALUES (?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getFirstName());
            ps.setString(2, t.getLastName());
            ps.setString(3, t.getEmail());
            ps.setString(4, t.getPhone());
            ps.setString(5, t.getSpecialization());
            ps.setInt(6, t.getExperienceYears());
            ps.setDouble(7, t.getSalary());
            ps.setDate(8, t.getJoiningDate());
            ps.setBoolean(9, t.isActive());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateTrainer(Trainer t) {
        String sql = "UPDATE trainers SET first_name=?, last_name=?, email=?, phone=?, " +
                     "specialization=?, experience_years=?, salary=?, joining_date=?, is_active=? " +
                     "WHERE trainer_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getFirstName());
            ps.setString(2, t.getLastName());
            ps.setString(3, t.getEmail());
            ps.setString(4, t.getPhone());
            ps.setString(5, t.getSpecialization());
            ps.setInt(6, t.getExperienceYears());
            ps.setDouble(7, t.getSalary());
            ps.setDate(8, t.getJoiningDate());
            ps.setBoolean(9, t.isActive());
            ps.setInt(10, t.getTrainerId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteTrainer(int id) {
        String sql = "DELETE FROM trainers WHERE trainer_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int countActiveTrainers() {
        String sql = "SELECT COUNT(*) FROM trainers WHERE is_active = TRUE";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Trainer mapRow(ResultSet rs) throws SQLException {
        return new Trainer(
            rs.getInt("trainer_id"),
            rs.getString("first_name"),
            rs.getString("last_name"),
            rs.getString("email"),
            rs.getString("phone"),
            rs.getString("specialization"),
            rs.getInt("experience_years"),
            rs.getDouble("salary"),
            rs.getDate("joining_date"),
            rs.getBoolean("is_active")
        );
    }
}
