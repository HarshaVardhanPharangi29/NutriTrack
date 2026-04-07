package com.nutritrack.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.nutritrack.model.Food;
import com.nutritrack.util.DBConnection;

public class FoodDAO {

    // Allows user to search for "Rice" and find "White Rice"
    public List<Food> searchFood(String query) throws Exception {
        List<Food> foods = new ArrayList<>();
        String sql = "SELECT * FROM food WHERE food_name LIKE ?";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setString(1, "%" + query + "%");
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Food f = new Food();
                f.setId(rs.getInt("id"));
                f.setFoodName(rs.getString("food_name")); // Matches your SQL column
                f.setCalories(rs.getInt("calories"));
                f.setProtein(rs.getDouble("protein"));
                f.setCarbs(rs.getDouble("carbs"));
                f.setFats(rs.getDouble("fats"));
                f.setCategory(rs.getString("category"));
                foods.add(f);
            }
        }
        return foods;
    }
}