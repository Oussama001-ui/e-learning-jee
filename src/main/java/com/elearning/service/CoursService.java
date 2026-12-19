package com.elearning.service;

import com.elearning.dao.InscriptionDao;
import com.elearning.dao.MicroCoursDao;
import com.elearning.dao.ProgressionDao;
import com.elearning.dao.QuizDao;
import com.elearning.dto.Badge;
import com.elearning.dto.MonParcours;
import com.elearning.model.MicroCours;
import com.elearning.model.Parcours;
import com.elearning.model.Role;
import com.elearning.model.StatutProgression;
import com.elearning.web.UserSession;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/** Lecture des micro-cours, progression, badges et certificats. */
public class CoursService {

    private final MicroCoursDao microCoursDao = new MicroCoursDao();
    private final ProgressionDao progressionDao = new ProgressionDao();
    private final InscriptionDao inscriptionDao = new InscriptionDao();
    private final QuizDao quizDao = new QuizDao();

    /**
     * Retourne le micro-cours si l'utilisateur a le droit de le voir :
     * étudiant inscrit à un parcours publié, prof du parcours ou admin.
     * Pour un étudiant, le cours passe "EN_COURS" à la première ouverture.
     */
    public MicroCours ouvrir(UserSession user, Long microCoursId) throws ServiceException {
        MicroCours cours = microCoursDao.findAvecParcours(microCoursId)
                .orElseThrow(() -> new ServiceException("Ce micro-cours n'existe pas."));
        Parcours parcours = cours.getParcours();

        if (user.getRole() == Role.ETUDIANT) {
            if (!parcours.isPublie() || !inscriptionDao.existe(user.getId(), parcours.getId())) {
                throw new ServiceException("Inscrivez-vous au parcours pour accéder à ce cours.");
            }
            progressionDao.changerStatut(user.getId(), microCoursId, StatutProgression.EN_COURS);
        } else if (user.getRole() == Role.PROF && !parcours.getProf().getId().equals(user.getId())) {
            throw new ServiceException("Ce cours appartient à un autre professeur.");
        }
        return cours;
    }

    /** Un cours avec quiz n'est terminé qu'après avoir réussi le quiz. */
    public void terminer(UserSession user, Long microCoursId) throws ServiceException {
        MicroCours cours = ouvrir(user, microCoursId);
        if (user.getRole() != Role.ETUDIANT) {
            throw new ServiceException("Seuls les étudiants ont une progression.");
        }
        Long parcoursId = cours.getParcours().getId();
        if (quizDao.microCoursAvecQuiz(parcoursId).contains(microCoursId)
                && !quizDao.microCoursQuizReussi(user.getId(), parcoursId).contains(microCoursId)) {
            throw new ServiceException("Réussissez d'abord le quiz de ce cours.");
        }
        progressionDao.changerStatut(user.getId(), microCoursId, StatutProgression.TERMINE);
    }

    public List<MicroCours> coursDuParcours(Long parcoursId) {
        return microCoursDao.findByParcours(parcoursId);
    }

    public Map<Long, StatutProgression> statuts(Long utilisateurId, Long parcoursId) {
        return progressionDao.statutsParcours(utilisateurId, parcoursId);
    }

    /** Progression de l'étudiant dans un parcours, ou vide s'il n'y est pas inscrit. */
    public Optional<MonParcours> progression(Long utilisateurId, Long parcoursId) {
        for (MonParcours mp : inscriptionDao.findMesParcours(utilisateurId)) {
            if (mp.getId().equals(parcoursId)) {
                return Optional.of(mp);
            }
        }
        return Optional.empty();
    }

    /** Le certificat est disponible quand tous les micro-cours du parcours sont terminés. */
    public boolean certificatDisponible(Long utilisateurId, Long parcoursId) {
        return progression(utilisateurId, parcoursId)
                .map(mp -> mp.getNbMicroCours() > 0 && mp.getPourcentage() == 100)
                .orElse(false);
    }

    public List<Badge> badges(Long utilisateurId) {
        long termines = progressionDao.nbTermines(utilisateurId);
        long quizParfaits = quizDao.nbQuizParfaits(utilisateurId);
        long parcoursFinis = 0;
        for (MonParcours mp : inscriptionDao.findMesParcours(utilisateurId)) {
            if (mp.getNbMicroCours() > 0 && mp.getPourcentage() == 100) {
                parcoursFinis++;
            }
        }

        List<Badge> badges = new ArrayList<>();
        badges.add(new Badge("Premier pas", "Terminer un premier micro-cours", termines >= 1));
        badges.add(new Badge("Assidu", "Terminer 5 micro-cours", termines >= 5));
        badges.add(new Badge("Sans faute", "Obtenir 100 % à un quiz", quizParfaits >= 1));
        badges.add(new Badge("Diplômé", "Terminer un parcours complet", parcoursFinis >= 1));
        return badges;
    }
}
