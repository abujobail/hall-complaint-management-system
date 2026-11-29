package com.jobail.hall_complain_box.controller;

import com.jobail.hall_complain_box.model.User;
import com.jobail.hall_complain_box.service.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor//constructor injection
public class UserController {
    private final UserService userService;

    @PostMapping("register")
    //valid use because of email format ,wrong email format does not work
    public ResponseEntity<?> registerUser(@Valid @RequestBody User user) {//this body covert json to User object form
        try {
            User savedUser = userService.registerUser(user);
            return ResponseEntity.ok().body(savedUser);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }

    }

    @PostMapping("login")
    public ResponseEntity<?> loginUser(@RequestBody Map<String, String> loginData) {
        try {
            String password = loginData.get("password");
            String email = loginData.get("email");
            User login = userService.loginUser(password, email);
            return ResponseEntity.ok().body(login);


        } catch (Exception e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }

    }


}
