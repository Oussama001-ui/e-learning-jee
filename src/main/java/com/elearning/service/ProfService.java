package com.elearning.service;

import com.elearning.dao.MicroCoursDao;
import com.elearning.dao.ParcoursDao;
import com.elearning.dao.QuizDao;
import com.elearning.dto.ParcoursProf;
import com.elearning.model.MicroCours;
import com.elearning.model.Niveau;
import com.elearning.model.Parcours;
import com.elearning.model.Role;
import com.elearning.web.UserSession;
import com.elearning.websocket.NotificationEndpoint;

import java.util.ArrayList;
import java.util.List;

/** Actions du professeur sur ses parcours. */
public class ProfService {

    private final ParcoursDao parcoursDao = new ParcoursDao();
    private final MicroCoursDao microCoursDao = new MicroCoursDao();
    private final QuizDao quizDao = new QuizDao();

    public List<ParcoursProf> mesParcours(Long profId) {
        return parcoursDao.findPourProf(profId);
    }

    public List<ParcoursProf> tousLesParcours() {
        return parcoursDao.findPourProf(null);
    }

    /** Parcours que l'utilisateur a le droit de gérer (le sien, ou n'importe lequel pour l'admin). */
    public Parcours parcoursAGerer(UserSession user, Long parcoursId) throws ServiceException {
        Parcours p = parcoursDao.findAvecDetails(parcoursId)
                .orElseThrow(() -> new ServiceException("Ce parcours n'existe pas."));
        if (user.getRole() != Role.ADMIN && !p.getProf().getId().equals(user.getId())) {
            throw new ServiceException("Ce parcours appartient à un autre professeur.");
        }
        return p;
    }

    public Long creerParcours(Long profId, String titre, String description, String niveau)
            throws ServiceException {
        titre = titre == null ? "" : titre.trim();
        description = description == null ? "" : description.trim();
        if (titre.isEmpty() || titre.length() > 150) {
            throw new ServiceException("Le titre est obligatoire (150 caractères maximum).");
        }
        Niveau n;
        try {
            n = Niveau.valueOf(niveau);
        } catch (IllegalArgumentException | NullPointerException e) {
            throw new ServiceException("Niveau invalide.");
        }
        return parcoursDao.creer(profId, titre, description, n);
    }

    public void ajouterMicroCours(UserSession user, Long parcoursId, String titre, String contenu,
                                  String duree) throws ServiceException {
        parcoursAGerer(user, parcoursId);
        titre = titre == null ? "" : titre.trim();
        if (titre.isEmpty()) {
            throw new ServiceException("Le titre du micro-cours est obligatoire.");
        }
        int minutes;
        try {
            minutes = Integer.parseInt(duree);
        } catch (NumberFormatException e) {
            minutes = 0;
        }
        if (minutes < 1 || minutes > 60) {
            throw new ServiceException("La durée doit être entre 1 et 60 minutes.");
        }
        microCoursDao.ajouter(parcoursId, titre, contenu, minutes);
    }

    public void ajouterQuestion(UserSession user, Long microCoursId, String enonce,
                                String[] choix, String correct) throws ServiceException {
        MicroCours m = microCoursDao.findAvecParcours(microCoursId)
                .orElseThrow(() -> new ServiceException("Ce micro-cours n'existe pas."));
        parcoursAGerer(user, m.getParcours().getId());

        if (enonce == null || enonce.isBlank()) {
            throw new ServiceException("L'énoncé de la question est obligatoire.");
        }
        List<String> textes = new ArrayList<>();
        if (choix != null) {
            for (String c : choix) {
                if (c != null && !c.isBlank()) {
                    textes.add(c.trim());
                }
            }
        }
        if (textes.size() < 2) {
            throw new ServiceException("Il faut au moins deux réponses.");
        }
        int indexCorrect;
        try {
            indexCorrect = Integer.parseInt(correct);
        } catch (NumberFormatException e) {
            indexCorrect = -1;
        }
        if (indexCorrect < 0 || indexCorrect >= textes.size()) {
            throw new ServiceException("Choisissez la bonne réponse.");
        }
        quizDao.ajouterQuestion(microCoursId, enonce.trim(), textes, indexCorrect);
    }

    public void changerPublication(UserSession user, Long parcoursId, boolean publier)
            throws ServiceException {
        Parcours p = parcoursAGerer(user, parcoursId);
        if (publier && p.getMicroCours().isEmpty()) {
            throw new ServiceException("Ajoutez au moins un micro-cours avant de publier.");
        }
        parcoursDao.changerPublication(parcoursId, publier);
        if (publier && !p.isPublie()) {
            NotificationEndpoint.envoyerATous("Nouveau parcours publié : " + p.getTitre());
        }
    }
}
