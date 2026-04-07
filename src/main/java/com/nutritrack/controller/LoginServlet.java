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

// This annotation links your <form action="LoginServlet"> to this class
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // CSRF validation
        HttpSession session = request.getSession();
        String sessionToken = (String) session.getAttribute("csrfToken");
        String requestToken = request.getParameter("csrfToken");

        if (sessionToken == null || !SecurityUtil.isValidCSRFToken(sessionToken, requestToken)) {
            response.sendRedirect("index.jsp?error=csrf");
            return;
        }

        try {
            // Get and sanitize input
            String username = SecurityUtil.escapeHtml(request.getParameter("username"));
            String password = request.getParameter("password");

            // Validate input
            if (!SecurityUtil.isValidUsername(username) || password == null) {
                response.sendRedirect("index.jsp?error=invalid");
                return;
            }

            // Authenticate user
            User user = userDAO.loginUser(username, password);

            if (user != null) {
                // SUCCESS: Start a Session
                session = request.getSession();
                session.setAttribute("currentUser", user);

                // Regenerate session ID to prevent session fixation
                session.invalidate();
                session = request.getSession(true);
                session.setAttribute("currentUser", user);

                // Go to the dashboard
                response.sendRedirect("dashboard.jsp");
            } else {
                // FAILURE: Send them back to login with an error
                response.sendRedirect("index.jsp?error=invalid");
            }
        } catch (Exception e) {
            // Log error but don't expose details to user
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=server");
        }
    }
}