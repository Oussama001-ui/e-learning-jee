package com.elearning.dao;

import com.elearning.model.MicroCours;
import com.elearning.model.Progression;
import com.elearning.model.StatutProgression;
import com.elearning.model.Utilisateur;
import com.elearning.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ProgressionDao {

    /** Statut de chaque micro-cours d'un parcours pour un étudiant (clé = id du micro-cours). */
    public Map<Long, StatutProgression> statutsParcours(Long utilisateurId, Long parcoursId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            List<Object[]> lignes = em.createQuery(
                            "SELECT pr.microCours.id, pr.statut FROM Progression pr "
                                    + "WHERE pr.utilisateur.id = :u AND pr.microCours.parcours.id = :p",
                            Object[].class)
                    .setParameter("u", utilisateurId)
                    .setParameter("p", parcoursId)
                    .getResultList();
            Map<Long, StatutProgression> statuts = new HashMap<>();
            for (Object[] ligne : lignes) {
                statuts.put((Long) ligne[0], (StatutProgression) ligne[1]);
            }
            return statuts;
        } finally {
            em.close();
        }
    }

    /**
     * Enregistre le statut d'un micro-cours. On ne revient jamais en arrière :
     * un cours TERMINE reste TERMINE même si on le rouvre.
     */
    public void changerStatut(Long utilisateurId, Long microCoursId, StatutProgression statut) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Progression p = em.createQuery(
                            "SELECT pr FROM Progression pr "
                                    + "WHERE pr.utilisateur.id = :u AND pr.microCours.id = :m", Progression.class)
                    .setParameter("u", utilisateurId)
                    .setParameter("m", microCoursId)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);
            if (p == null) {
                p = new Progression();
                p.setUtilisateur(em.getReference(Utilisateur.class, utilisateurId));
                p.setMicroCours(em.getReference(MicroCours.class, microCoursId));
                p.setStatut(statut);
                em.persist(p);
            } else if (p.getStatut() != StatutProgression.TERMINE) {
                p.setStatut(statut);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public long nbTermines(Long utilisateurId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(pr) FROM Progression pr "
                                    + "WHERE pr.utilisateur.id = :u AND pr.statut = :t", Long.class)
                    .setParameter("u", utilisateurId)
                    .setParameter("t", StatutProgression.TERMINE)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}
