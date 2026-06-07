package com.example.strutsdemo.web.controller;

import com.example.strutsdemo.service4mvc.LoginService4MVC;
import com.example.strutsdemo.web.dto.LoginDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;


@Controller
@RequiredArgsConstructor
public class LoginController {

    private final LoginService4MVC loginService4MVC;

    @GetMapping
    public String showLoginForm() {
        return "index";
    }
    @PostMapping("/login")
    public String login(@ModelAttribute LoginDTO loginDTO, Model model) {
        boolean validUser = loginService4MVC.isValidUser(
                loginDTO.getUsername(),
                loginDTO.getPassword());

        if (validUser) {
            model.addAttribute("username", loginDTO.getUsername());
            return "success";
        }

        model.addAttribute("message", "用户名或密码错误，请使用 admin / 123456 试试。");
        return "error";
    }
}
