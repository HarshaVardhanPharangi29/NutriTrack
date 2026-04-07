<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.nutritrack.util.SecurityUtil" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriTrack | Smart Nutrition Tracking</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        /* Your existing styles here */
    </style>
</head>
<body>
    <!-- Your existing HTML content here -->
    
    <!-- Login Form with CSRF Token -->
    <form action="LoginServlet" method="post" class="auth-form">
        <input type="hidden" name="csrfToken" value="<%= SecurityUtil.escapeHtml((String)session.getAttribute("csrfToken")) %>">
        
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required 
                   pattern="^[a-zA-Z0-9_]{3,20}$" 
                   title="Username must be 3-20 characters, letters, numbers, and underscores only">
        </div>
        
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required 
                   minlength="8" 
                   title="Password must be at least 8 characters long">
        </div>
        
        <button type="submit" class="btn-primary">Login</button>
    </form>
    
    <!-- Error Messages with XSS Protection -->
    <% 
        String error = request.getParameter("error");
        String msg = request.getParameter("msg");
        if (error != null) {
            String errorMsg = "";
            switch(SecurityUtil.escapeHtml(error)) {
                case "invalid":
                    errorMsg = "Invalid username or password";
                    break;
                case "csrf":
                    errorMsg = "Security token expired. Please try again.";
                    break;
                case "server":
                    errorMsg = "Server error occurred. Please try again later.";
                    break;
                default:
                    errorMsg = "An error occurred. Please try again.";
            }
            out.println("<div class='error-message'> " + errorMsg + "</div>");
        }
        if (msg != null && msg.equals("success")) {
            out.println("<div class='success-message'> Registration successful! Please login.</div>");
        }
    %>
</body>
</html>
