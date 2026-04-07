package com.nutritrack.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.nutritrack.dao.RecipeDAO;
import com.nutritrack.model.Recipe;
import com.nutritrack.model.User;

@WebServlet("/RecipeServlet")
public class RecipeServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private RecipeDAO recipeDAO = new RecipeDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser == null) {
            response.sendRedirect("index.jsp?msg=Please login first");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("create".equals(action)) {
                Recipe recipe = new Recipe();
                recipe.setUserId(currentUser.getId());
                recipe.setRecipeName(request.getParameter("recipeName"));
                recipe.setInstructions(request.getParameter("instructions"));
                recipe.setTotalCalories(Integer.parseInt(request.getParameter("totalCalories")));
                recipe.setTotalProtein(Double.parseDouble(request.getParameter("totalProtein")));
                recipe.setTotalCarbs(Double.parseDouble(request.getParameter("totalCarbs")));
                recipe.setTotalFats(Double.parseDouble(request.getParameter("totalFats")));
                
                boolean success = recipeDAO.createRecipe(recipe);
                
                if (success) {
                    response.sendRedirect("meals.jsp?msg=created");
                } else {
                    response.sendRedirect("meals.jsp?msg=error");
                }
                
            } else if ("delete".equals(action)) {
                int recipeId = Integer.parseInt(request.getParameter("recipeId"));
                boolean success = recipeDAO.deleteRecipe(recipeId);
                
                if (success) {
                    response.sendRedirect("meals.jsp?msg=deleted");
                } else {
                    response.sendRedirect("meals.jsp?msg=error");
                }
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("meals.jsp?msg=error");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("meals.jsp?msg=error");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }
}
