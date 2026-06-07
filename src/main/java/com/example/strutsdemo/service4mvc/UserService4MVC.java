package com.example.strutsdemo.service4mvc;

import com.example.strutsdemo.model.User;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class UserService4MVC {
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
