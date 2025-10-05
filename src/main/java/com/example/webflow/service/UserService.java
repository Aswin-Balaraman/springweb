package com.example.webflow.service;

import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.example.webflow.repo.UserRepository;
import com.example.webflow.model.User;

import java.util.List;

@Service
public class UserService {
    @Autowired
    private UserRepository repo;

    public User register(User user) {
        if (repo.count() == 0) {
            user.setAdmin(true); // first registered user becomes admin
        }
        return repo.save(user);
    }

public User login(String email, String password) {
    User u = repo.findByEmailAndPassword(email, password);
    return u;
}
    public List<User> listUsers() {
        return repo.findAll();
    }

    public User getUser(String email) {
        return repo.findById(email).orElse(null);
    }

    public User updateUser(User user) {
        return repo.save(user);
    }

    public void deleteUserByEmail(String email) {
    repo.deleteById(email);
    }
}
