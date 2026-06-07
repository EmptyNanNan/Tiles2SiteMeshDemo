package com.example.strutsdemo.web.controller;


import com.example.strutsdemo.service4mvc.UserService4MVC;
import com.example.strutsdemo.web.dto.RegisterDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
@RequiredArgsConstructor
public class RegisterController {

    private final UserService4MVC userService;

    @PostMapping("/register")
    public String register(RegisterDTO dto, Model model) {
        if (dto.isValid()) {
            userService.register(dto.getUsername(), dto.getPassword());
            model.addAttribute("username", dto.getUsername());
            return "success";
        }
        model.addAttribute("errorMessage", "数据异常。");
        return "error";
    }
}
