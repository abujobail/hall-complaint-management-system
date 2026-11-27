package com.jobail.hall_complain_box.service;

import com.jobail.hall_complain_box.model.Role;
import com.jobail.hall_complain_box.model.User;
import com.jobail.hall_complain_box.repo.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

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
}
