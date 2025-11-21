package com.mana.note.controller;

import com.mana.note.dto.AuthRequestDto;
import com.mana.note.dto.AuthResponse;
import com.mana.note.service.UserService;
import com.mana.note.util.Response;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @PostMapping("/login")
    public ResponseEntity<Response> login(@RequestBody AuthRequestDto request) {
        AuthResponse auth = userService.getUserByUsernameAndPassword(request.getUsername(), request.getPassword());
        return ResponseEntity.ok(Response.success(auth));
    }
}
