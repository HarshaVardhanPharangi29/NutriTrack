# NutriTrack - Smart Nutrition Tracking Application 🥗

A comprehensive web-based nutrition tracking application built with Java JSP/Servlet, MySQL, and modern UI design. Track your daily calories, macros, set goals, and manage your nutrition journey with style!

## ✨ Latest Features & Updates

### 🎨 **Modern UI/UX Design (2024 Update)**
- **🌿 Fresh Nutrition Theme**: Beautiful green gradient backgrounds throughout the application
- **🌈 Animated Elements**: Rainbow gradient text animations for personalized greetings
- **💎 Modern Glassmorphism**: Enhanced visual effects with backdrop filters
- **📱 Fully Responsive**: Optimized for desktop, tablet, and mobile devices
- **✨ Smooth Animations**: Micro-interactions and hover effects throughout

### 🔧 **Core Functionality**
- **🔍 Smart Food Search**: Real-time food database search with instant results
- **➕ One-Click Food Logging**: Add foods to daily log with quantity tracking
- **📊 Dynamic Calorie Tracking**: Automatic calorie updates with visual progress bars
- **🎯 Goal Management**: Set and track personalized nutrition goals
- **🍽️ Recipe Creation**: Create and manage custom recipes
- **👤 Profile Management**: Complete user profile with BMI and health metrics

### 🎯 **Enhanced User Experience**
- **🚀 Streamlined Navigation**: Intuitive sidebar navigation with active states
- **🔐 Secure Authentication**: Login/logout with session management
- **📈 Visual Progress Tracking**: Color-coded progress bars and stat cards
- **💾 Data Persistence**: MySQL database with complete CRUD operations
- **🎨 Consistent Design Language**: Unified theme across all pages

## Architecture

The application follows a standard MVC (Model-View-Controller) architecture:

- **View Layer**: JSP pages (index.jsp, dashboard.jsp, profile.jsp, goals.jsp, meals.jsp)
- **Controller Layer**: Java Servlets handling HTTP requests
- **Model Layer**: Java POJOs representing data entities
- **Data Access Layer**: DAO classes for database operations
- **Database**: MySQL with comprehensive schema for users, food, logs, goals, and recipes

## Project Structure

```
NutriTrackApp/
├── src/main/
│   ├── java/com/nutritrack/
│   │   ├── controller/     # Servlets
│   │   ├── dao/          # Data Access Objects
│   │   ├── model/        # POJOs/Entities
│   │   └── util/         # Utilities (DB connection)
│   └── webapp/
│       ├── WEB-INF/
│       ├── index.jsp     # Login page
│       ├── dashboard.jsp # Main dashboard
│       ├── profile.jsp   # User profile
│       ├── goals.jsp     # Goal management
│       └── meals.jsp     # Recipe management
├── pom.xml               # Maven configuration
└── database_schema.sql   # Database setup script
```

## Setup Instructions

### Prerequisites

1. **Java Development Kit (JDK) 8 or higher**
2. **Apache Maven**
3. **MySQL Server 8.0+**
4. **Apache Tomcat 9+** (or any servlet container)

### Database Setup

1. **Automated Setup (Recommended)**
   ```bash
   # Run the automated setup script (Windows)
   setup_database.bat
   ```

2. **Manual Setup**
   ```bash
   # Start your MySQL server
   # Execute the database schema:
   mysql -u root -p < database_schema.sql
   ```
3. Update database credentials in `src/main/java/com/nutritrack/util/DBConnection.java` if needed

### Application Setup

1. Clone or download the project
2. Navigate to project directory:
   ```bash
   cd NutriTrackApp
   ```
3. Build the project using Maven:
   ```bash
   mvn clean package
   ```
4. Deploy the generated WAR file (`target/NutriTrackApp.war`) to your Tomcat server
5. Start Tomcat server
6. Access the application at: `http://localhost:8080/NutriTrackApp/`

## 🎨 **UI/UX Highlights**

