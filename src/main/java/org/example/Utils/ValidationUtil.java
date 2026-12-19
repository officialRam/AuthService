package org.example.Utils;

import java.util.regex.Pattern;

public class ValidationUtil {
    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    public static boolean validateEmail(String email) {

        if (email == null || email.isBlank()) {
            return false;
        }

        return EMAIL_PATTERN.matcher(email).matches();
    }
    public static boolean validatePassword(String password) {

        if (password == null) {
            return false;
        }

        // Minimum 8 characters
        // At least one uppercase letter
        // At least one lowercase letter
        // At least one digit
        // At least one special character
        String passwordRegex =
                "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@#$%^&+=!]).{8,}$";

        return password.matches(passwordRegex);
    }
}
