package com.elearning.service;

import com.elearning.dao.QuizDao;
import com.elearning.model.Choix;
import com.elearning.model.Question;
import com.elearning.model.Quiz;
import com.elearning.model.Tentative;

import java.util.List;
import java.util.Map;
import java.util.Optional;

public class QuizService {

    private final QuizDao quizDao = new QuizDao();

    public Optional<Quiz> quizDuCours(Long microCoursId) {
        return quizDao.findByMicroCours(microCoursId);
    }

    public List<Tentative> tentatives(Long utilisateurId, Long quizId) {
        return quizDao.tentatives(utilisateurId, quizId);
    }

    /**
     * Corrige le quiz. reponses : id de la question -> id du choix coché.
     * Retourne la note sur 100 et enregistre la tentative.
     */
    public double corriger(Long utilisateurId, Quiz quiz, Map<Long, Long> reponses) {
        int total = 0;
        int obtenus = 0;
        for (Question q : quiz.getQuestions()) {
            total += q.getPoints();
            Long choixCoche = reponses.get(q.getId());
            for (Choix c : q.getChoix()) {
                if (c.isCorrect() && c.getId().equals(choixCoche)) {
                    obtenus += q.getPoints();
                }
            }
        }
        double note = (total == 0) ? 0 : Math.round(10000.0 * obtenus / total) / 100.0;
        boolean reussi = note >= quiz.getNoteReussite();
        quizDao.enregistrerTentative(utilisateurId, quiz.getId(), note, reussi);
        return note;
    }
}
