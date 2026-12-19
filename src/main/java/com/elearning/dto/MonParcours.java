package com.elearning.dto;

import com.elearning.model.Niveau;
import com.elearning.util.Affichage;

public class MonParcours {

    private final Long id;
    private final String titre;
    private final Niveau niveau;
    private final Long nbMicroCours;
    private final Long nbTermines;

    public MonParcours(Long id, String titre, Niveau niveau, Long nbMicroCours, Long nbTermines) {
        this.id = id;
        this.titre = titre;
        this.niveau = niveau;
        this.nbMicroCours = nbMicroCours;
        this.nbTermines = nbTermines;
    }

    /** Pourcentage de micro-cours terminés (F12). */
    public int getPourcentage() {
        return nbMicroCours == 0 ? 0 : (int) Math.round(100.0 * nbTermines / nbMicroCours);
    }

    public Long getId() { return id; }
    public String getTitre() { return titre; }
    public Niveau getNiveau() { return niveau; }
    public Long getNbMicroCours() { return nbMicroCours; }
    public Long getNbTermines() { return nbTermines; }

    /** Mot affiché sur la couverture du parcours. */
    public String getMotCle() {
        return Affichage.motCle(titre);
    }
}