### **🌿 Nutrition-Themed Design System**
- **Primary Colors**: Fresh green gradients (#2ecc71, #27ae60, #16a085)
- **Accent Colors**: Rainbow gradients for headings and CTAs
- **Visual Effects**: Glassmorphism, smooth transitions, hover states

### **📱 Page-by-Page Experience**
- **🏠 Login/Register**: Animated rainbow titles with green theme
- **📊 Dashboard**: Dynamic welcome message, real-time stats, food search
- **👤 Profile**: BMI calculator, health metrics, modern form design
- **🎯 Goals**: Goal tracking with progress visualization
- **🍽️ Recipes**: Recipe management with nutritional information

### **✨ Interactive Elements**
- **🔍 Smart Search**: Real-time food database search
- **📈 Live Updates**: Instant calorie/macro tracking
- **🎯 Progress Visualization**: Animated progress bars
- **🚀 Micro-interactions**: Button hover effects, form validations

### Default Database Configuration

The application connects to MySQL with these default settings:
- **Host**: localhost:3306
- **Database**: nutritrack
- **Username**: root
- **Password**: Harsha@18951

Update these credentials in `DBConnection.java` if your setup differs.

## Usage

1. **Register**: Create a new account with your details
2. **Login**: Access your dashboard using credentials
3. **Track Nutrition**: 
   - Search foods and add to daily log
   - View calorie and macro summaries
   - Monitor progress against goals
4. **Manage Profile**: Update personal information and calorie goals
5. **Set Goals**: Create nutrition goals with target metrics
6. **Create Recipes**: Build custom recipes with nutritional information

## Key Features Explained

### Dashboard
- Real-time calorie tracking
- Macronutrient breakdown (Protein, Carbs, Fats)
- Daily goal progress
- Food search and quick add functionality
- Today's meal history

### Profile Management
- Personal information updates
- BMI calculation
- Daily calorie goal adjustments
- Health metrics tracking

### Goal Setting
- Create custom nutrition goals
- Track progress over time
- Set target dates and metrics
- Visual progress indicators

### Recipe Management
- Create custom recipes
- Calculate nutritional information
- Save and manage personal recipe collection
- Meal planning tips and guidelines

## Database Schema

The application uses 6 main tables:
- **users**: User accounts and profile information
- **food**: Food database with nutritional information
- **daily_logs**: User's daily food consumption
- **goals**: User nutrition goals
- **recipes**: User-created recipes
- **recipe_ingredients**: Recipe components (if needed for future expansion)

## Security Features

- Session-based authentication
- SQL injection prevention (using PreparedStatement)
- Input validation
- Secure password handling (can be enhanced with hashing)

## 🚀 Recent Updates (2024)

### **✨ UI/UX Overhaul**
- **🌿 Complete Theme Redesign**: Fresh green nutrition theme throughout
- **🌈 Animated Elements**: Rainbow gradient text animations
- **💎 Modern Glassmorphism**: Enhanced visual effects
- **📱 Responsive Improvements**: Better mobile experience

### **🔧 Functionality Enhancements**
- **🔍 Improved Search**: Better food search with validation
- **📊 Real-time Updates**: Instant calorie tracking
- **🚀 Performance**: Optimized database queries
- **🎯 User Experience**: Streamlined navigation

### **🛠️ Development Tools**
- **⚡ Automated Setup**: `setup_database.bat` for easy installation
- **🧪 Debug Tools**: Enhanced troubleshooting capabilities
- **📝 Updated Documentation**: Comprehensive README updates

## Future Enhancements

- Password encryption (bcrypt)
- API endpoints for mobile app integration
- Advanced analytics and reporting
- Social features and community
- Meal planning algorithms
- Barcode scanning integration

## Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Verify MySQL server is running
   - Check credentials in DBConnection.java
   - Ensure database schema is created

2. **Build Errors**
   - Ensure Maven is properly installed
   - Check Java version compatibility
   - Verify all dependencies are available

3. **Deployment Issues**
   - Check Tomcat server logs
   - Verify WAR file is correctly deployed
   - Ensure servlet container supports Java 8+

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is for educational purposes. Feel free to use and modify as needed.

## Support

For issues and questions, please check the troubleshooting section or create an issue in the project repository.
