<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.nutritrack.model.User" %>
<%@ page import="com.nutritrack.model.Goal" %>
<%@ page import="com.nutritrack.dao.GoalDAO" %>
<%@ page import="java.util.List" %>

<%
    // Security Check
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
    
    GoalDAO goalDAO = new GoalDAO();
    List<Goal> goals = null;
    Goal activeGoal = null;
    
    try {
        goals = goalDAO.getGoalsByUser(currentUser.getId());
        for (Goal goal : goals) {
            if (goal.isActive()) {
                activeGoal = goal;
                break;
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriTrack | Goals</title>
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

        .btn {
            padding: 15px 25px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-right: 10px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(39, 174, 96, 0.3);
        }

        .btn-success {
            background: #28a745;
            color: white;
        }

        .btn-success:hover {
            background: #218838;
        }

        .btn-warning {
            background: #ffc107;
            color: black;
        }

        .btn-warning:hover {
            background: #e0a800;
        }

        .btn-danger {
            background: #dc3545;
            color: white;
        }

        .btn-danger:hover {
            background: #c82333;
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

        .active-goal-card {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            position: relative;
            overflow: hidden;
        }

        .active-goal-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(45deg, rgba(255,255,255,0.1) 0%, transparent 100%);
        }

        .active-goal-title {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .goal-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }

        .goal-stat {
            background: rgba(255, 255, 255, 0.2);
            padding: 15px;
            border-radius: 10px;
            text-align: center;
        }

        .goal-stat-value {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .goal-stat-label {
            font-size: 12px;
            opacity: 0.9;
        }

        .goal-period {
            background: rgba(255, 255, 255, 0.2);
            padding: 12px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: inline-block;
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

        .status-badge {
            padding: 6px 12px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-active {
            background: #d4edda;
            color: #155724;
        }

        .status-completed {
            background: #f8f9fa;
            color: #6c757d;
        }

        .empty-state {
            text-align: center;
            padding: 40px;
            color: #666;
        }

        .empty-state-icon {
            font-size: 48px;
            margin-bottom: 15px;
            opacity: 0.5;
        }

        .goal-type-badge {
            padding: 4px 8px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            background: #e9ecef;
            color: #495057;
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
            
            .goal-stats {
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
        <a href="dashboard.jsp" class="nav-item">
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
        <a href="goals.jsp" class="nav-item active">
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
        <h1 class="header-title">My Goals 🎯</h1>
        <p class="header-subtitle">Set and track your nutrition and fitness goals</p>
    </div>
    
    <%
        String message = request.getParameter("msg");
        if (message != null) {
            if (message.equals("created")) {
                out.println("<div class='success-message'>✅ Goal created successfully!</div>");
            } else if (message.equals("updated")) {
                out.println("<div class='success-message'>✅ Goal updated successfully!</div>");
            } else if (message.equals("error")) {
                out.println("<div class='error-message'>❌ Error processing goal. Please try again.</div>");
            }
        }
    %>

    <% if (activeGoal != null) { %>
        <div class="active-goal-card">
            <div class="active-goal-title">
                🏆 Current Active Goal
            </div>
            
            <div class="goal-stats">
                <div class="goal-stat">
                    <div class="goal-stat-value"><%= activeGoal.getGoalType().replace("_", " ").toUpperCase() %></div>
                    <div class="goal-stat-label">Goal Type</div>
                </div>
                <div class="goal-stat">
                    <div class="goal-stat-value"><%= activeGoal.getTargetWeight() %> kg</div>
                    <div class="goal-stat-label">Target Weight</div>
                </div>
                <div class="goal-stat">
                    <div class="goal-stat-value"><%= activeGoal.getTargetCalories() %></div>
                    <div class="goal-stat-label">Daily Calories</div>
                </div>
            </div>
            
            <div style="margin-bottom: 20px;">
                <strong>Macros (P/C/F):</strong> <%= activeGoal.getTargetProtein() %>g / <%= activeGoal.getTargetCarbs() %>g / <%= activeGoal.getTargetFats() %>g
            </div>
            
            <div class="goal-period">
                📅 <%= activeGoal.getStartDate() %> to <%= activeGoal.getEndDate() %>
            </div>
            
            <form action="GoalServlet" method="POST" style="margin-top: 20px;">
                <input type="hidden" name="action" value="deactivate">
                <input type="hidden" name="goalId" value="<%= activeGoal.getId() %>">
                <button type="submit" class="btn btn-warning">Complete Goal</button>
            </form>
        </div>
    <% } %>
    
    <div class="card">
        <h2 class="card-title">📝 Create New Goal</h2>
        
        <form action="GoalServlet" method="POST">
            <input type="hidden" name="action" value="create">
            
            <div class="form-grid">
                <div class="form-group">
                    <label for="goalType">Goal Type *</label>
                    <select id="goalType" name="goalType" required>
                        <option value="">Select Goal Type</option>
                        <option value="weight_loss">Weight Loss</option>
                        <option value="weight_gain">Weight Gain</option>
                        <option value="muscle_gain">Muscle Gain</option>
                        <option value="maintenance">Maintenance</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="targetWeight">Target Weight (kg) *</label>
                    <input type="number" id="targetWeight" name="targetWeight" step="0.1" min="20" max="300" placeholder="70.5" required>
                </div>
                
                <div class="form-group">
                    <label for="targetCalories">Daily Calorie Target *</label>
                    <input type="number" id="targetCalories" name="targetCalories" min="500" max="5000" placeholder="2000" required>
                </div>
                
                <div class="form-group">
                    <label for="targetProtein">Daily Protein Target (g) *</label>
                    <input type="number" id="targetProtein" name="targetProtein" step="0.1" min="0" max="500" placeholder="150.0" required>
                </div>
                
                <div class="form-group">
                    <label for="targetCarbs">Daily Carbs Target (g) *</label>
                    <input type="number" id="targetCarbs" name="targetCarbs" step="0.1" min="0" max="500" placeholder="250.0" required>
                </div>
                
                <div class="form-group">
                    <label for="targetFats">Daily Fats Target (g) *</label>
                    <input type="number" id="targetFats" name="targetFats" step="0.1" min="0" max="200" placeholder="65.0" required>
                </div>
                
                <div class="form-group">
                    <label for="startDate">Start Date *</label>
                    <input type="date" id="startDate" name="startDate" required>
                </div>
                
                <div class="form-group">
                    <label for="endDate">End Date *</label>
                    <input type="date" id="endDate" name="endDate" required>
                </div>
            </div>
            
            <button type="submit" class="btn btn-success">Create Goal</button>
        </form>
    </div>
    
    <div class="card">
        <h2 class="card-title">📚 Goal History</h2>
        <% if (goals != null && !goals.isEmpty()) { %>
            <table class="table">
                <thead>
                    <tr>
                        <th>Type</th>
                        <th>Target Weight</th>
                        <th>Daily Calories</th>
                        <th>Period</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Goal goal : goals) { %>
                    <tr>
                        <td><span class="goal-type-badge"><%= goal.getGoalType().replace("_", " ").toUpperCase() %></span></td>
                        <td><%= goal.getTargetWeight() %> kg</td>
                        <td><%= goal.getTargetCalories() %> kcal</td>
                        <td><%= goal.getStartDate() %> - <%= goal.getEndDate() %></td>
                        <td>
                            <%= goal.isActive() ? 
                                "<span class='status-badge status-active'>Active</span>" : 
                                "<span class='status-badge status-completed'>Completed</span>" %>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div class="empty-state">
                <div class="empty-state-icon">🎯</div>
                <h3>No goals yet</h3>
                <p>Create your first goal above to start tracking your progress!</p>
            </div>
        <% } %>
    </div>
</div>

</body>
</html>
