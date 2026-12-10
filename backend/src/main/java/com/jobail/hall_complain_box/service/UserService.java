package com.jobail.hall_complain_box.service;

import com.jobail.hall_complain_box.model.Role;
import com.jobail.hall_complain_box.model.User;
import com.jobail.hall_complain_box.repo.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
@RequiredArgsConstructor//constructor injection
public class UserService {
    private final UserRepository userRepository;

    public User registerUser(User user) {
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new RuntimeException("User with email " + user.getEmail() + " already exists");
        }

        user.setRole(Role.STUDENT);
        return userRepository.save(user);
    }

    public User loginUser(String password, String email) {
        User user = userRepository
                .findByEmail(email).orElseThrow(() -> new RuntimeException("User with email " + email + " not found"));//this throw  wraps  <optional> box,there inside user object  and give just user object by throw

        if (user.getPassword().equals(password)) {
            return user;
        } else {
            throw new RuntimeException("Incorrect password");
        }
    }
}
