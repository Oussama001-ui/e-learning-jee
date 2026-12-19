package com.elearning.util;

import java.util.Set;

/** Petites fonctions d'affichage utilisées par les pages JSP. */
public final class Affichage {

    private static final Set<String> MOTS_IGNORES = Set.of("langage", "les", "le", "la", "l'", "introduction");

    private Affichage() { }

    /** Mot principal d'un titre, affiché sur la couverture d'un parcours ("Langage C : ..." -> "C"). */
    public static String motCle(String titre) {
        if (titre == null || titre.isBlank()) {
            return "?";
        }
        for (String mot : titre.split("[\\s:]+")) {
            if (!mot.isEmpty() && !MOTS_IGNORES.contains(mot.toLowerCase())) {
                return mot;
            }
        }
        return titre.substring(0, 1);
    }
}
