package com.nutritrack.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;
import java.util.regex.Pattern;

public class SecurityUtil {
    
    private static final SecureRandom random = new SecureRandom();
    private static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$"
    );
    private static final Pattern USERNAME_PATTERN = Pattern.compile(
        "^[a-zA-Z0-9_]{3,20}$"
    );
    
    // Password hashing with salt
    public static String hashPassword(String password) throws NoSuchAlgorithmException {
        String salt = generateSalt();
        return hashPassword(password, salt);
    }
    
    public static String hashPassword(String password, String salt) throws NoSuchAlgorithmException {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        String saltedPassword = password + salt;
        byte[] hashedBytes = md.digest(saltedPassword.getBytes());
        return Base64.getEncoder().encodeToString(hashedBytes) + ":" + salt;
    }
    
    public static boolean verifyPassword(String inputPassword, String storedPassword) throws NoSuchAlgorithmException {
        String[] parts = storedPassword.split(":");
        if (parts.length != 2) return false;
        
        String salt = parts[1];
        String hashedInput = hashPassword(inputPassword, salt);
        return hashedInput.equals(storedPassword);
    }
    
    private static String generateSalt() {
        byte[] salt = new byte[16];
        random.nextBytes(salt);
        return Base64.getEncoder().encodeToString(salt);
    }
    
    // Input validation
    public static boolean isValidEmail(String email) {
        return email != null && EMAIL_PATTERN.matcher(email).matches();
    }
    
    public static boolean isValidUsername(String username) {
        return username != null && USERNAME_PATTERN.matcher(username).matches();
    }
    
    public static boolean isValidPassword(String password) {
        return password != null && password.length() >= 8 && 
               password.matches(".*[A-Z].*") && 
               password.matches(".*[a-z].*") && 
               password.matches(".*[0-9].*");
    }
    
    public static boolean isValidAge(int age) {
        return age >= 13 && age <= 120;
    }
    
    public static boolean isValidWeight(double weight) {
        return weight > 20 && weight < 500;
    }
    
    public static boolean isValidHeight(int height) {
        return height > 50 && height < 300;
    }
    
    public static boolean isValidCalorieGoal(int goal) {
        return goal >= 500 && goal <= 10000;
    }
    
    // XSS prevention
    public static String escapeHtml(String input) {
        if (input == null) return null;
        return input.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#x27;");
    }
    
    // CSRF token generation
    public static String generateCSRFToken() {
        byte[] token = new byte[32];
        random.nextBytes(token);
        return Base64.getUrlEncoder().withoutPadding().encodeToString(token);
    }
    
    public static boolean isValidCSRFToken(String sessionToken, String requestToken) {
        return sessionToken != null && requestToken != null && 
               sessionToken.equals(requestToken);
    }
}
