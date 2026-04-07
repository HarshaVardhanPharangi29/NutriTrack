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
import com.nutritrack.util.SecurityUtil;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // CSRF validation
        HttpSession session = request.getSession();
        String sessionToken = (String) session.getAttribute("csrfToken");
        String requestToken = request.getParameter("csrfToken");

        if (sessionToken == null || !SecurityUtil.isValidCSRFToken(sessionToken, requestToken)) {
            response.sendRedirect("register.jsp?msg=csrf");
            return;
        }

        try {
            // Get and validate parameters
            String username = SecurityUtil.escapeHtml(request.getParameter("username"));
            String email = SecurityUtil.escapeHtml(request.getParameter("email"));
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            int age = Integer.parseInt(request.getParameter("age"));
            String gender = SecurityUtil.escapeHtml(request.getParameter("gender"));
            double weight = Double.parseDouble(request.getParameter("weight"));
            int height = Integer.parseInt(request.getParameter("height"));
            int dailycaloriegoal = Integer.parseInt(request.getParameter("goal"));

            // Additional validation
            if (!password.equals(confirmPassword)) {
                response.sendRedirect("register.jsp?msg=password_mismatch");
                return;
            }

            // Create user object
            User newUser = new User();
            newUser.setUsername(username);
            newUser.setEmail(email);
            newUser.setPassword(password);
            newUser.setAge(age);
            newUser.setGender(gender);
            newUser.setWeight(weight);
            newUser.setHeight(height);
            newUser.setDailycaloriegoal(dailycaloriegoal);

            // Register user
            if (userDAO.registerUser(newUser)) {
                response.sendRedirect("index.jsp?msg=success");
            } else {
                response.sendRedirect("register.jsp?msg=failed");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("register.jsp?msg=invalid_format");
        } catch (IllegalArgumentException e) {
            response.sendRedirect("register.jsp?msg=invalid_input");
        } catch (Exception e) {
            // Log error but don't expose details to user
            e.printStackTrace();
            response.sendRedirect("register.jsp?msg=error");
        }
    }
}