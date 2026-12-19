package com.elearning.dto;

import com.elearning.model.Niveau;
import com.elearning.util.Affichage;

public class ParcoursResume {

    private final Long id;
    private final String titre;
    private final String description;
    private final Niveau niveau;
    private final String professeur;
    private final Long nbMicroCours;
    private final Long dureeTotale;

    // L'ordre des paramètres doit correspondre à celui du SELECT new ... dans ParcoursDao
    public ParcoursResume(Long id, String titre, String description, Niveau niveau,
                          String professeur, Long nbMicroCours, Long dureeTotale) {
        this.id = id;
        this.titre = titre;
        this.description = description;
        this.niveau = niveau;
        this.professeur = professeur;
        this.nbMicroCours = nbMicroCours;
        this.dureeTotale = dureeTotale;
    }

    public Long getId() { return id; }
    public String getTitre() { return titre; }
    public String getDescription() { return description; }
    public Niveau getNiveau() { return niveau; }
    public String getProfesseur() { return professeur; }
    public Long getNbMicroCours() { return nbMicroCours; }
    public Long getDureeTotale() { return dureeTotale; }

    /** Mot affiché sur la couverture du parcours. */
    public String getMotCle() {
        return Affichage.motCle(titre);
    }
}
