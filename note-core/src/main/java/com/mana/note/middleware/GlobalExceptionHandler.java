
package com.mana.note.middleware;

import com.mana.note.exception.EntityNotFoundException;
import com.mana.note.exception.UnauthorisedException;
import com.mana.note.util.Response;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class GlobalExceptionHandler {
    /**
     * 401 Unauthorized
     */
    @ExceptionHandler({UnauthorisedException.class})
    public ResponseEntity<Response> unauthorisedAccessException(UnauthorisedException e) {
        return new ResponseEntity<>(Response.error("UNAUTHORIZED", e.getMessage()), HttpStatus.UNAUTHORIZED);
    }

    /**
     * 404 Not Found
     */
    @ExceptionHandler({EntityNotFoundException.class})
    public ResponseEntity<Response> entityNotFoundException(EntityNotFoundException e) {
        return new ResponseEntity<>(Response.error(e.getEntityClass().getSimpleName().toUpperCase() + "_NOT_FOUND", e.getMessage()), HttpStatus.NOT_FOUND);
    }

    /**
     * 500 Internal Server Error
     */
    @SuppressWarnings("CallToPrintStackTrace")
    @ExceptionHandler({Exception.class})
    public ResponseEntity<Response> exception(Exception e) {
        e.printStackTrace();
        return new ResponseEntity<>(Response.error("UNKNOW_ERROR", e.getMessage()), HttpStatus.INTERNAL_SERVER_ERROR);
    }
}
