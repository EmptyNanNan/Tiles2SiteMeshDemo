package com.example.strutsdemo.web.dto;

import lombok.Data;

@Data
public class RegisterDTO {
    private String username;
    private String password;
    private String confirmPassword;

    public boolean isValid() {
        return username != null && password != null && password.equals(confirmPassword);
    }
}
