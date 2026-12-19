package com.elearning.dto;

/** Badge affiché sur le tableau de bord de l'étudiant (calculé, pas stocké en base). */
public class Badge {

    private final String nom;
    private final String description;
    private final boolean obtenu;

    public Badge(String nom, String description, boolean obtenu) {
        this.nom = nom;
        this.description = description;
        this.obtenu = obtenu;
    }

    public String getNom() { return nom; }
    public String getDescription() { return description; }
    public boolean isObtenu() { return obtenu; }
}
