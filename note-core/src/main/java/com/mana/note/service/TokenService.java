package com.mana.note.service;

public interface TokenService {
    String generateToken(String username);
    String extractUsername(String token);
}
