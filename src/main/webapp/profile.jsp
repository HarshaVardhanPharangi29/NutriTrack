<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.nutritrack.model.User" %>

<%
    // Security Check
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriTrack | Profile</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 50%, #16a085 100%);
            min-height: 100vh;
            display: flex;
        }

        .sidebar {
            width: 280px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 30px 20px;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
        }

        .logo {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            border-radius: 50%;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
            font-weight: bold;
        }

        .user-info {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e1e5e9;
        }

        .user-name {
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .user-email {
            font-size: 12px;
            color: #666;
        }

        .nav-menu {
            flex: 1;
        }

        .nav-item {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            margin-bottom: 5px;
            border-radius: 10px;
            color: #666;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .nav-item:hover {
            background: #f8f9fa;
            color: #27ae60;
        }

        .nav-item.active {
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            color: white;
        }

        .nav-icon {
            margin-right: 12px;
            font-size: 18px;
        }

        .logout-btn {
            padding: 12px 15px;
            background: #fee;
            color: #c33;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 500;
            text-align: center;
            transition: all 0.3s ease;
            margin-top: 20px;
        }

        .logout-btn:hover {
            background: #fcc;
        }

        .main-content {
            flex: 1;
            padding: 30px;
            overflow-y: auto;
        }

        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .header-title {
            font-size: 32px;
            font-weight: 700;
            color: #333;
            margin-bottom: 10px;
        }

        .header-subtitle {
            color: #666;
            font-size: 16px;
        }

        .card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }

        .card-title {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 500;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e5e9;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #27ae60;
            box-shadow: 0 0 0 4px rgba(39, 174, 96, 0.1);
        }

        .btn {
            padding: 15px 25px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }

        .btn-success {
            background: #28a745;
            color: white;
        }

        .btn-success:hover {
            background: #218838;
        }

        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            border: 1px solid #c3e6cb;
        }

        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            border: 1px solid #f5c6cb;
        }

        .bmi-display {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 12px;
            margin-bottom: 20px;
        }

        .bmi-value {
            font-size: 24px;
            font-weight: 700;
            color: #333;
        }

        .bmi-category {
            padding: 8px 16px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 14px;
        }

        .bmi-underweight { background: #e3f2fd; color: #1976d2; }
        .bmi-normal { background: #e8f5e8; color: #388e3c; }
        .bmi-overweight { background: #fff3e0; color: #f57c00; }
        .bmi-obese { background: #ffebee; color: #c62828; }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .stat-item {
            text-align: center;
            padding: 20px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }

        .stat-value {
            font-size: 24px;
            font-weight: 700;
            color: #667eea;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #666;
            font-size: 14px;
        }

        .warning-message {
            background: #fff3cd;
            color: #856404;
            padding: 15px;
            border-radius: 10px;
            border: 1px solid #ffeaa7;
        }

        @media (max-width: 768px) {
            body {
                flex-direction: column;
            }
            
            .sidebar {
                width: 100%;
                padding: 20px;
            }
            
            .main-content {
                padding: 20px;
            }
            
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .bmi-display {
                flex-direction: column;
                text-align: center;
                gap: 15px;
            }
        }
    </style>
</head>
<body>

<div class="sidebar">
    <div class="logo">🥗</div>
    
    <div class="user-info">
        <div class="user-name"><%= currentUser.getUsername() %></div>
        <div class="user-email"><%= currentUser.getEmail() != null ? currentUser.getEmail() : "No email" %></div>
    </div>
    
    <nav class="nav-menu">
        <a href="dashboard.jsp" class="nav-item">
            <span class="nav-icon">📊</span>
            Dashboard
        </a>
        <a href="meals.jsp" class="nav-item">
            <span class="nav-icon">🍽️</span>
            Recipes
        </a>
        <a href="profile.jsp" class="nav-item active">
            <span class="nav-icon">👤</span>
            Profile
        </a>
        <a href="goals.jsp" class="nav-item">
            <span class="nav-icon">🎯</span>
            Goals
        </a>
    </nav>
    
    <button class="logout-btn" onclick="window.location.href='LogoutServlet'">
        🚪 Logout
    </button>
</div>

<div class="main-content">
    <div class="header">
        <h1 class="header-title">My Profile 👤</h1>
        <p class="header-subtitle">Manage your personal information and health metrics</p>
    </div>
    
    <%
        String message = request.getParameter("msg");
        if (message != null) {
            if (message.equals("updated")) {
                out.println("<div class='success-message'>✅ Profile updated successfully!</div>");
            } else if (message.equals("error")) {
                out.println("<div class='error-message'>❌ Error updating profile. Please try again.</div>");
            }
        }
    %>

    <div class="card">
        <h2 class="card-title">📝 Personal Information</h2>
        
        <form action="ProfileServlet" method="POST">
            <div class="form-grid">
                <div class="form-group">
                    <label for="username">Username *</label>
                    <input type="text" id="username" name="username" value="<%= currentUser.getUsername() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email *</label>
                    <input type="email" id="email" name="email" value="<%= currentUser.getEmail() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="age">Age *</label>
                    <input type="number" id="age" name="age" value="<%= currentUser.getAge() %>" min="1" max="120" required>
                </div>
                
                <div class="form-group">
                    <label for="gender">Gender *</label>
                    <select id="gender" name="gender" required>
                        <option value="">Select Gender</option>
                        <option value="male" <%= currentUser.getGender() != null && currentUser.getGender().equals("male") ? "selected" : "" %>>Male</option>
                        <option value="female" <%= currentUser.getGender() != null && currentUser.getGender().equals("female") ? "selected" : "" %>>Female</option>
                        <option value="other" <%= currentUser.getGender() != null && currentUser.getGender().equals("other") ? "selected" : "" %>>Other</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="weight">Weight (kg) *</label>
                    <input type="number" id="weight" name="weight" value="<%= currentUser.getWeight() %>" step="0.1" min="1" required>
                </div>
                
                <div class="form-group">
                    <label for="height">Height (cm) *</label>
                    <input type="number" id="height" name="height" value="<%= currentUser.getHeight() %>" min="1" required>
                </div>
                
                <div class="form-group">
                    <label for="dailycaloriegoal">Daily Calorie Goal *</label>
                    <input type="number" id="dailycaloriegoal" name="dailycaloriegoal" value="<%= currentUser.getDailycaloriegoal() %>" min="500" max="5000" required>
                </div>
            </div>
            
            <button type="submit" class="btn btn-success">Update Profile</button>
        </form>
    </div>
    
    <div class="card">
        <h2 class="card-title">📊 Health Metrics</h2>
        
        <%
            double heightInMeters = currentUser.getHeight() / 100.0;
            double bmi = currentUser.getWeight() / (heightInMeters * heightInMeters);
            String bmiCategory = "";
            String bmiClass = "";
            if (bmi < 18.5) {
                bmiCategory = "Underweight";
                bmiClass = "bmi-underweight";
            } else if (bmi < 25) {
                bmiCategory = "Normal weight";
                bmiClass = "bmi-normal";
            } else if (bmi < 30) {
                bmiCategory = "Overweight";
                bmiClass = "bmi-overweight";
            } else {
                bmiCategory = "Obese";
                bmiClass = "bmi-obese";
            }
        %>
        
        <div class="bmi-display">
            <div>
                <div class="bmi-value"><%= String.format("%.1f", bmi) %></div>
                <div style="color: #666;">Your BMI</div>
            </div>
            <div class="bmi-category <%= bmiClass %>"><%= bmiCategory %></div>
        </div>
        
        <div class="stats-grid">
            <div class="stat-item">
                <div class="stat-value"><%= currentUser.getHeight() %> cm</div>
                <div class="stat-label">Height</div>
            </div>
            <div class="stat-item">
                <div class="stat-value"><%= currentUser.getWeight() %> kg</div>
                <div class="stat-label">Weight</div>
            </div>
            <div class="stat-item">
                <div class="stat-value"><%= currentUser.getAge() %> years</div>
                <div class="stat-label">Age</div>
            </div>
            <div class="stat-item">
                <div class="stat-value"><%= currentUser.getDailycaloriegoal() %></div>
                <div class="stat-label">Daily Calories</div>
            </div>
        </div>
        
        <% if (currentUser.getGender() == null || currentUser.getEmail() == null) { %>
            <div class="warning-message" style="margin-top: 20px;">
                <strong>⚠️ Profile Incomplete:</strong> Please update your profile information above for complete health tracking.
            </div>
        <% } %>
    </div>
</div>

</body>
</html>
