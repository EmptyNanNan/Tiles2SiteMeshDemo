package com.example.strutsdemo.service;

import com.example.strutsdemo.model.User;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;

/**
 * 用户管理的"业务类"。使用内存存储，演示注册和查询功能。
 */
public class UserService {

    private static final ConcurrentHashMap<String, User> USERS = new ConcurrentHashMap<>();

    static {
        USERS.put("admin", new User("admin", "123456"));
    }

    public boolean isUsernameTaken(String username) {
        return USERS.containsKey(username);
    }

    public void register(String username, String password) {
        if (isUsernameTaken(username)) {
            return;
        }
        USERS.put(username, new User(username, password));
    }

    public List<User> getAllUsers() {
        return new ArrayList<>(USERS.values());
    }
}
