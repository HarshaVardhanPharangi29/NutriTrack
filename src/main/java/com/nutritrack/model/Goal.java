package com.nutritrack.model;

public class Goal {
    private int id;
    private int userId;
    private String goalType; // "weight_loss", "weight_gain", "muscle_gain", "maintenance"
    private double targetWeight;
    private int targetCalories;
    private double targetProtein;
    private double targetCarbs;
    private double targetFats;
    private String startDate;
    private String endDate;
    private boolean isActive;

    public Goal() {}

    public Goal(int userId, String goalType, double targetWeight, int targetCalories, 
                double targetProtein, double targetCarbs, double targetFats, 
                String startDate, String endDate) {
        this.userId = userId;
        this.goalType = goalType;
        this.targetWeight = targetWeight;
        this.targetCalories = targetCalories;
        this.targetProtein = targetProtein;
        this.targetCarbs = targetCarbs;
        this.targetFats = targetFats;
        this.startDate = startDate;
        this.endDate = endDate;
        this.isActive = true;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getGoalType() { return goalType; }
    public void setGoalType(String goalType) { this.goalType = goalType; }

    public double getTargetWeight() { return targetWeight; }
    public void setTargetWeight(double targetWeight) { this.targetWeight = targetWeight; }

    public int getTargetCalories() { return targetCalories; }
    public void setTargetCalories(int targetCalories) { this.targetCalories = targetCalories; }

    public double getTargetProtein() { return targetProtein; }
    public void setTargetProtein(double targetProtein) { this.targetProtein = targetProtein; }

    public double getTargetCarbs() { return targetCarbs; }
    public void setTargetCarbs(double targetCarbs) { this.targetCarbs = targetCarbs; }

    public double getTargetFats() { return targetFats; }
    public void setTargetFats(double targetFats) { this.targetFats = targetFats; }

    public String getStartDate() { return startDate; }
    public void setStartDate(String startDate) { this.startDate = startDate; }

    public String getEndDate() { return endDate; }
    public void setEndDate(String endDate) { this.endDate = endDate; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
}
