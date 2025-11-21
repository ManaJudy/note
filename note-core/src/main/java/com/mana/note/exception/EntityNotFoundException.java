package com.mana.note.exception;

import lombok.Getter;

public class EntityNotFoundException extends RuntimeException {
    @Getter
    private final Class<?> entityClass;
    public EntityNotFoundException(String message, Class<?> entityClass) {
        super(message);
        this.entityClass = entityClass;
    }
}
