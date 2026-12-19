package com.elearning.dao;

import com.elearning.model.Role;
import com.elearning.model.Utilisateur;
import com.elearning.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.util.List;
import java.util.Optional;

public class UtilisateurDao {

    public Optional<Utilisateur> findByEmail(String email) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT u FROM Utilisateur u WHERE LOWER(u.email) = :email", Utilisateur.class)
                    .setParameter("email", email.toLowerCase())
                    .setMaxResults(1)
                    .getResultStream()
                    .findFirst();
        } finally {
            em.close();
        }
    }

    public boolean existsByEmail(String email) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            Long n = em.createQuery(
                            "SELECT COUNT(u) FROM Utilisateur u WHERE LOWER(u.email) = :email", Long.class)
                    .setParameter("email", email.toLowerCase())
                    .getSingleResult();
            return n > 0;
        } finally {
            em.close();
        }
    }

    public List<Utilisateur> findAll() {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery("SELECT u FROM Utilisateur u ORDER BY u.id", Utilisateur.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public void save(Utilisateur u) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(u);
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

    public void update(Utilisateur u) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(u);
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

    public Optional<Utilisateur> findById(Long id) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return Optional.ofNullable(em.find(Utilisateur.class, id));
        } finally {
            em.close();
        }
    }

    public long compterParRole(Role role) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM Utilisateur u WHERE u.role = :r", Long.class)
                    .setParameter("r", role)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}
