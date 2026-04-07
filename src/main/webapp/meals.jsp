<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.nutritrack.model.User" %>
<%@ page import="com.nutritrack.model.Recipe" %>
<%@ page import="com.nutritrack.dao.RecipeDAO" %>
<%@ page import="java.util.List" %>

<%
    // Security Check
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
    
    RecipeDAO recipeDAO = new RecipeDAO();
    List<Recipe> recipes = null;
    
    try {
        recipes = recipeDAO.getRecipesByUser(currentUser.getId());
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriTrack | Recipes</title>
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

        .btn-danger {
            background: #dc3545;
            color: white;
        }

        .btn-danger:hover {
            background: #c82333;
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #545b62;
        }

        .btn-sm {
            padding: 8px 15px;
            font-size: 14px;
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
        .form-group textarea {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e5e9;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .form-group textarea {
            min-height: 120px;
            resize: vertical;
        }

        .recipe-form {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 25px;
            margin-top: 20px;
        }

        .recipe-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .recipe-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease;
        }

        .recipe-card:hover {
            transform: translateY(-5px);
        }

        .recipe-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .recipe-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        .recipe-instructions {
            color: #666;
            margin-bottom: 15px;
            line-height: 1.5;
        }

        .macro-badges {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .macro-badge {
            padding: 6px 12px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
        }

        .macro-calories { background: #e9ecef; color: #495057; }
        .macro-protein { background: #e3f2fd; color: #1976d2; }
        .macro-carbs { background: #e8f5e8; color: #388e3c; }
        .macro-fats { background: #fff3e0; color: #f57c00; }

        .recipe-meta {
            color: #999;
            font-size: 12px;
            margin-top: 10px;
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

        .tips-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .tip-card {
            padding: 20px;
            border-radius: 12px;
            color: white;
        }

        .tip-card h4 {
            margin-bottom: 10px;
            font-size: 16px;
        }

        .tip-card p {
            margin: 0;
            font-size: 14px;
            line-height: 1.4;
        }

        .tip-protein { background: linear-gradient(135deg, #1976d2, #1565c0); }
        .tip-timing { background: linear-gradient(135deg, #388e3c, #2e7d32); }
        .tip-hydration { background: linear-gradient(135deg, #f57c00, #ef6c00); }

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
            
            .recipe-grid {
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
        <a href="meals.jsp" class="nav-item active">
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
    
    <button class="logout-btn" onclick="window.location.href='LogoutServlet'">
        🚪 Logout
    </button>
</div>

<div class="main-content">
    <div class="header">
        <h1 class="header-title">My Recipes 🍽️</h1>
        <p class="header-subtitle">Create and manage your personal recipe collection</p>
    </div>
    
    <%
        String message = request.getParameter("msg");
        if (message != null) {
            if (message.equals("created")) {
                out.println("<div class='success-message'>✅ Recipe created successfully!</div>");
            } else if (message.equals("updated")) {
                out.println("<div class='success-message'>✅ Recipe updated successfully!</div>");
            } else if (message.equals("deleted")) {
                out.println("<div class='success-message'>✅ Recipe deleted successfully!</div>");
            } else if (message.equals("error")) {
                out.println("<div class='error-message'>❌ Error processing recipe. Please try again.</div>");
            }
        }
    %>

    <div class="card">
        <h2 class="card-title">📝 Create New Recipe</h2>
        
        <button class="btn btn-primary" onclick="document.getElementById('createRecipeForm').style.display='block'">
            + Create New Recipe
        </button>
        
        <div id="createRecipeForm" class="recipe-form" style="display: none;">
            <h3 style="margin-bottom: 20px; color: #333;">Recipe Details</h3>
            <form action="RecipeServlet" method="POST">
                <input type="hidden" name="action" value="create">
                
                <div class="form-group">
                    <label for="recipeName">Recipe Name *</label>
                    <input type="text" id="recipeName" name="recipeName" placeholder="Enter recipe name" required>
                </div>
                
                <div class="form-group">
                    <label for="instructions">Instructions *</label>
                    <textarea id="instructions" name="instructions" placeholder="Step-by-step cooking instructions..." required></textarea>
                </div>
                
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                    <div class="form-group">
                        <label for="totalCalories">Total Calories *</label>
                        <input type="number" id="totalCalories" name="totalCalories" min="0" placeholder="0" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="totalProtein">Protein (g) *</label>
                        <input type="number" id="totalProtein" name="totalProtein" step="0.1" min="0" placeholder="0.0" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="totalCarbs">Carbs (g) *</label>
                        <input type="number" id="totalCarbs" name="totalCarbs" step="0.1" min="0" placeholder="0.0" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="totalFats">Fats (g) *</label>
                        <input type="number" id="totalFats" name="totalFats" step="0.1" min="0" placeholder="0.0" required>
                    </div>
                </div>
                
                <button type="submit" class="btn btn-success">Create Recipe</button>
                <button type="button" class="btn btn-secondary" onclick="document.getElementById('createRecipeForm').style.display='none'">Cancel</button>
            </form>
        </div>
    </div>
    
    <div class="card">
        <h2 class="card-title">📚 My Recipe Collection</h2>
        <% if (recipes != null && !recipes.isEmpty()) { %>
            <div class="recipe-grid">
                <% for (Recipe recipe : recipes) { %>
                    <div class="recipe-card">
                        <div class="recipe-header">
                            <h3 class="recipe-title"><%= recipe.getRecipeName() %></h3>
                            <form action="RecipeServlet" method="POST" style="margin:0;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="recipeId" value="<%= recipe.getId() %>">
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this recipe?')">Delete</button>
                            </form>
                        </div>
                        
                        <div class="recipe-instructions">
                            <%= recipe.getInstructions() %>
                        </div>
                        
                        <div class="macro-badges">
                            <span class="macro-badge macro-calories"><%= recipe.getTotalCalories() %> kcal</span>
                            <span class="macro-badge macro-protein">P: <%= recipe.getTotalProtein() %>g</span>
                            <span class="macro-badge macro-carbs">C: <%= recipe.getTotalCarbs() %>g</span>
                            <span class="macro-badge macro-fats">F: <%= recipe.getTotalFats() %>g</span>
                        </div>
                        
                        <div class="recipe-meta">
                            Created: <%= recipe.getCreatedAt() != null ? recipe.getCreatedAt() : "Recently" %>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <div class="empty-state">
                <div class="empty-state-icon">🍽️</div>
                <h3>No recipes yet</h3>
                <p>Start by creating your first recipe above!</p>
            </div>
        <% } %>
    </div>
    
    <div class="card">
        <h2 class="card-title">💡 Meal Planning Tips</h2>
        <div class="tips-grid">
            <div class="tip-card tip-protein">
                <h4>🥗 Balanced Meals</h4>
                <p>Include protein, complex carbs, and healthy fats in every meal for sustained energy.</p>
            </div>
            <div class="tip-card tip-timing">
                <h4>⏰ Regular Timing</h4>
                <p>Eat 3 main meals and 2-3 small snacks to maintain metabolism.</p>
            </div>
            <div class="tip-card tip-hydration">
                <h4>💧 Stay Hydrated</h4>
                <p>Drink 8-10 glasses of water daily for optimal digestion and metabolism.</p>
            </div>
        </div>
    </div>
</div>

</body>
</html>
