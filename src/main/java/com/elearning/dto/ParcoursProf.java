package com.elearning.dto;

import com.elearning.model.Niveau;
import com.elearning.util.Affichage;

/** Ligne du tableau "mes parcours" côté professeur (et liste des parcours côté admin). */
public class ParcoursProf {

    private final Long id;
    private final String titre;
    private final Niveau niveau;
    private final boolean publie;
    private final String professeur;
    private final Long nbMicroCours;
    private final Long nbInscrits;

    public ParcoursProf(Long id, String titre, Niveau niveau, boolean publie, String professeur,
                        Long nbMicroCours, Long nbInscrits) {
        this.id = id;
        this.titre = titre;
        this.niveau = niveau;
        this.publie = publie;
        this.professeur = professeur;
        this.nbMicroCours = nbMicroCours;
        this.nbInscrits = nbInscrits;
    }

    public Long getId() { return id; }
    public String getTitre() { return titre; }
    public Niveau getNiveau() { return niveau; }
    public boolean isPublie() { return publie; }
    public String getProfesseur() { return professeur; }
    public Long getNbMicroCours() { return nbMicroCours; }
    public Long getNbInscrits() { return nbInscrits; }

    /** Mot affiché sur la couverture du parcours. */
    public String getMotCle() {
        return Affichage.motCle(titre);
    }
}
