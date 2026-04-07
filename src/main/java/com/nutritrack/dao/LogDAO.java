package com.nutritrack.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import com.nutritrack.util.DBConnection;

public class LogDAO {

    public boolean addLog(int userId, int foodId, double quantityGrams) throws Exception {
        String sql = "INSERT INTO daily_logs (user_id, food_id, quantity, log_date) VALUES (?, ?, ?, CURDATE())";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            pstmt.setInt(2, foodId);
            pstmt.setDouble(3, quantityGrams);

            return pstmt.executeUpdate() > 0;
        }
    }

    public List<LogEntry> getLogsForUser(int userId) throws Exception {
        List<LogEntry> logs = new ArrayList<>();
        // Updated SQL to include protein, carbs, and fats from the foods table
        String sql = "SELECT f.food_name, f.calories, f.protein, f.carbs, f.fats, dl.quantity " +
                "FROM daily_logs dl " +
                "JOIN food f ON dl.food_id = f.id " +
                "WHERE dl.user_id = ? AND dl.log_date = CURDATE()";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    LogEntry entry = new LogEntry();
                    entry.setFoodName(rs.getString("food_name"));
                    entry.setCalories(rs.getInt("calories"));
                    entry.setQuantity(rs.getInt("quantity"));
                    entry.setProtein(rs.getDouble("protein"));
                    entry.setCarbs(rs.getDouble("carbs"));
                    entry.setFats(rs.getDouble("fats"));
                    logs.add(entry);
                }
            }
        }
        return logs;
    }
}