package com.elearning.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "progression")
public class Progression {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    private StatutProgression statut = StatutProgression.NON_COMMENCE;

    // gérée par MySQL (DEFAULT CURRENT_TIMESTAMP ... ON UPDATE) : JPA ne l'écrit jamais
    @Column(name = "date_maj", insertable = false, updatable = false)
    private LocalDateTime dateMaj;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "id_utilisateur")
    private Utilisateur utilisateur;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "id_micro_cours")
    private MicroCours microCours;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public StatutProgression getStatut() {
        return statut;
    }

    public void setStatut(StatutProgression statut) {
        this.statut = statut;
    }

    public LocalDateTime getDateMaj() {
        return dateMaj;
    }

    public void setDateMaj(LocalDateTime dateMaj) {
        this.dateMaj = dateMaj;
    }

    public Utilisateur getUtilisateur() {
        return utilisateur;
    }

    public void setUtilisateur(Utilisateur utilisateur) {
        this.utilisateur = utilisateur;
    }

    public MicroCours getMicroCours() {
        return microCours;
    }

    public void setMicroCours(MicroCours microCours) {
        this.microCours = microCours;
    }
}