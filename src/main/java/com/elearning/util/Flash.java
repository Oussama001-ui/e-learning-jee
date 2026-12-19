package com.elearning.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

public final class Flash {

    private Flash() { }

    public static void info(HttpServletRequest req, String message) {
        req.getSession().setAttribute("flashInfo", message);
    }

    public static void erreur(HttpServletRequest req, String message) {
        req.getSession().setAttribute("flashErreur", message);
    }

    /** Déplace les messages de la session vers la requête (affichage unique). */
    public static void transferer(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) {
            return;
        }
        for (String cle : new String[] {"flashInfo", "flashErreur"}) {
            Object valeur = session.getAttribute(cle);
            if (valeur != null) {
                req.setAttribute(cle, valeur);
                session.removeAttribute(cle);
            }
        }
    }
}