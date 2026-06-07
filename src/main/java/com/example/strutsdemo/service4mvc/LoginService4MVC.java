package com.example.strutsdemo.service4mvc;

import com.example.strutsdemo.model.User;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;


@Service
@RequiredArgsConstructor
public class LoginService4MVC {

    private final UserService4MVC userService;

    /**
     * 判断用户名和密码是否正确。
     *
     * @param username JSP 表单提交过来的用户名
     * @param password JSP 表单提交过来的密码
     * @return true 表示登录成功，false 表示登录失败
     */
    public boolean isValidUser(String username, String password) {
        //判断内存的用户集合
        List<User> allUsers = userService.getAllUsers();
        for (User user : allUsers) {
            if (user.getUsername().equals(username) && user.getPassword().equals(password)) {
                return true;
            }
        }
        return false;
    }
}
