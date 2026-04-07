package com.nutritrack.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.nutritrack.dao.GoalDAO;
import com.nutritrack.model.Goal;
import com.nutritrack.model.User;

@WebServlet("/GoalServlet")
public class GoalServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private GoalDAO goalDAO = new GoalDAO();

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
                // Deactivate any existing active goals
                Goal existingActiveGoal = goalDAO.getActiveGoal(currentUser.getId());
                if (existingActiveGoal != null) {
                    goalDAO.deactivateGoal(existingActiveGoal.getId());
                }
                
                // Create new goal
                Goal goal = new Goal();
                goal.setUserId(currentUser.getId());
                goal.setGoalType(request.getParameter("goalType"));
                goal.setTargetWeight(Double.parseDouble(request.getParameter("targetWeight")));
                goal.setTargetCalories(Integer.parseInt(request.getParameter("targetCalories")));
                goal.setTargetProtein(Double.parseDouble(request.getParameter("targetProtein")));
                goal.setTargetCarbs(Double.parseDouble(request.getParameter("targetCarbs")));
                goal.setTargetFats(Double.parseDouble(request.getParameter("targetFats")));
                goal.setStartDate(request.getParameter("startDate"));
                goal.setEndDate(request.getParameter("endDate"));
                goal.setActive(true);
                
                boolean success = goalDAO.createGoal(goal);
                
                if (success) {
                    response.sendRedirect("goals.jsp?msg=created");
                } else {
                    response.sendRedirect("goals.jsp?msg=error");
                }
                
            } else if ("deactivate".equals(action)) {
                int goalId = Integer.parseInt(request.getParameter("goalId"));
                boolean success = goalDAO.deactivateGoal(goalId);
                
                if (success) {
                    response.sendRedirect("goals.jsp?msg=updated");
                } else {
                    response.sendRedirect("goals.jsp?msg=error");
                }
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("goals.jsp?msg=error");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("goals.jsp?msg=error");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }
}
