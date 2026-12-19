package com.elearning.service;

/** Erreur "métier" dont le message peut être affiché à l'utilisateur. */
public class ServiceException extends Exception {
    public ServiceException(String message) {
        super(message);
    }
}