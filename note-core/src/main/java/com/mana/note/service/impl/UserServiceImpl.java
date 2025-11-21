package com.mana.note.service.impl;

import com.mana.note.dto.AuthResponse;
import com.mana.note.entity.User;
import com.mana.note.exception.UnauthorisedException;
import com.mana.note.repository.UserRepository;
import com.mana.note.security.JwtService;
import com.mana.note.service.UserService;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final JwtService jwtService;

    public UserServiceImpl(UserRepository userRepository, JwtService jwtService) {
        this.userRepository = userRepository;
        this.jwtService = jwtService;
    }

    @Override
    public AuthResponse getUserByUsernameAndPassword(String username, String password) {
        User user = userRepository.findByUsernameAndPassword(username, password)
                .orElseThrow(() -> new UnauthorisedException("Invalid username or password"));
        String token = jwtService.generateToken(user.getUsername());
        AuthResponse response = new AuthResponse();
        response.setUsername(user.getUsername());
        response.setToken(token);
        return response;
    }
}

