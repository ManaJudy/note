package com.mana.note.util;

import lombok.Data;

@Data
public class Response {
    private String status;
    private Object data;
    private Error error;

    @Data
    public static class Error {
        private String code;
        private String message;
    }

    public static Response success(Object data) {
        Response response = new Response();
        response.setStatus("success");
        response.setData(data);
        return response;
    }

    public static Response error(String code, String message) {
        Response response = new Response();
        response.setStatus("error");
        Error error = new Error();
        error.setCode(code);
        error.setMessage(message);
        response.setError(error);
        return response;
    }
}
