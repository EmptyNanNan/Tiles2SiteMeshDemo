package com.example.strutsdemo.web.controller;

import com.example.strutsdemo.service4mvc.UserService4MVC;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
@RequiredArgsConstructor
public class UserController {
    private final UserService4MVC userService;

    @GetMapping("/userList")
    public String showUserList(Model model) {
        model.addAttribute("userList", userService.getAllUsers());
        return "userList";
    }
}
