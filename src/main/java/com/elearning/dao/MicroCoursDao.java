package com.elearning.dao;

import com.elearning.model.MicroCours;
import com.elearning.model.Parcours;
import com.elearning.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.util.List;
import java.util.Optional;

public class MicroCoursDao {

    /** Micro-cours avec son parcours (et le prof du parcours) déjà chargés. */
    public Optional<MicroCours> findAvecParcours(Long id) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT m FROM MicroCours m JOIN FETCH m.parcours p JOIN FETCH p.prof "
                                    + "WHERE m.id = :id", MicroCours.class)
                    .setParameter("id", id)
                    .getResultStream()
                    .findFirst();
        } finally {
            em.close();
        }
    }

    public List<MicroCours> findByParcours(Long parcoursId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT m FROM MicroCours m WHERE m.parcours.id = :p ORDER BY m.ordre",
                            MicroCours.class)
                    .setParameter("p", parcoursId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public void ajouter(Long parcoursId, String titre, String contenu, int duree) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Integer max = em.createQuery(
                            "SELECT MAX(m.ordre) FROM MicroCours m WHERE m.parcours.id = :p", Integer.class)
                    .setParameter("p", parcoursId)
                    .getSingleResult();
            MicroCours m = new MicroCours();
            m.setTitre(titre);
            m.setContenu(contenu);
            m.setDureeMinutes(duree);
            m.setOrdre(max == null ? 1 : max + 1);
            m.setParcours(em.getReference(Parcours.class, parcoursId));
            em.persist(m);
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
}
