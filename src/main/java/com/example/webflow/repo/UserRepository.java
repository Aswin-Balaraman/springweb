package com.example.webflow.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import com.example.webflow.model.User;

public interface UserRepository extends JpaRepository<User, String> {
    User findByEmailAndPassword(String email, String password);
}
