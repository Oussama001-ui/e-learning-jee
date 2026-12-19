package com.elearning.dao;

import com.elearning.dto.MonParcours;
import com.elearning.model.Inscription;
import com.elearning.model.Parcours;
import com.elearning.model.StatutProgression;
import com.elearning.model.Utilisateur;
import com.elearning.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class InscriptionDao {

    public boolean existe(Long utilisateurId, Long parcoursId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            Long n = em.createQuery(
                            "SELECT COUNT(i) FROM Inscription i "
                                    + "WHERE i.utilisateur.id = :u AND i.parcours.id = :p", Long.class)
                    .setParameter("u", utilisateurId)
                    .setParameter("p", parcoursId)
                    .getSingleResult();
            return n > 0;
        } finally {
            em.close();
        }
    }

    public Set<Long> idsParcoursDe(Long utilisateurId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            List<Long> ids = em.createQuery(
                            "SELECT i.parcours.id FROM Inscription i WHERE i.utilisateur.id = :u", Long.class)
                    .setParameter("u", utilisateurId)
                    .getResultList();
            return new HashSet<>(ids);
        } finally {
            em.close();
        }
    }

    public void enregistrer(Long utilisateurId, Long parcoursId) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Inscription inscription = new Inscription();
            // getReference : crée une référence par id sans faire de SELECT
            inscription.setUtilisateur(em.getReference(Utilisateur.class, utilisateurId));
            inscription.setParcours(em.getReference(Parcours.class, parcoursId));
            em.persist(inscription);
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

    /** Parcours d'un étudiant avec le nombre de micro-cours terminés (F12, F13). */
    public List<MonParcours> findMesParcours(Long utilisateurId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT new com.elearning.dto.MonParcours("
                                    + "p.id, p.titre, p.niveau, COUNT(DISTINCT m.id), COUNT(DISTINCT pr.id)) "
                                    + "FROM Inscription i JOIN i.parcours p "
                                    + "LEFT JOIN p.microCours m "
                                    + "LEFT JOIN Progression pr ON pr.microCours = m "
                                    + "     AND pr.utilisateur.id = :u AND pr.statut = :termine "
                                    + "WHERE i.utilisateur.id = :u "
                                    + "GROUP BY p.id, p.titre, p.niveau "
                                    + "ORDER BY p.titre", MonParcours.class)
                    .setParameter("u", utilisateurId)
                    .setParameter("termine", StatutProgression.TERMINE)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public long compter() {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery("SELECT COUNT(i) FROM Inscription i", Long.class).getSingleResult();
        } finally {
            em.close();
        }
    }
}
