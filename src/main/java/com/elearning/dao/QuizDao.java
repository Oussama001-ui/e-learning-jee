package com.elearning.dao;

import com.elearning.model.Choix;
import com.elearning.model.MicroCours;
import com.elearning.model.Question;
import com.elearning.model.Quiz;
import com.elearning.model.Tentative;
import com.elearning.model.Utilisateur;
import com.elearning.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;

public class QuizDao {

    /** Quiz d'un micro-cours, avec ses questions et leurs choix déjà chargés. */
    public Optional<Quiz> findByMicroCours(Long microCoursId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            Optional<Quiz> quiz = em.createQuery(
                            "SELECT q FROM Quiz q JOIN FETCH q.microCours WHERE q.microCours.id = :m", Quiz.class)
                    .setParameter("m", microCoursId)
                    .setMaxResults(1)
                    .getResultStream()
                    .findFirst();
            // on charge les questions et les choix tant que l'EntityManager est ouvert
            quiz.ifPresent(q -> {
                for (Question question : q.getQuestions()) {
                    question.getChoix().size();
                }
            });
            return quiz;
        } finally {
            em.close();
        }
    }

    /** Ids des micro-cours du parcours qui ont un quiz. */
    public Set<Long> microCoursAvecQuiz(Long parcoursId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return new HashSet<>(em.createQuery(
                            "SELECT q.microCours.id FROM Quiz q WHERE q.microCours.parcours.id = :p", Long.class)
                    .setParameter("p", parcoursId)
                    .getResultList());
        } finally {
            em.close();
        }
    }

    /** Ids des micro-cours du parcours dont le quiz a été réussi par l'étudiant. */
    public Set<Long> microCoursQuizReussi(Long utilisateurId, Long parcoursId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return new HashSet<>(em.createQuery(
                            "SELECT DISTINCT t.quiz.microCours.id FROM Tentative t "
                                    + "WHERE t.utilisateur.id = :u AND t.reussi = true "
                                    + "AND t.quiz.microCours.parcours.id = :p", Long.class)
                    .setParameter("u", utilisateurId)
                    .setParameter("p", parcoursId)
                    .getResultList());
        } finally {
            em.close();
        }
    }

    public void enregistrerTentative(Long utilisateurId, Long quizId, double note, boolean reussi) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Tentative t = new Tentative();
            t.setUtilisateur(em.getReference(Utilisateur.class, utilisateurId));
            t.setQuiz(em.getReference(Quiz.class, quizId));
            t.setNote(note);
            t.setReussi(reussi);
            em.persist(t);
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

    /** Dernières tentatives d'un étudiant à un quiz (la plus récente en premier). */
    public List<Tentative> tentatives(Long utilisateurId, Long quizId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT t FROM Tentative t WHERE t.utilisateur.id = :u AND t.quiz.id = :q "
                                    + "ORDER BY t.datePassage DESC, t.id DESC", Tentative.class)
                    .setParameter("u", utilisateurId)
                    .setParameter("q", quizId)
                    .setMaxResults(5)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public long nbQuizParfaits(Long utilisateurId) {
        EntityManager em = JpaUtil.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(t) FROM Tentative t WHERE t.utilisateur.id = :u AND t.note >= 100",
                            Long.class)
                    .setParameter("u", utilisateurId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    /**
     * Ajoute une question à choix multiples au quiz du micro-cours.
     * Le quiz est créé s'il n'existe pas encore.
     */
    public void ajouterQuestion(Long microCoursId, String enonce, List<String> textes, int indexCorrect) {
        EntityManager em = JpaUtil.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Quiz quiz = em.createQuery("SELECT q FROM Quiz q WHERE q.microCours.id = :m", Quiz.class)
                    .setParameter("m", microCoursId)
                    .setMaxResults(1)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);
            if (quiz == null) {
                MicroCours m = em.find(MicroCours.class, microCoursId);
                quiz = new Quiz();
                quiz.setTitre("Quiz : " + m.getTitre());
                quiz.setMicroCours(m);
                em.persist(quiz);
            }

            Question question = new Question();
            question.setEnonce(enonce);
            question.setQuiz(quiz);
            for (int i = 0; i < textes.size(); i++) {
                Choix c = new Choix();
                c.setTexte(textes.get(i));
                c.setCorrect(i == indexCorrect);
                c.setQuestion(question);
                question.getChoix().add(c);
            }
            em.persist(question);     // les choix sont enregistrés grâce au cascade ALL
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
