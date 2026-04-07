<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.nutritrack.model.User" %>
<%@ page import="com.nutritrack.model.Food" %>
<%@ page import="com.nutritrack.dao.FoodDAO" %>
<%@ page import="com.nutritrack.dao.LogDAO" %>
<%@ page import="com.nutritrack.dao.LogEntry" %>
<%@ page import="java.util.List" %>
<%
    // 1. Security Check
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }

    // 2. Fetch Daily Logs and Calculate Totals
    LogDAO logDAO = new LogDAO();
    List<LogEntry> dailyLogs = null;
    int totalConsumed = 0;
    double totalP = 0, totalC = 0, totalF = 0;

    try {
        dailyLogs = logDAO.getLogsForUser(currentUser.getId());
        for(LogEntry entry : dailyLogs) {
            double factor = entry.getQuantity() / 100.0;
            totalConsumed += (entry.getCalories() * factor);
            totalP += (entry.getProtein() * factor);
            totalC += (entry.getCarbs() * factor);
            totalF += (entry.getFats() * factor);
        }
    } catch(Exception e) {
        e.printStackTrace();
    }
    
    int remaining = currentUser.getDailycaloriegoal() - totalConsumed;
    double progressPercent = (double) totalConsumed / currentUser.getDailycaloriegoal() * 100;
    String consumedWidth = String.valueOf(Math.min(progressPercent, 100)) + "%";
    String remainingWidth = String.valueOf(Math.max(0, 100 - progressPercent)) + "%";
    
    // Calculate macro percentages
    double totalMacros = totalP + totalC + totalF;
    double proteinPercent = totalMacros > 0 ? (totalP / totalMacros) * 100 : 0;
    double carbsPercent = totalMacros > 0 ? (totalC / totalMacros) * 100 : 0;
    double fatsPercent = totalMacros > 0 ? (totalF / totalMacros) * 100 : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriTrack | DashBoard</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            margin: 0;
            padding: 0;
        }

        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .sidebar {
            width: 280px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 30px 20px;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            position: relative;
            z-index: 100;
            border-right: 1px solid rgba(255, 255, 255, 0.2);
        }

        .logo {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            border-radius: 50%;
            margin: 0 auto 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: white;
            font-weight: bold;
            position: relative;
            animation: pulse 2s infinite;
            box-shadow: 0 10px 25px rgba(39, 174, 96, 0.3);
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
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
            padding: 14px 18px;
            margin-bottom: 8px;
            border-radius: 12px;
            color: #64748b;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 500;
            position: relative;
            overflow: hidden;
        }

        .nav-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.1), transparent);
            transition: left 0.5s ease;
        }

        .nav-item:hover::before {
            left: 100%;
        }

        .nav-item:hover {
            color: #27ae60;
            transform: translateX(5px);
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
            padding: 14px 18px;
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            color: #dc2626;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 600;
            text-align: center;
            transition: all 0.3s ease;
            margin-top: 24px;
            position: relative;
            overflow: hidden;
        }

        .logout-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(220, 38, 38, 0.1), transparent);
            transition: left 0.5s ease;
        }

        .logout-btn:hover::before {
            left: 100%;
        }

        .logout-btn:hover {
            background: linear-gradient(135deg, #fecaca, #fee2e2);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(220, 38, 38, 0.2);
        }

        .main-content {
            flex: 1;
            padding: 30px;
            overflow-y: auto;
            position: relative;
            z-index: 100;
        }

        .header {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 36px;
            margin-bottom: 32px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
            animation: slideDown 0.8s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header-title {
            font-size: 48px;
            font-weight: 800;
            margin-bottom: 12px;
            background: linear-gradient(135deg, #ff6b6b, #feca57, #48dbfb, #ff9ff3);
            background-size: 300% 300%;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            animation: gradientText 4s ease infinite;
            text-shadow: 0 0 30px rgba(255, 107, 107, 0.3);
        }

        @keyframes gradientText {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .header-subtitle {
            color: #64748b;
            font-size: 18px;
            font-weight: 400;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 28px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
            animation: fadeInUp 0.8s ease-out;
        }

        .stat-card:nth-child(1) { animation-delay: 0.1s; }
        .stat-card:nth-child(2) { animation-delay: 0.2s; }
        .stat-card:nth-child(3) { animation-delay: 0.3s; }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #667eea, #764ba2);
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }

        .stat-card:hover::before {
            transform: scaleX(1);
        }

        .stat-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .stat-title {
            font-size: 14px;
            color: #666;
            font-weight: 500;
        }

        .stat-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: #333;
            margin-bottom: 10px;
        }

        .stat-progress {
            height: 10px;
            background: #e5e7eb;
            border-radius: 8px;
            overflow: hidden;
            position: relative;
        }

        .stat-progress-bar {
            height: 100%;
            border-radius: 8px;
            transition: width 1s ease-out;
            position: relative;
            overflow: hidden;
        }

        .stat-progress-bar::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            bottom: 0;
            right: 0;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
            animation: shimmer 2s infinite;
        }

        @keyframes shimmer {
            0% { transform: translateX(-100%); }
            100% { transform: translateX(100%); }
        }

        .progress-goal { background: #27ae60; }
        .progress-consumed { background: #2ecc71; }
        .progress-remaining { background: #16a085; }

        .card {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 32px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            margin-bottom: 32px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
            animation: fadeInUp 0.8s ease-out;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #667eea, #764ba2);
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }

        .card:hover::before {
            transform: scaleX(1);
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

        .search-box {
            display: flex;
            gap: 15px;
            margin-bottom: 25px;
        }

        .search-input {
            flex: 1;
            padding: 16px 20px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f9fafb;
            font-weight: 500;
        }

        .search-input:focus {
            outline: none;
            border-color: #27ae60;
            background: white;
            box-shadow: 0 0 0 4px rgba(39, 174, 96, 0.1);
        }

        .btn {
            padding: 16px 28px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s ease;
        }

        .btn:hover::before {
            left: 100%;
        }

        .btn-primary {
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(39, 174, 96, 0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
        }

        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(16, 185, 129, 0.4);
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .table th,
        .table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e1e5e9;
        }

        .table th {
            background: #f8f9fa;
            color: #666;
            font-weight: 600;
            font-size: 14px;
        }

        .table tr:hover {
            background: #f8f9fa;
        }

        .macro-badges {
            display: flex;
            gap: 8px;
        }

        .macro-badge {
            padding: 4px 8px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
        }

        .macro-protein { background: #e3f2fd; color: #1976d2; }
        .macro-carbs { background: #e8f5e8; color: #388e3c; }
        .macro-fats { background: #fff3e0; color: #f57c00; }

        .quantity-input {
            width: 80px;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 6px;
            text-align: center;
        }

        .success-message {
            background: linear-gradient(135deg, #dcfce7, #bbf7d0);
            color: #16a34a;
            padding: 18px;
            border-radius: 12px;
            margin-bottom: 24px;
            border: 1px solid #86efac;
            font-size: 15px;
            font-weight: 600;
            animation: slideDown 0.5s ease-out;
        }

        .error-message {
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            color: #dc2626;
            padding: 18px;
            border-radius: 12px;
            margin-bottom: 24px;
            border: 1px solid #fca5a5;
            font-size: 15px;
            font-weight: 600;
            animation: shake 0.5s ease-in-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        .empty-state {
            text-align: center;
            padding: 48px;
            color: #64748b;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .empty-state-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.6;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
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
            
            .stats-grid {
                grid-template-columns: 1fr;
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
        <a href="dashboard.jsp" class="nav-item active">
            <span class="nav-icon">📊</span>
            Dashboard
        </a>
        <a href="meals.jsp" class="nav-item">
            <span class="nav-icon">🍽️</span>
            Recipes
        </a>
        <a href="profile.jsp" class="nav-item">
            <span class="nav-icon">👤</span>
            Profile
        </a>
        <a href="goals.jsp" class="nav-item">
            <span class="nav-icon">🎯</span>
            Goals
        </a>
    </nav>
    
    <button class="logout-btn" onclick="logout()">
        🚪 Logout
    </button>
</div>

<div class="main-content">
    <div class="header">
        <h1 class="header-title">Welcome to NutriTrack <%= currentUser.getUsername() %>! 👋</h1>
        <p class="header-subtitle">Track your daily nutrition and stay healthy</p>
    </div>
    
    <%
        String logMessage = request.getParameter("log");
        if (logMessage != null) {
            if (logMessage.equals("success")) {
                out.println("<div class='success-message'>✅ Food added successfully!</div>");
            } else if (logMessage.equals("failed")) {
                out.println("<div class='error-message'>❌ Failed to add food. Please try again.</div>");
            } else if (logMessage.equals("error")) {
                out.println("<div class='error-message'>⚠️ Error adding food. Please check the logs.</div>");
            }
        }
    %>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-header">
                <div class="stat-title">Daily Goal</div>
                <div class="stat-icon" style="background: #27ae60; color: white;">🎯</div>
            </div>
            <div class="stat-value"><%= currentUser.getDailycaloriegoal() %> kcal</div>
            <div class="stat-progress">
                <div class="stat-progress-bar progress-goal" style="width: 100%"></div>
            </div>
        </div>
        
        <div class="stat-card">
            <div class="stat-header">
                <div class="stat-title">Consumed</div>
                <div class="stat-icon" style="background: #2ecc71; color: white;">🍽️</div>
            </div>
            <div class="stat-value"><%= totalConsumed %> kcal</div>
            <div class="stat-progress">
                <div class="stat-progress-bar progress-consumed" style="width: <%= consumedWidth %>;"></div>
            </div>
        </div>
        
        <div class="stat-card">
            <div class="stat-header">
                <div class="stat-title">Remaining</div>
                <div class="stat-icon" style="background: #16a085; color: white;">📈</div>
            </div>
            <div class="stat-value<%= (remaining < 0 ? " over-limit" : "") %>"><%= Math.abs(remaining) %> kcal</div>
            <div class="stat-progress">
                <div class="stat-progress-bar progress-remaining" style="width: <%= remainingWidth %>;"></div>
            </div>
        </div>
    </div>

    <div class="card">
        <h2 class="card-title">📊 Nutrient Breakdown</h2>
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-title">Protein</div>
                    <div class="stat-icon" style="background: #d4edda; color: #155724;">🥩</div>
                </div>
                <div class="stat-value"><%= String.format("%.1f", totalP) %>g</div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-title">Carbs</div>
                    <div class="stat-icon" style="background: #e8f5e8; color: #388e3c;">🌾</div>
                </div>
                <div class="stat-value"><%= String.format("%.1f", totalC) %>g</div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-title">Fats</div>
                    <div class="stat-icon" style="background: #fff3cd; color: #856404;">🥑</div>
                </div>
                <div class="stat-value"><%= String.format("%.1f", totalF) %>g</div>
            </div>
        </div>
    </div>

    <div class="card">
        <h2 class="card-title">🔍 Find Food to Add</h2>
        <form action="dashboard.jsp" method="GET" class="search-box" onsubmit="return validateSearch()">
            <input type="text" name="searchQuery" class="search-input" id="searchInput" placeholder="Search for foods (e.g., chicken, rice, apple...)" required>
            <button type="submit" class="btn btn-primary">Search</button>
        </form>

        <%
            String query = request.getParameter("searchQuery");
            if(query != null && !query.trim().isEmpty()) {
                FoodDAO foodDAO = new FoodDAO();
                try {
                    List<Food> results = foodDAO.searchFood(query);
                    if(results.isEmpty()) {
                        out.println("<div class='empty-state'>");
                        out.println("<div class='empty-state-icon'>🔍</div>");
                        out.println("<p>No foods found matching '" + query + "'</p>");
                        out.println("<p>Try searching for: chicken, rice, apple, banana, etc.</p>");
                        out.println("</div>");
                    } else {
        %>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Food Name</th>
                                <th>Category</th>
                                <th>Calories (100g)</th>
                                <th>Macros</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(Food f : results) { %>
                            <tr>
                                <td><strong><%= f.getFoodName() %></strong></td>
                                <td><span class="macro-badge" style="background: #f0f0f0; color: #666;"><%= f.getCategory() %></span></td>
                                <td><%= f.getCalories() %> kcal</td>
                                <td>
                                    <div class="macro-badges">
                                        <span class="macro-badge macro-protein">P: <%= f.getProtein() %>g</span>
                                        <span class="macro-badge macro-carbs">C: <%= f.getCarbs() %>g</span>
                                        <span class="macro-badge macro-fats">F: <%= f.getFats() %>g</span>
                                    </div>
                                </td>
                                <td>
                                    <form action="AddLogServlet" method="POST" style="margin:0; display: flex; gap: 8px; align-items: center;">
                                        <input type="hidden" name="foodId" value="<%= f.getId() %>">
                                        <input type="number" name="quantity" value="100" min="10" max="1000" step="10" 
                                               class="quantity-input" title="Quantity in grams">
                                        <button type="submit" class="btn btn-success">Add</button>
                                    </form>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
        <%
                    }
                } catch(Exception e) {
                    out.println("<div class='error-message'>Error: " + e.getMessage() + "</div>");
                }
            }
        %>
    </div>

    <div class="card">
        <h2 class="card-title">🍽️ Today's Meals</h2>
        <% if(dailyLogs == null || dailyLogs.isEmpty()) { %>
            <div class="empty-state">
                <div class="empty-state-icon">🍽️</div>
                <p>No meals logged today</p>
                <p>Start by searching and adding foods above!</p>
            </div>
        <% } else { %>
            <table class="table">
                <thead>
                    <tr>
                        <th>Food</th>
                        <th>Quantity</th>
                        <th>Calories</th>
                        <th>Macros (P/C/F)</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(LogEntry entry : dailyLogs) { 
                        double factor = entry.getQuantity() / 100.0;
                    %>
                    <tr>
                        <td><strong><%= entry.getFoodName() %></strong></td>
                        <td><%= entry.getQuantity() %>g</td>
                        <td><%= (int)(entry.getCalories() * factor) %> kcal</td>
                        <td>
                            <div class="macro-badges">
                                <span class="macro-badge macro-protein"><%= String.format("%.1f", entry.getProtein()*factor) %>g</span>
                                <span class="macro-badge macro-carbs"><%= String.format("%.1f", entry.getCarbs()*factor) %>g</span>
                                <span class="macro-badge macro-fats"><%= String.format("%.1f", entry.getFats()*factor) %>g</span>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        <% } %>
    </div>
</div>

<script>
function validateSearch() {
    const searchInput = document.getElementById('searchInput');
    if (searchInput.value.trim().length < 2) {
        alert('Please enter at least 2 characters to search');
        return false;
    }
    return true;
}

function logout() {
    if (confirm('Are you sure you want to logout?')) {
        window.location.href = 'LogoutServlet';
    }
}

// Add some debugging
document.addEventListener('DOMContentLoaded', function() {
    console.log('Dashboard loaded successfully');
    
    // Check if there are any URL parameters for debugging
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('searchQuery')) {
        console.log('Search query detected:', urlParams.get('searchQuery'));
    }
    if (urlParams.get('log')) {
        console.log('Log parameter detected:', urlParams.get('log'));
    }
});
</script>

</body>
</html>
