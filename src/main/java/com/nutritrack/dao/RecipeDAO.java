package com.nutritrack.dao;

import com.nutritrack.model.Recipe;
import com.nutritrack.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RecipeDAO {

  public boolean createRecipe(Recipe recipe) throws Exception {
    String sql = "INSERT INTO recipes (user_id, recipe_name, instructions, total_calories, total_protein, total_carbs, total_fats, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())";

    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setInt(1, recipe.getUserId());
      pstmt.setString(2, recipe.getRecipeName());
      pstmt.setString(3, recipe.getInstructions());
      pstmt.setInt(4, recipe.getTotalCalories());
      pstmt.setDouble(5, recipe.getTotalProtein());
      pstmt.setDouble(6, recipe.getTotalCarbs());
      pstmt.setDouble(7, recipe.getTotalFats());

      return pstmt.executeUpdate() > 0;
    }
  }

  public List<Recipe> getRecipesByUser(int userId) throws Exception {
    List<Recipe> recipes = new ArrayList<>();
    String sql = "SELECT * FROM recipes WHERE user_id = ? ORDER BY created_at DESC";

    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setInt(1, userId);
      ResultSet rs = pstmt.executeQuery();

      while (rs.next()) {
        Recipe recipe = new Recipe();
        recipe.setId(rs.getInt("id"));
        recipe.setUserId(rs.getInt("user_id"));
        recipe.setRecipeName(rs.getString("recipe_name"));
        recipe.setInstructions(rs.getString("instructions"));
        recipe.setTotalCalories(rs.getInt("total_calories"));
        recipe.setTotalProtein(rs.getDouble("total_protein"));
        recipe.setTotalCarbs(rs.getDouble("total_carbs"));
        recipe.setTotalFats(rs.getDouble("total_fats"));
        recipe.setCreatedAt(rs.getString("created_at"));
        recipes.add(recipe);
      }
    }
    return recipes;
  }

  public Recipe getRecipeById(int id) throws Exception {
    String sql = "SELECT * FROM recipes WHERE id = ?";

    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setInt(1, id);
      ResultSet rs = pstmt.executeQuery();

      if (rs.next()) {
        Recipe recipe = new Recipe();
        recipe.setId(rs.getInt("id"));
        recipe.setUserId(rs.getInt("user_id"));
        recipe.setRecipeName(rs.getString("recipe_name"));
        recipe.setInstructions(rs.getString("instructions"));
        recipe.setTotalCalories(rs.getInt("total_calories"));
        recipe.setTotalProtein(rs.getDouble("total_protein"));
        recipe.setTotalCarbs(rs.getDouble("total_carbs"));
        recipe.setTotalFats(rs.getDouble("total_fats"));
        recipe.setCreatedAt(rs.getString("created_at"));
        return recipe;
      }
    }
    return null;
  }

  public boolean updateRecipe(Recipe recipe) throws Exception {
    String sql = "UPDATE recipes SET recipe_name = ?, instructions = ?, total_calories = ?, total_protein = ?, total_carbs = ?, total_fats = ? WHERE id = ?";

    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setString(1, recipe.getRecipeName());
      pstmt.setString(2, recipe.getInstructions());
      pstmt.setInt(3, recipe.getTotalCalories());
      pstmt.setDouble(4, recipe.getTotalProtein());
      pstmt.setDouble(5, recipe.getTotalCarbs());
      pstmt.setDouble(6, recipe.getTotalFats());
      pstmt.setInt(7, recipe.getId());

      return pstmt.executeUpdate() > 0;
    }
  }

  public boolean deleteRecipe(int id) throws Exception {
    String sql = "DELETE FROM recipes WHERE id = ?";

    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setInt(1, id);
      return pstmt.executeUpdate() > 0;
    }
  }
}
