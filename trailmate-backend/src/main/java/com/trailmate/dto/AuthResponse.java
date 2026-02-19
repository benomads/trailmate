package com.trailmate.dto;

public class AuthResponse {

    private Long id;
    private String name;
    private String email;
    private String role;
    private String message;
    private boolean success;

    public AuthResponse() {}

    public AuthResponse(Long id, String name, String email, String role, String message, boolean success) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.role = role;
        this.message = message;
        this.success = success;
    }

    public static AuthResponse success(Long id, String name, String email, String message) {
        return new AuthResponse(id, name, email, "user", message, true);
    }

    public static AuthResponse success(Long id, String name, String email, String role, String message) {
        return new AuthResponse(id, name, email, role, message, true);
    }

    public static AuthResponse error(String message) {
        return new AuthResponse(null, null, null, null, message, false);
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public boolean isSuccess() { return success; }
    public void setSuccess(boolean success) { this.success = success; }
}
