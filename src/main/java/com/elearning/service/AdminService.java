package com.elearning.service;

import com.elearning.dao.InscriptionDao;
import com.elearning.dao.ParcoursDao;
import com.elearning.dao.UtilisateurDao;
import com.elearning.model.Role;
import com.elearning.model.Utilisateur;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AdminService {

    private final UtilisateurDao utilisateurDao = new UtilisateurDao();
    private final ParcoursDao parcoursDao = new ParcoursDao();
    private final InscriptionDao inscriptionDao = new InscriptionDao();

    public List<Utilisateur> utilisateurs() {
        return utilisateurDao.findAll();
    }

    /** Chiffres affichés sur le tableau de bord de l'admin. */
    public Map<String, Long> statistiques() {
        Map<String, Long> stats = new LinkedHashMap<>();
        stats.put("Étudiants", utilisateurDao.compterParRole(Role.ETUDIANT));
        stats.put("Professeurs", utilisateurDao.compterParRole(Role.PROF));
        stats.put("Parcours publiés", parcoursDao.compterPublies());
        stats.put("Inscriptions", inscriptionDao.compter());
        return stats;
    }

    public void modifier(Long adminId, Long utilisateurId, String role, boolean actif)
            throws ServiceException {
        if (adminId.equals(utilisateurId)) {
            throw new ServiceException("Vous ne pouvez pas modifier votre propre compte.");
        }
        Utilisateur u = utilisateurDao.findById(utilisateurId)
                .orElseThrow(() -> new ServiceException("Utilisateur introuvable."));
        try {
            u.setRole(Role.valueOf(role));
        } catch (IllegalArgumentException | NullPointerException e) {
            throw new ServiceException("Rôle invalide.");
        }
        u.setActif(actif);
        utilisateurDao.update(u);
    }
}
