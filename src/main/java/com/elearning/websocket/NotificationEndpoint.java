package com.elearning.websocket;

import jakarta.websocket.OnClose;
import jakarta.websocket.OnError;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.ServerEndpoint;

import java.io.IOException;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/**
 * Notifications en temps réel : chaque page ouverte se connecte ici (voir _barre.jspf)
 * et reçoit un petit message texte, par exemple quand un nouveau parcours est publié.
 */
@ServerEndpoint("/ws/notifications")
public class NotificationEndpoint {

    private static final Set<Session> SESSIONS = new CopyOnWriteArraySet<>();

    @OnOpen
    public void ouverture(Session session) {
        SESSIONS.add(session);
    }

    @OnClose
    public void fermeture(Session session) {
        SESSIONS.remove(session);
    }

    @OnError
    public void erreur(Session session, Throwable t) {
        SESSIONS.remove(session);
    }

    /** Envoie le message à tous les navigateurs connectés. */
    public static void envoyerATous(String message) {
        for (Session s : SESSIONS) {
            if (s.isOpen()) {
                try {
                    s.getBasicRemote().sendText(message);
                } catch (IOException e) {
                    SESSIONS.remove(s);
                }
            }
        }
    }
}
