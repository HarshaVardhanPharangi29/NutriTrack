package com.nutritrack.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.nutritrack.model.User;
import com.nutritrack.util.DBConnection;
import com.nutritrack.util.SecurityUtil;
import java.security.NoSuchAlgorithmException;

public class UserDAO {

	public boolean registerUser(User user) throws Exception {
		// Validate input
		if (!SecurityUtil.isValidUsername(user.getUsername()) ||
				!SecurityUtil.isValidEmail(user.getEmail()) ||
				!SecurityUtil.isValidPassword(user.getPassword()) ||
				!SecurityUtil.isValidAge(user.getAge()) ||
				!SecurityUtil.isValidWeight(user.getWeight()) ||
				!SecurityUtil.isValidHeight(user.getHeight()) ||
				!SecurityUtil.isValidCalorieGoal(user.getDailycaloriegoal())) {
			throw new IllegalArgumentException("Invalid input data");
		}

		String query = "INSERT INTO users(username, password, email, age, gender, weight, height, daily_calorie_goal) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setString(1, user.getUsername());
			pstmt.setString(2, SecurityUtil.hashPassword(user.getPassword()));
			pstmt.setString(3, user.getEmail());
			pstmt.setInt(4, user.getAge());
			pstmt.setString(5, user.getGender());
			pstmt.setDouble(6, user.getWeight());
			pstmt.setInt(7, user.getHeight());
			pstmt.setInt(8, user.getDailycaloriegoal());

			int result = pstmt.executeUpdate();
			return result > 0;
		} catch (NoSuchAlgorithmException e) {
			throw new RuntimeException("Password hashing failed", e);
		}
	}

	public User loginUser(String username, String password) throws Exception {
		// Validate input
		if (!SecurityUtil.isValidUsername(username) || password == null) {
			return null;
		}

		String query = "SELECT * FROM users WHERE username = ?";
		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setString(1, username);

			try (ResultSet res = pstmt.executeQuery()) {
				if (res.next()) {
					String storedPassword = res.getString("password");

					// Verify password with proper hashing
					if (SecurityUtil.verifyPassword(password, storedPassword)) {
						User user = new User();
						user.setId(res.getInt("id"));
						user.setUsername(res.getString("username"));
						user.setEmail(res.getString("email"));
						user.setAge(res.getInt("age"));
						user.setGender(res.getString("gender"));
						user.setWeight(res.getDouble("weight"));
						user.setHeight(res.getInt("height"));
						user.setDailycaloriegoal(res.getInt("daily_calorie_goal"));
						return user;
					}
				}
			}
		} catch (NoSuchAlgorithmException e) {
			throw new RuntimeException("Password verification failed", e);
		}
		return null;
	}

	public boolean updateUser(User user) throws Exception {
		// Validate input
		if (!SecurityUtil.isValidUsername(user.getUsername()) ||
				!SecurityUtil.isValidEmail(user.getEmail()) ||
				!SecurityUtil.isValidAge(user.getAge()) ||
				!SecurityUtil.isValidWeight(user.getWeight()) ||
				!SecurityUtil.isValidHeight(user.getHeight()) ||
				!SecurityUtil.isValidCalorieGoal(user.getDailycaloriegoal())) {
			throw new IllegalArgumentException("Invalid input data");
		}

		String query = "UPDATE users SET username = ?, email = ?, age = ?, gender = ?, weight = ?, height = ?, daily_calorie_goal = ? WHERE id = ?";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setString(1, user.getUsername());
			pstmt.setString(2, user.getEmail());
			pstmt.setInt(3, user.getAge());
			pstmt.setString(4, user.getGender());
			pstmt.setDouble(5, user.getWeight());
			pstmt.setInt(6, user.getHeight());
			pstmt.setInt(7, user.getDailycaloriegoal());
			pstmt.setInt(8, user.getId());

			int result = pstmt.executeUpdate();
			return result > 0;
		}
	}

}
