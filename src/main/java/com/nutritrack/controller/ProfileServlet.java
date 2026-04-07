package com.nutritrack.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.nutritrack.dao.UserDAO;
import com.nutritrack.model.User;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser == null) {
            response.sendRedirect("index.jsp?msg=Please login first");
            return;
        }
        
        try {
            // Get form parameters
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            int age = Integer.parseInt(request.getParameter("age"));
            String gender = request.getParameter("gender");
            double weight = Double.parseDouble(request.getParameter("weight"));
            int height = Integer.parseInt(request.getParameter("height"));
            int dailycaloriegoal = Integer.parseInt(request.getParameter("dailycaloriegoal"));
            
            // Update user object
            currentUser.setUsername(username);
            currentUser.setEmail(email);
            currentUser.setAge(age);
            currentUser.setGender(gender);
            currentUser.setWeight(weight);
            currentUser.setHeight(height);
            currentUser.setDailycaloriegoal(dailycaloriegoal);
            
            // Update in database
            boolean success = userDAO.updateUser(currentUser);
            
            if (success) {
                // Update session
                session.setAttribute("currentUser", currentUser);
                response.sendRedirect("profile.jsp?msg=updated");
            } else {
                response.sendRedirect("profile.jsp?msg=error");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("profile.jsp?msg=error");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("profile.jsp?msg=error");
        }
    }
}
