package com.elearning.service;

import com.elearning.dao.InscriptionDao;
import com.elearning.dao.ParcoursDao;
import com.elearning.dto.MonParcours;
import com.elearning.dto.ParcoursResume;
import com.elearning.model.Niveau;
import com.elearning.model.Parcours;
import com.elearning.model.Role;
import jakarta.persistence.PersistenceException;

import java.util.List;
import java.util.Optional;
import java.util.Set;

public class ParcoursService {

    private final ParcoursDao parcoursDao = new ParcoursDao();
    private final InscriptionDao inscriptionDao = new InscriptionDao();

    public List<ParcoursResume> catalogue(String motCle, Niveau niveau) {
        return parcoursDao.findCatalogue(motCle, niveau);
    }

    public Optional<Parcours> detail(Long id) {
        return parcoursDao.findPublieAvecDetails(id);
    }

    public Set<Long> idsParcoursInscrits(Long utilisateurId) {
        return inscriptionDao.idsParcoursDe(utilisateurId);
    }

    public boolean estInscrit(Long utilisateurId, Long parcoursId) {
        return inscriptionDao.existe(utilisateurId, parcoursId);
    }

    public List<MonParcours> mesParcours(Long utilisateurId) {
        return inscriptionDao.findMesParcours(utilisateurId);
    }

    /** Règles : seul un étudiant s'inscrit, à un parcours publié, une seule fois (RG2, RG3). */
    public void sInscrire(Long utilisateurId, Role role, Long parcoursId) throws ServiceException {
        if (role != Role.ETUDIANT) {
            throw new ServiceException("Seuls les étudiants peuvent s'inscrire à un parcours.");
        }
        if (parcoursId == null || !parcoursDao.existePublie(parcoursId)) {
            throw new ServiceException("Ce parcours n'existe pas ou n'est pas publié.");
        }
        if (inscriptionDao.existe(utilisateurId, parcoursId)) {
            throw new ServiceException("Vous êtes déjà inscrit à ce parcours.");
        }
        try {
            inscriptionDao.enregistrer(utilisateurId, parcoursId);
        } catch (PersistenceException e) {
            // cas rare : deux clics simultanés, la contrainte UNIQUE de MySQL protège quand même
            throw new ServiceException("Vous êtes déjà inscrit à ce parcours.");
        }
    }
}