package com.elearning.util;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public final class PasswordUtil {

    private static final int ITERATIONS = 120_000;
    private static final int KEY_BITS = 256;
    private static final SecureRandom RANDOM = new SecureRandom();

    private PasswordUtil() { }

    /** Retourne "iterations:sel:hash" (sel aléatoire différent pour chaque mot de passe). */
    public static String hash(String motDePasse) {
        byte[] sel = new byte[16];
        RANDOM.nextBytes(sel);
        byte[] hash = pbkdf2(motDePasse.toCharArray(), sel, ITERATIONS, KEY_BITS);
        return ITERATIONS + ":" + Base64.getEncoder().encodeToString(sel)
                + ":" + Base64.getEncoder().encodeToString(hash);
    }

    public static boolean verify(String motDePasse, String stocke) {
        try {
            String[] p = stocke.split(":");
            if (p.length != 3) {
                return false;            // valeur factice ou format inconnu
            }
            int iterations = Integer.parseInt(p[0]);
            byte[] sel = Base64.getDecoder().decode(p[1]);
            byte[] attendu = Base64.getDecoder().decode(p[2]);
            byte[] obtenu = pbkdf2(motDePasse.toCharArray(), sel, iterations, attendu.length * 8);
            return MessageDigest.isEqual(attendu, obtenu);   // comparaison à temps constant
        } catch (RuntimeException e) {
            return false;
        }
    }

    private static byte[] pbkdf2(char[] mdp, byte[] sel, int iterations, int bits) {
        try {
            PBEKeySpec spec = new PBEKeySpec(mdp, sel, iterations, bits);
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256")
                    .generateSecret(spec).getEncoded();
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(e);
        }
    }
}