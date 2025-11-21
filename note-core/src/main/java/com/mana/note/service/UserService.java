package com.mana.note.service;

import com.mana.note.dto.AuthResponse;

public interface UserService {
    AuthResponse getUserByUsernameAndPassword(String username, String password);
}

