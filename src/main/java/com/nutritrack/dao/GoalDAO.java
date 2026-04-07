package com.nutritrack.dao;

import com.nutritrack.model.Goal;
import com.nutritrack.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GoalDAO {
    
    public boolean createGoal(Goal goal) throws Exception {
        String sql = "INSERT INTO goals (user_id, goal_type, target_weight, target_calories, target_protein, target_carbs, target_fats, start_date, end_date, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, goal.getUserId());
            pstmt.setString(2, goal.getGoalType());
            pstmt.setDouble(3, goal.getTargetWeight());
            pstmt.setInt(4, goal.getTargetCalories());
            pstmt.setDouble(5, goal.getTargetProtein());
            pstmt.setDouble(6, goal.getTargetCarbs());
            pstmt.setDouble(7, goal.getTargetFats());
            pstmt.setString(8, goal.getStartDate());
            pstmt.setString(9, goal.getEndDate());
            pstmt.setBoolean(10, goal.isActive());
            
            return pstmt.executeUpdate() > 0;
        }
    }
    
    public List<Goal> getGoalsByUser(int userId) throws Exception {
        List<Goal> goals = new ArrayList<>();
        String sql = "SELECT * FROM goals WHERE user_id = ? ORDER BY start_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Goal goal = new Goal();
                goal.setId(rs.getInt("id"));
                goal.setUserId(rs.getInt("user_id"));
                goal.setGoalType(rs.getString("goal_type"));
                goal.setTargetWeight(rs.getDouble("target_weight"));
                goal.setTargetCalories(rs.getInt("target_calories"));
                goal.setTargetProtein(rs.getDouble("target_protein"));
                goal.setTargetCarbs(rs.getDouble("target_carbs"));
                goal.setTargetFats(rs.getDouble("target_fats"));
                goal.setStartDate(rs.getString("start_date"));
                goal.setEndDate(rs.getString("end_date"));
                goal.setActive(rs.getBoolean("is_active"));
                goals.add(goal);
            }
        }
        return goals;
    }
    
    public Goal getActiveGoal(int userId) throws Exception {
        String sql = "SELECT * FROM goals WHERE user_id = ? AND is_active = true LIMIT 1";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Goal goal = new Goal();
                goal.setId(rs.getInt("id"));
                goal.setUserId(rs.getInt("user_id"));
                goal.setGoalType(rs.getString("goal_type"));
                goal.setTargetWeight(rs.getDouble("target_weight"));
                goal.setTargetCalories(rs.getInt("target_calories"));
                goal.setTargetProtein(rs.getDouble("target_protein"));
                goal.setTargetCarbs(rs.getDouble("target_carbs"));
                goal.setTargetFats(rs.getDouble("target_fats"));
                goal.setStartDate(rs.getString("start_date"));
                goal.setEndDate(rs.getString("end_date"));
                goal.setActive(rs.getBoolean("is_active"));
                return goal;
            }
        }
        return null;
    }
    
    public boolean deactivateGoal(int goalId) throws Exception {
        String sql = "UPDATE goals SET is_active = false WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, goalId);
            return pstmt.executeUpdate() > 0;
        }
    }
    
    public boolean updateGoal(Goal goal) throws Exception {
        String sql = "UPDATE goals SET goal_type = ?, target_weight = ?, target_calories = ?, target_protein = ?, target_carbs = ?, target_fats = ?, start_date = ?, end_date = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, goal.getGoalType());
            pstmt.setDouble(2, goal.getTargetWeight());
            pstmt.setInt(3, goal.getTargetCalories());
            pstmt.setDouble(4, goal.getTargetProtein());
            pstmt.setDouble(5, goal.getTargetCarbs());
            pstmt.setDouble(6, goal.getTargetFats());
            pstmt.setString(7, goal.getStartDate());
            pstmt.setString(8, goal.getEndDate());
            pstmt.setInt(9, goal.getId());
            
            return pstmt.executeUpdate() > 0;
        }
    }
}
