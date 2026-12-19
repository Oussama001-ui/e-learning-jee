# Learn with us
Plateforme e-learning (projet e-learning-jakartaee).

E-learning en micro-cours : parcours, quiz, badges, progression, certificats (Jakarta EE, JSP, JPA, WebSocket)

## Fonctionnalités

**Étudiant**
- inscription / connexion / déconnexion
- catalogue des parcours avec recherche par mot-clé et filtre par niveau
- inscription à un parcours, lecture des micro-cours (précédent / suivant)
- progression par micro-cours (à faire, en cours, terminé) et pourcentage par parcours
- quiz à choix multiples avec correction et historique des tentatives
  (un cours avec quiz ne peut être terminé qu'après avoir réussi le quiz)
- badges : Premier pas, Assidu, Sans faute, Diplômé
- certificat imprimable quand un parcours est terminé à 100 %

Parcours de démonstration : Java, Jakarta EE, JPA, SQL, WebSocket, **Langage C**, **JavaScript**,
**HTML/CSS** et **Réseaux** (pour ces 4 derniers, chaque micro-cours a un quiz de 15 questions).

**Professeur**
- tableau de bord avec ses parcours (nombre de micro-cours et d'inscrits)
- création d'un parcours (en brouillon), ajout de micro-cours et de questions de quiz
- publication / retrait du catalogue

**Administrateur**
- statistiques (étudiants, professeurs, parcours publiés, inscriptions)
- liste de tous les parcours
- gestion des comptes : changer le rôle, activer / désactiver

**Temps réel** : quand un parcours est publié, une notification apparaît chez tous les
utilisateurs connectés (WebSocket `/ws/notifications`).

## Technologies
Java 17, Jakarta EE 10 (Servlets, JSP + JSTL, JPA, WebSocket), MySQL 8, Maven.

## Lancer le projet

1. Créer la base et les données de démonstration :
   ```
   mysql -u root -p < sql/schema.sql
   mysql -u root -p < sql/donnees_demo.sql
   ```
2. Compiler :
   - GlassFish / Payara : `mvn package`
   - Tomcat 10.1 (ajoute Hibernate et la JSTL dans le WAR) : `mvn package -Ptomcat`
3. Déployer `target/e-learning.war` puis ouvrir http://localhost:8080/e-learning/

La connexion à MySQL se règle dans `src/main/resources/META-INF/persistence.xml`
(utilisateur `elearning` / mot de passe `elearning` par défaut).

## Comptes de démonstration
Mot de passe pour tous : `Password123`

| Rôle     | E-mail                  |
|----------|-------------------------|
| Admin    | admin@elearning.ma      |
| Prof     | prof@elearning.ma       |
| Prof     | prof2@elearning.ma      |
| Étudiant | etudiant@elearning.ma   |
| Étudiant | etudiant2@elearning.ma  |
