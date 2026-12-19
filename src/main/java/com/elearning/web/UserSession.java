package com.elearning.web;

import com.elearning.model.Role;
import com.elearning.model.Utilisateur;

import java.io.Serializable;

public class UserSession implements Serializable {

    private final Long id;
    private final String nom;
    private final String prenom;
    private final Role role;

    public UserSession(Utilisateur u) {
        this.id = u.getId();
        this.nom = u.getNom();
        this.prenom = u.getPrenom();
        this.role = u.getRole();
    }

    public Long getId() { return id; }
    public String getNom() { return nom; }
    public String getPrenom() { return prenom; }
    public Role getRole() { return role; }

    /** Initiales affichées dans le rond de la barre du haut. */
    public String getInitiales() {
        String i1 = prenom == null || prenom.isEmpty() ? "" : prenom.substring(0, 1);
        String i2 = nom == null || nom.isEmpty() ? "" : nom.substring(0, 1);
        return (i1 + i2).toUpperCase();
    }
}