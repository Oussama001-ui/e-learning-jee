package com.elearning.service;

import com.elearning.dao.UtilisateurDao;
import com.elearning.model.Role;
import com.elearning.model.Utilisateur;
import com.elearning.util.PasswordUtil;
import jakarta.persistence.PersistenceException;

import java.util.Optional;
import java.util.regex.Pattern;

public class AuthService {

    private static final Pattern EMAIL = Pattern.compile("^[\\w.+-]+@[\\w-]+(\\.[\\w-]+)+$");

    private final UtilisateurDao dao = new UtilisateurDao();

    /** Retourne l'utilisateur si e-mail + mot de passe sont corrects et le compte est actif. */
    public Optional<Utilisateur> authentifier(String email, String motDePasse) {
        if (email == null || email.isBlank() || motDePasse == null) {
            return Optional.empty();
        }
        return dao.findByEmail(email.trim())
                .filter(Utilisateur::isActif)
                .filter(u -> PasswordUtil.verify(motDePasse, u.getMotDePasse()));
    }

    public Utilisateur inscrire(String nom, String prenom, String email,
                                String motDePasse, String confirmation) throws ServiceException {
        nom = nettoyer(nom);
        prenom = nettoyer(prenom);
        email = nettoyer(email).toLowerCase();

        if (nom.isEmpty() || prenom.isEmpty()) {
            throw new ServiceException("Le nom et le prénom sont obligatoires.");
        }
        if (nom.length() > 60 || prenom.length() > 60) {
            throw new ServiceException("Le nom et le prénom ne doivent pas dépasser 60 caractères.");
        }
        if (email.length() > 120 || !EMAIL.matcher(email).matches()) {
            throw new ServiceException("Adresse e-mail invalide.");
        }
        if (motDePasse == null || motDePasse.length() < 8) {
            throw new ServiceException("Le mot de passe doit contenir au moins 8 caractères.");
        }
        if (!motDePasse.equals(confirmation)) {
            throw new ServiceException("Les mots de passe ne correspondent pas.");
        }
        if (dao.existsByEmail(email)) {
            throw new ServiceException("Cette adresse e-mail est déjà utilisée.");
        }

        Utilisateur u = new Utilisateur();
        u.setNom(nom);
        u.setPrenom(prenom);
        u.setEmail(email);
        u.setMotDePasse(PasswordUtil.hash(motDePasse));
        u.setRole(Role.ETUDIANT);          // toujours ETUDIANT : le rôle ne vient jamais du formulaire
        try {
            dao.save(u);
        } catch (PersistenceException e) {
            throw new ServiceException("Impossible de créer le compte (e-mail déjà utilisé ?).");
        }
        return u;
    }

    private static String nettoyer(String s) {
        return s == null ? "" : s.trim();
    }
}