package com.nutritrack.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class DBConnection {
	private static Properties properties = new Properties();

	static {
		try (InputStream input = DBConnection.class.getClassLoader().getResourceAsStream("database.properties")) {
			if (input == null) {
				throw new RuntimeException("Database configuration file not found");
			}
			properties.load(input);
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (IOException | ClassNotFoundException e) {
			throw new RuntimeException("Failed to initialize database connection", e);
		}
	}

	public static Connection getConnection() throws Exception {
		String url = properties.getProperty("db.url");
		String user = properties.getProperty("db.username");
		String pass = properties.getProperty("db.password");

		if (url == null || user == null || pass == null) {
			throw new RuntimeException("Database configuration is incomplete");
		}

		return DriverManager.getConnection(url, user, pass);
	}
}
