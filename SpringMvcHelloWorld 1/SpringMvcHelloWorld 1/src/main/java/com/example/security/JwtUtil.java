package com.example.security;

import java.util.Base64;

public class JwtUtil {

    // Secret key (used for encoding simulation)
    private static final String SECRET = "elegant_secret_key";

    /**
     * Generate a simple token (Base64 encoded)
     * NOTE: This is NOT real JWT, but a safe simulation for academic projects
     */
    public static String generateToken(String username) {
        String tokenData = username + ":" + SECRET + ":" + System.currentTimeMillis();
        return Base64.getEncoder().encodeToString(tokenData.getBytes());
    }

    /**
     * Validate token
     * Checks structure + decodes safely
     */
    public static boolean validate(String token) {
        try {
            if (token == null || token.isEmpty()) {
                return false;
            }

            String decoded = new String(Base64.getDecoder().decode(token));

            // expected format: username:secret:timestamp
            String[] parts = decoded.split(":");

            if (parts.length != 3) {
                return false;
            }

            String secretPart = parts[1];

            // verify secret
            return SECRET.equals(secretPart);

        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Extract username from token
     */
    public static String extractUsername(String token) {
        try {
            String decoded = new String(Base64.getDecoder().decode(token));
            String[] parts = decoded.split(":");

            if (parts.length >= 1) {
                return parts[0];
            }
        } catch (Exception e) {
            return null;
        }

        return null;
    }
}