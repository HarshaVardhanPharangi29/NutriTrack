package com.nutritrack.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.nutritrack.dao.LogDAO;
import com.nutritrack.model.User;

@WebServlet("/AddLogServlet")
public class AddLogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private LogDAO logDAO = new LogDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        if (user == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        int foodId = Integer.parseInt(request.getParameter("foodId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        try {
            if (logDAO.addLog(user.getId(), foodId, quantity)) {
                response.sendRedirect("dashboard.jsp?log=success");
            } else {
                response.sendRedirect("dashboard.jsp?log=failed");
            }
        } catch (Exception e) {
            e.printStackTrace(); // This will show the detailed error in console
            System.out.println("Error in AddLogServlet: " + e.getMessage());
            response.sendRedirect("dashboard.jsp?log=error");
        }
    }
}