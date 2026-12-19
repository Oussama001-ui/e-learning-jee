package com.elearning.dao;

import com.elearning.dto.ParcoursProf;
import com.elearning.dto.ParcoursResume;
import com.elearning.model.Niveau;
import com.elearning.model.Parcours;
import com.elearning.model.Utilisateur;
import com.elearning.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

import java.util.List;
import java.util.Optional;

public class ParcoursDao {

    /** Catalogue des parcours publiés, avec recherche et filtre facultatifs (équivalent de la requête Q2/Q3). */
    public List<ParcoursResume> findCatalogue(String motCle, Niveau niveau) {
        boolean avecMotCle = motCle != null && !motCle.isBlank();

        StringBuilder jpql = new StringBuilder(
                "SELECT new com.elearning.dto.ParcoursResume("
                        + "p.id, p.titre, p.description, p.niveau, CONCAT(u.prenom, ' ', u.nom), "
                        + "COUNT(m.id), COALESCE(SUM(m.dureeMinutes), 0L)) "
                        + "FROM Parcours p JOIN p.prof u LEFT JOIN p.microCours m "
                        + "WHERE p.publie = true");
        if (avecMotCle) {
            jpql.append(" AND (LOWER(p.titre) LIKE :q OR LOWER(p.description) LIKE :q)");
        }
        if (niveau != null) {
            jpql.append(" AND p.niveau = :niveau");
        }
        jpql.append(" GROUP BY p.id, p.titre, p.description, p.niveau, u.prenom, u.nom"
                + " ORDER BY p.titre");

        EntityManager em = JpaUtil.createEntityManager();
        try {
            TypedQuery<ParcoursResume> query = em.createQuery(jpql.toString(), ParcoursResume.class);
            if (avecMotCle) {
                query.setParameter("q", "%" + motCle.trim().toLowerCase() + "%");
            }
            if (niveau != null) {
                query.setParameter("niveau", niveau);
            }
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    /** Parcours publié avec son professeur et ses micro-cours déjà chargés (JOIN FETCH). */
    public Optional<Parcours> findPublieAvecDetails(Long id) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT p FROM Parcours p JOIN FETCH p.prof LEFT JOIN FETCH p.microCours "
                                    + "WHERE p.id = :id AND p.publie = true", Parcours.class)
                    .setParameter("id", id)
                    .getResultStream()
                    .findFirst();
        } finally {
            em.close();
        }
    }

    public boolean existePublie(Long id) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            Long n = em.createQuery(
                            "SELECT COUNT(p) FROM Parcours p WHERE p.id = :id AND p.publie = true", Long.class)
                    .setParameter("id", id)
                    .getSingleResult();
            return n > 0;
        } finally {
            em.close();
        }
    }

    /** Parcours d'un professeur (profId = null : tous les parcours, pour l'admin). */
    public List<ParcoursProf> findPourProf(Long profId) {
        String jpql = "SELECT new com.elearning.dto.ParcoursProf("
                + "p.id, p.titre, p.niveau, p.publie, CONCAT(u.prenom, ' ', u.nom), "
                + "COUNT(DISTINCT m.id), COUNT(DISTINCT i.id)) "
                + "FROM Parcours p JOIN p.prof u LEFT JOIN p.microCours m "
                + "LEFT JOIN Inscription i ON i.parcours = p "
                + (profId != null ? "WHERE u.id = :prof " : "")
                + "GROUP BY p.id, p.titre, p.niveau, p.publie, u.prenom, u.nom "
                + "ORDER BY p.dateCreation DESC";
        EntityManager em = JpaUtil.createEntityManager();
        try {
            TypedQuery<ParcoursProf> query = em.createQuery(jpql, ParcoursProf.class);
            if (profId != null) {
                query.setParameter("prof", profId);
            }
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    /** Parcours (publié ou non) avec son prof et ses micro-cours, pour la page de gestion. */
    public Optional<Parcours> findAvecDetails(Long id) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT p FROM Parcours p JOIN FETCH p.prof LEFT JOIN FETCH p.microCours "
                                    + "WHERE p.id = :id", Parcours.class)
                    .setParameter("id", id)
                    .getResultStream()
                    .findFirst();
        } finally {
            em.close();
        }
    }

    public Long creer(Long profId, String titre, String description, Niveau niveau) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Parcours p = new Parcours();
            p.setTitre(titre);
            p.setDescription(description);
            p.setNiveau(niveau);
            p.setPublie(false);
            p.setProf(em.getReference(Utilisateur.class, profId));
            em.persist(p);
            tx.commit();
            return p.getId();
        } catch (RuntimeException e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void changerPublication(Long id, boolean publie) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Parcours p = em.find(Parcours.class, id);
            if (p != null) {
                p.setPublie(publie);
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

    public long compterPublies() {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery("SELECT COUNT(p) FROM Parcours p WHERE p.publie = true", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}
