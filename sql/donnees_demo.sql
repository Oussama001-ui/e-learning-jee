-- Données de démonstration. Tous les comptes ont le mot de passe : Password123
USE elearning;
SET NAMES utf8mb4;

INSERT INTO utilisateur (id, nom, prenom, email, mot_de_passe, role) VALUES
(1, 'Admin',   'Sara',    'admin@elearning.ma',     '120000:QVpHGA+2aYQJ7g8P4Vs29w==:Evh6HHHzxWbukcCUPKiM3z+PosJJZrNb4Pp4/YQu45U=', 'ADMIN'),
(2, 'Benali',  'Karim',   'prof@elearning.ma',      '120000:QVpHGA+2aYQJ7g8P4Vs29w==:Evh6HHHzxWbukcCUPKiM3z+PosJJZrNb4Pp4/YQu45U=', 'PROF'),
(3, 'Idrissi', 'Nadia',   'prof2@elearning.ma',     '120000:QVpHGA+2aYQJ7g8P4Vs29w==:Evh6HHHzxWbukcCUPKiM3z+PosJJZrNb4Pp4/YQu45U=', 'PROF'),
(4, 'Alaoui',  'Yassine', 'etudiant@elearning.ma',  '120000:QVpHGA+2aYQJ7g8P4Vs29w==:Evh6HHHzxWbukcCUPKiM3z+PosJJZrNb4Pp4/YQu45U=', 'ETUDIANT'),
(5, 'Tazi',    'Imane',   'etudiant2@elearning.ma', '120000:QVpHGA+2aYQJ7g8P4Vs29w==:Evh6HHHzxWbukcCUPKiM3z+PosJJZrNb4Pp4/YQu45U=', 'ETUDIANT');

INSERT INTO parcours (id, titre, description, niveau, publie, id_prof) VALUES
(1, 'Java pour débutants', 'Les bases du langage Java : variables, conditions, boucles, classes et objets.', 'DEBUTANT', TRUE, 2),
(2, 'Jakarta EE : servlets et JSP', 'Construire une application web avec des servlets, des pages JSP, des filtres et des sessions.', 'INTERMEDIAIRE', TRUE, 2),
(3, 'JPA et Hibernate', 'Mapper ses entités, écrire des requêtes JPQL et gérer les relations entre tables.', 'AVANCE', TRUE, 3),
(4, 'SQL et MySQL', 'Créer des tables, écrire des requêtes SELECT et des jointures.', 'DEBUTANT', TRUE, 3),
(5, 'WebSocket en temps réel', 'Communication en temps réel entre le serveur et le navigateur.', 'AVANCE', FALSE, 2);

INSERT INTO micro_cours (id, titre, contenu, ordre, duree_minutes, id_parcours) VALUES
(1, 'Installer le JDK', 'Pour programmer en Java il faut installer le JDK (Java Development Kit).\nTéléchargez la version 17 puis vérifiez l''installation avec la commande : java -version', 1, 5, 1),
(2, 'Variables et types', 'Une variable a un type et un nom. Exemples :\nint age = 20;\ndouble prix = 9.99;\nString nom = "Yassine";\nboolean actif = true;', 2, 7, 1),
(3, 'Conditions et boucles', 'Le if permet de tester une condition :\nif (age >= 18) { ... } else { ... }\n\nLa boucle for répète des instructions :\nfor (int i = 0; i < 10; i++) { ... }', 3, 8, 1),
(4, 'Classes et objets', 'Une classe est un modèle. Un objet est une instance de cette classe, créée avec new.\nExemple : Etudiant e = new Etudiant("Yassine");', 4, 10, 1),
(5, 'Le cycle de vie d''une servlet', 'Le conteneur crée la servlet, appelle init() une seule fois, puis service() (doGet / doPost) à chaque requête et enfin destroy().', 1, 6, 2),
(6, 'JSP et Expression Language', 'Une JSP est une page HTML qui peut afficher des données avec l''EL : ${utilisateur.nom}.\nLa JSTL ajoute des balises comme <c:forEach> et <c:if>.', 2, 8, 2),
(7, 'Sessions et filtres', 'La session garde des informations entre deux requêtes (par exemple l''utilisateur connecté).\nUn filtre s''exécute avant les servlets : pratique pour vérifier la connexion.', 3, 9, 2),
(8, 'Entités et annotations', 'Une entité JPA est une classe annotée avec @Entity. Chaque objet correspond à une ligne de la table.', 1, 7, 3),
(9, 'Relations @OneToMany', '@OneToMany et @ManyToOne permettent de relier deux entités, par exemple un parcours et ses micro-cours.', 2, 10, 3),
(10, 'Requêtes JPQL', 'JPQL ressemble au SQL mais travaille sur les entités : SELECT p FROM Parcours p WHERE p.publie = true', 3, 9, 3),
(11, 'SELECT et WHERE', 'SELECT nom, prenom FROM utilisateur WHERE role = ''ETUDIANT'';', 1, 5, 4),
(12, 'Les jointures', 'INNER JOIN relie deux tables avec une condition :\nSELECT p.titre, u.nom FROM parcours p JOIN utilisateur u ON p.id_prof = u.id;', 2, 8, 4),
(13, 'Introduction', 'Présentation de l''API WebSocket de Jakarta EE.', 1, 5, 5);

INSERT INTO quiz (id, titre, note_reussite, id_micro_cours) VALUES
(1, 'Quiz : variables et types', 70, 2),
(2, 'Quiz : classes et objets', 70, 4),
(3, 'Quiz : servlets', 70, 5),
(4, 'Quiz : jointures', 70, 12);

INSERT INTO question (id, enonce, id_quiz) VALUES
(1, 'Quel type utiliser pour stocker un nombre entier ?', 1),
(2, 'Quel type utiliser pour du texte ?', 1),
(3, 'Quelle valeur peut prendre un boolean ?', 1),
(4, 'Quel mot-clé permet de créer un objet ?', 2),
(5, 'Une classe est...', 2),
(6, 'Quelle méthode est appelée pour une requête GET ?', 3),
(7, 'Combien de fois init() est-elle appelée ?', 3),
(8, 'Quel mot-clé relie deux tables en SQL ?', 4);

INSERT INTO choix (texte, correct, id_question) VALUES
('int', TRUE, 1), ('String', FALSE, 1), ('boolean', FALSE, 1),
('char', FALSE, 2), ('String', TRUE, 2), ('double', FALSE, 2),
('true ou false', TRUE, 3), ('0 à 9', FALSE, 3), ('n''importe quel texte', FALSE, 3),
('new', TRUE, 4), ('class', FALSE, 4), ('this', FALSE, 4),
('un modèle pour créer des objets', TRUE, 5), ('une variable', FALSE, 5), ('une boucle', FALSE, 5),
('doGet()', TRUE, 6), ('doPost()', FALSE, 6), ('init()', FALSE, 6),
('Une seule fois', TRUE, 7), ('À chaque requête', FALSE, 7), ('Jamais', FALSE, 7),
('JOIN', TRUE, 8), ('GROUP BY', FALSE, 8), ('ORDER BY', FALSE, 8);

-- Yassine suit deux parcours, Imane a terminé "SQL et MySQL"
INSERT INTO inscription (id_utilisateur, id_parcours) VALUES (4, 1), (4, 2), (5, 4), (5, 1);

INSERT INTO progression (id_utilisateur, id_micro_cours, statut) VALUES
(4, 1, 'TERMINE'), (4, 2, 'TERMINE'), (4, 3, 'EN_COURS'), (4, 5, 'TERMINE'),
(5, 11, 'TERMINE'), (5, 12, 'TERMINE'), (5, 1, 'TERMINE');

INSERT INTO tentative (note, reussi, id_utilisateur, id_quiz) VALUES
(66.67, FALSE, 4, 1), (100, TRUE, 4, 1), (100, TRUE, 4, 3), (100, TRUE, 5, 4);

-- ===================================================================
-- Parcours C, JavaScript, HTML/CSS et Réseaux : chaque micro-cours a un quiz de 15 questions
-- ===================================================================

INSERT INTO parcours (titre, description, niveau, publie, id_prof) VALUES ('Langage C : les fondamentaux', 'Apprendre la programmation en C : compilation, variables, conditions, boucles, pointeurs et tableaux.', 'DEBUTANT', TRUE, 3);
SET @parcours = LAST_INSERT_ID();

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Premier programme en C', 'Un programme C commence toujours par la fonction main.\n\n#include <stdio.h>\n\nint main(void) {\n    printf("Bonjour !\\n");\n    return 0;\n}\n\n- #include <stdio.h> importe la bibliothèque d''entrées/sorties (printf, scanf).\n- printf affiche du texte, \\n fait un retour à la ligne.\n- return 0 indique que le programme s''est bien terminé.\n\nPour compiler avec gcc :\ngcc bonjour.c -o bonjour\n./bonjour\n\nLe C est un langage compilé : le compilateur transforme le code source en un fichier exécutable.', 1, 8, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Premier programme en C', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle fonction est le point d''entrée d''un programme C ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('main', TRUE, @q), ('start', FALSE, @q), ('init', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle bibliothèque contient printf ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('string.h', FALSE, @q), ('stdio.h', TRUE, @q), ('stdlib.h', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel caractère termine une instruction en C ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Le point .', FALSE, @q), ('Les deux-points :', FALSE, @q), ('Le point-virgule ;', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que fait \\n dans printf ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Un retour à la ligne', TRUE, @q), ('Une tabulation', FALSE, @q), ('Efface l''écran', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle commande compile un fichier C avec gcc ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('python prog.c', FALSE, @q), ('gcc prog.c -o prog', TRUE, @q), ('javac prog.c', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Le C est un langage...', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('interprété uniquement', FALSE, @q), ('de balisage', FALSE, @q), ('compilé', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que signifie return 0 à la fin de main ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Le programme s''est bien terminé', TRUE, @q), ('Le programme a planté', FALSE, @q), ('Recommencer le programme', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment écrire un commentaire sur une ligne ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<!-- commentaire -->', FALSE, @q), ('// commentaire', TRUE, @q), ('# commentaire', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment écrire un commentaire sur plusieurs lignes ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('{ commentaire }', FALSE, @q), ('-- commentaire --', FALSE, @q), ('/* commentaire */', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle directive sert à inclure une bibliothèque ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('#include', TRUE, @q), ('import', FALSE, @q), ('using', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle est l''extension d''un fichier source C ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('.cs', FALSE, @q), ('.c', TRUE, @q), ('.java', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Le C est sensible à la casse : main et Main sont...', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('identiques', FALSE, @q), ('interdits', FALSE, @q), ('différents', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Qui a créé le langage C ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Dennis Ritchie', TRUE, @q), ('James Gosling', FALSE, @q), ('Guido van Rossum', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel spécificateur affiche un entier avec printf ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('%f', FALSE, @q), ('%d', TRUE, @q), ('%s', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle fonction lit une valeur au clavier ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('printf', FALSE, @q), ('puts', FALSE, @q), ('scanf', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Variables, conditions et boucles', 'Une variable a un type :\nint age = 20;        // entier\nfloat moyenne = 12.5; // réel\nchar lettre = ''A'';    // caractère\n\nCondition :\nif (age >= 18) {\n    printf("Majeur\\n");\n} else {\n    printf("Mineur\\n");\n}\n\nBoucles :\nfor (int i = 0; i < 5; i++) { ... }\nwhile (x > 0) { x--; }\ndo { ... } while (condition);\n\nLe switch permet de tester plusieurs valeurs d''une même variable.', 2, 10, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Variables, conditions et boucles', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type stocke un nombre entier ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('int', TRUE, @q), ('float', FALSE, @q), ('char', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type stocke un seul caractère ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('int', FALSE, @q), ('char', TRUE, @q), ('string', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type stocke un nombre à virgule ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('int', FALSE, @q), ('char', FALSE, @q), ('float', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel opérateur teste l''égalité ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('==', TRUE, @q), ('=', FALSE, @q), ('!=', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que vaut 7 % 3 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('2.33', FALSE, @q), ('1', TRUE, @q), ('2', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que vaut 7 / 2 avec deux int ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('3.5', FALSE, @q), ('4', FALSE, @q), ('3', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel opérateur signifie ET logique ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('&&', TRUE, @q), ('||', FALSE, @q), ('!', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel opérateur signifie OU logique ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('%', FALSE, @q), ('||', TRUE, @q), ('&&', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Combien de fois s''exécute for (i = 0; i < 5; i++) ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('4 fois', FALSE, @q), ('6 fois', FALSE, @q), ('5 fois', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle boucle s''exécute au moins une fois ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('do ... while', TRUE, @q), ('while', FALSE, @q), ('for', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que fait i++ ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Multiplie i par 2', FALSE, @q), ('Ajoute 1 à i', TRUE, @q), ('Retire 1 à i', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel mot-clé sort immédiatement d''une boucle ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('continue', FALSE, @q), ('exit', FALSE, @q), ('break', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel mot-clé passe directement au tour suivant ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('continue', TRUE, @q), ('break', FALSE, @q), ('return', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Dans un switch, quel mot-clé traite les autres cas ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('other', FALSE, @q), ('default', TRUE, @q), ('else', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel spécificateur printf affiche un float ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('%d', FALSE, @q), ('%c', FALSE, @q), ('%f', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Pointeurs et tableaux', 'Un tableau regroupe plusieurs valeurs du même type :\nint notes[3] = {12, 15, 9};\nnotes[0] vaut 12 (les indices commencent à 0).\n\nUn pointeur contient l''adresse d''une variable :\nint x = 10;\nint *p = &x;   // p contient l''adresse de x\n*p = 20;       // modifie x à travers le pointeur\n\n- & donne l''adresse d''une variable\n- * donne la valeur pointée\n\nAllocation dynamique :\nint *t = malloc(10 * sizeof(int));\n...\nfree(t);\n\nUne chaîne de caractères est un tableau de char terminé par ''\\0''.', 3, 12, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Pointeurs et tableaux', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est l''indice du premier élément d''un tableau ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('0', TRUE, @q), ('1', FALSE, @q), ('-1', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel opérateur donne l''adresse d''une variable ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('#', FALSE, @q), ('&', TRUE, @q), ('*', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que contient un pointeur ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Toujours un entier 0', FALSE, @q), ('Un texte', FALSE, @q), ('Une adresse mémoire', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment déclarer un pointeur sur int ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('int *p;', TRUE, @q), ('int &p;', FALSE, @q), ('pointer int p;', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que fait *p si p pointe sur x ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Supprime x', FALSE, @q), ('Accède à la valeur de x', TRUE, @q), ('Donne l''adresse de p', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle fonction alloue de la mémoire dynamiquement ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('printf', FALSE, @q), ('sizeof', FALSE, @q), ('malloc', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle fonction libère la mémoire allouée ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('free', TRUE, @q), ('delete', FALSE, @q), ('clear', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Dans quelle bibliothèque se trouve malloc ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('math.h', FALSE, @q), ('stdlib.h', TRUE, @q), ('stdio.h', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Par quel caractère se termine une chaîne en C ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('''\\n''', FALSE, @q), ('''.''', FALSE, @q), ('''\\0''', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie sizeof(int) ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('La taille d''un int en octets', TRUE, @q), ('La valeur maximale d''un int', FALSE, @q), ('Le nombre de variables', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Pour int t[5], quel est le dernier indice valide ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('6', FALSE, @q), ('4', TRUE, @q), ('5', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle fonction donne la longueur d''une chaîne ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('length', FALSE, @q), ('size', FALSE, @q), ('strlen', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Dans quelle bibliothèque se trouve strcpy ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('string.h', TRUE, @q), ('stdio.h', FALSE, @q), ('ctype.h', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que vaut un pointeur qui ne pointe sur rien ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('VOID', FALSE, @q), ('NULL', TRUE, @q), ('0.5', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Le nom d''un tableau correspond à...', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('sa taille', FALSE, @q), ('son dernier élément', FALSE, @q), ('l''adresse de son premier élément', TRUE, @q);

INSERT INTO parcours (titre, description, niveau, publie, id_prof) VALUES ('JavaScript pour le web', 'Rendre les pages web interactives avec JavaScript : variables, fonctions, tableaux, DOM et événements.', 'INTERMEDIAIRE', TRUE, 2);
SET @parcours = LAST_INSERT_ID();

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Les bases de JavaScript', 'JavaScript s''exécute dans le navigateur.\n\nlet age = 20;          // variable modifiable\nconst PI = 3.14;       // constante\nlet nom = "Yassine";   // chaîne\nlet actif = true;      // booléen\n\nconsole.log("Bonjour " + nom);\n\nTypes principaux : number, string, boolean, undefined, null, object.\ntypeof 42 donne "number".\n\nComparaison stricte : === compare la valeur ET le type.\n5 == "5"  -> true\n5 === "5" -> false', 1, 8, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Les bases de JavaScript', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quel mot-clé déclare une constante ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('const', TRUE, @q), ('let', FALSE, @q), ('var', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel mot-clé déclare une variable modifiable (moderne) ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('int', FALSE, @q), ('let', TRUE, @q), ('const', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment afficher un message dans la console ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('print()', FALSE, @q), ('echo()', FALSE, @q), ('console.log()', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie typeof 42 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('"number"', TRUE, @q), ('"int"', FALSE, @q), ('"integer"', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie 5 === "5" ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('une erreur', FALSE, @q), ('false', TRUE, @q), ('true', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie 5 == "5" ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('false', FALSE, @q), ('undefined', FALSE, @q), ('true', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle valeur a une variable déclarée sans valeur ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('undefined', TRUE, @q), ('null', FALSE, @q), ('0', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Où s''exécute JavaScript dans une page web ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Dans le routeur', FALSE, @q), ('Dans le navigateur', TRUE, @q), ('Dans la base de données', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise HTML contient du JavaScript ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<js>', FALSE, @q), ('<code>', FALSE, @q), ('<script>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que donne "2" + 3 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('"23"', TRUE, @q), ('5', FALSE, @q), ('une erreur', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel opérateur donne le reste d''une division ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('#', FALSE, @q), ('%', TRUE, @q), ('/', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment écrire un commentaire sur une ligne ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('# commentaire', FALSE, @q), ('<!-- -->', FALSE, @q), ('// commentaire', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type représente vrai / faux ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('boolean', TRUE, @q), ('string', FALSE, @q), ('number', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie typeof "bonjour" ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('"char"', FALSE, @q), ('"string"', TRUE, @q), ('"text"', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que fait alert("Salut") ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Écrit dans un fichier', FALSE, @q), ('Ferme la page', FALSE, @q), ('Affiche une boîte de dialogue', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Fonctions et tableaux', 'Une fonction regroupe des instructions :\nfunction carre(x) {\n    return x * x;\n}\nconst double = (x) => x * 2;   // fonction fléchée\n\nTableaux :\nlet fruits = ["pomme", "banane"];\nfruits.push("kiwi");    // ajoute à la fin\nfruits.length           // 3\nfruits[0]               // "pomme"\n\nMéthodes utiles :\n[1, 2, 3].map(x => x * 2)        // [2, 4, 6]\n[1, 2, 3].filter(x => x > 1)     // [2, 3]\nfruits.forEach(f => console.log(f));\n\nObjet :\nlet etudiant = { nom: "Alaoui", age: 20 };\netudiant.nom  // "Alaoui"', 2, 10, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Fonctions et tableaux', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quel mot-clé déclare une fonction ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('function', TRUE, @q), ('def', FALSE, @q), ('func', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel mot-clé renvoie une valeur ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('send', FALSE, @q), ('return', TRUE, @q), ('give', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment s''écrit une fonction fléchée ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('x -> x * 2', FALSE, @q), ('fn(x) x * 2', FALSE, @q), ('(x) => x * 2', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode ajoute un élément à la fin d''un tableau ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('push()', TRUE, @q), ('pop()', FALSE, @q), ('shift()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode retire le dernier élément ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('unshift()', FALSE, @q), ('pop()', TRUE, @q), ('push()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle propriété donne la taille d''un tableau ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('size', FALSE, @q), ('count', FALSE, @q), ('length', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie [1, 2, 3].map(x => x * 2) ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('[2, 4, 6]', TRUE, @q), ('[1, 2, 3]', FALSE, @q), ('12', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie [1, 2, 3].filter(x => x > 1) ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('true', FALSE, @q), ('[2, 3]', TRUE, @q), ('[1]', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est l''indice du premier élément ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('1', FALSE, @q), ('-1', FALSE, @q), ('0', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment accéder à la propriété nom de l''objet e ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('e.nom', TRUE, @q), ('e->nom', FALSE, @q), ('e::nom', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode parcourt un tableau sans créer de nouveau tableau ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('filter()', FALSE, @q), ('forEach()', TRUE, @q), ('map()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que renvoie [3, 1, 2].includes(2) ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('false', FALSE, @q), ('2', FALSE, @q), ('true', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode transforme un tableau en chaîne ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('join()', TRUE, @q), ('split()', FALSE, @q), ('concat()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode découpe une chaîne en tableau ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('slice()', FALSE, @q), ('split()', TRUE, @q), ('join()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que contient { nom: "A", age: 20 } ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Un tableau', FALSE, @q), ('Une fonction', FALSE, @q), ('Un objet', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Le DOM et les événements', 'Le DOM (Document Object Model) représente la page HTML sous forme d''arbre d''objets.\n\nSélectionner un élément :\nconst titre = document.getElementById("titre");\nconst bouton = document.querySelector(".btn");\n\nModifier :\ntitre.textContent = "Nouveau titre";\ntitre.style.color = "blue";\ntitre.classList.add("actif");\n\nRéagir à un événement :\nbouton.addEventListener("click", () => {\n    alert("Cliqué !");\n});\n\nÉvénements courants : click, submit, input, keydown, load.\nevent.preventDefault() empêche l''action par défaut (par exemple l''envoi d''un formulaire).', 3, 12, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Le DOM et les événements', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Que signifie DOM ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Document Object Model', TRUE, @q), ('Data Output Mode', FALSE, @q), ('Document Order Method', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode sélectionne un élément par son id ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('selectId()', FALSE, @q), ('getElementById()', TRUE, @q), ('getId()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode accepte un sélecteur CSS ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('getElementById()', FALSE, @q), ('findCss()', FALSE, @q), ('querySelector()', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle propriété modifie le texte d''un élément ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('textContent', TRUE, @q), ('value()', FALSE, @q), ('text()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment écouter un clic ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('click.add()', FALSE, @q), ('addEventListener("click", ...)', TRUE, @q), ('onClick.listen()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel événement se produit à l''envoi d''un formulaire ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('send', FALSE, @q), ('post', FALSE, @q), ('submit', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que fait event.preventDefault() ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Empêche l''action par défaut', TRUE, @q), ('Supprime l''élément', FALSE, @q), ('Recharge la page', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment ajouter une classe CSS à un élément ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('style.class()', FALSE, @q), ('classList.add()', TRUE, @q), ('addClass()', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment changer la couleur du texte ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('element.color("red")', FALSE, @q), ('element.css = red', FALSE, @q), ('element.style.color = "red"', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel événement se déclenche quand on tape dans un champ ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('input', TRUE, @q), ('click', FALSE, @q), ('load', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment créer un nouvel élément ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('document.add("div")', FALSE, @q), ('document.createElement("div")', TRUE, @q), ('new Element("div")', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment ajouter un enfant à un élément ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('addChild()', FALSE, @q), ('insert()', FALSE, @q), ('appendChild()', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Le DOM est organisé sous forme...', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('d''arbre', TRUE, @q), ('de tableau à deux dimensions', FALSE, @q), ('de liste chaînée', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel objet représente toute la page ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('html', FALSE, @q), ('document', TRUE, @q), ('window.page', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle propriété lit la valeur d''un champ de saisie ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('text', FALSE, @q), ('content', FALSE, @q), ('value', TRUE, @q);

INSERT INTO parcours (titre, description, niveau, publie, id_prof) VALUES ('HTML et CSS : créer son premier site', 'Structurer une page avec HTML5 et la mettre en forme avec CSS : titres, liens, images, formulaires et tableaux.', 'DEBUTANT', TRUE, 2);
SET @parcours = LAST_INSERT_ID();

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Structure d''une page HTML', 'HTML (HyperText Markup Language) décrit le contenu d''une page avec des balises.\n\n<!DOCTYPE html>\n<html lang="fr">\n<head>\n    <meta charset="UTF-8">\n    <title>Ma page</title>\n</head>\n<body>\n    <h1>Bienvenue</h1>\n    <p>Mon premier paragraphe.</p>\n</body>\n</html>\n\n- <head> contient les informations sur la page (titre, encodage, CSS).\n- <body> contient ce qui est affiché.\n- Les titres vont de <h1> (le plus important) à <h6>.\n- Balises sémantiques HTML5 : <header>, <nav>, <main>, <section>, <article>, <footer>.', 1, 8, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Structure d''une page HTML', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Que signifie HTML ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('HyperText Markup Language', TRUE, @q), ('High Tech Modern Language', FALSE, @q), ('Home Tool Markup Language', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle déclaration indique une page HTML5 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<?xml?>', FALSE, @q), ('<!DOCTYPE html>', TRUE, @q), ('<html5>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise contient le contenu visible ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<head>', FALSE, @q), ('<meta>', FALSE, @q), ('<body>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Où se place la balise <title> ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Dans <head>', TRUE, @q), ('Dans <body>', FALSE, @q), ('Dans <footer>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est le titre le plus important ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<title>', FALSE, @q), ('<h1>', TRUE, @q), ('<h6>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée un paragraphe ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<para>', FALSE, @q), ('<text>', FALSE, @q), ('<p>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise définit l''encodage ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<meta charset="UTF-8">', TRUE, @q), ('<encoding>', FALSE, @q), ('<charset>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise HTML5 représente le pied de page ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<end>', FALSE, @q), ('<footer>', TRUE, @q), ('<bottom>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise contient le menu de navigation ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<menu-bar>', FALSE, @q), ('<links>', FALSE, @q), ('<nav>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise représente le contenu principal ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<main>', TRUE, @q), ('<center>', FALSE, @q), ('<content>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment s''écrit un commentaire HTML ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('/* commentaire */', FALSE, @q), ('<!-- commentaire -->', TRUE, @q), ('// commentaire', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel attribut indique la langue de la page ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('language', FALSE, @q), ('locale', FALSE, @q), ('lang', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise fait un saut de ligne ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<br>', TRUE, @q), ('<lb>', FALSE, @q), ('<newline>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Le HTML sert à...', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('gérer une base de données', FALSE, @q), ('structurer le contenu', TRUE, @q), ('programmer des calculs', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise sert à regrouper des éléments sans sens particulier ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<group>', FALSE, @q), ('<block>', FALSE, @q), ('<div>', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Textes, liens, images et CSS', 'Lien :\n<a href="https://exemple.com">Visiter</a>\n\nImage :\n<img src="logo.png" alt="Logo du site">\n\nListes :\n<ul><li>Élément</li></ul>   (liste à puces)\n<ol><li>Élément</li></ol>   (liste numérotée)\n\nMise en valeur : <strong>important</strong>, <em>accentué</em>\n\nCSS (Cascading Style Sheets) met en forme la page :\n<link rel="stylesheet" href="style.css">\n\nh1 { color: navy; }\n.carte { padding: 10px; border-radius: 6px; }\n#menu { display: flex; }\n\n. sélectionne une classe, # sélectionne un id.', 2, 10, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Textes, liens, images et CSS', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée un lien ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<a>', TRUE, @q), ('<link>', FALSE, @q), ('<href>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel attribut contient l''adresse d''un lien ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('url', FALSE, @q), ('href', TRUE, @q), ('src', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise affiche une image ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<picture-src>', FALSE, @q), ('<image>', FALSE, @q), ('<img>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('À quoi sert l''attribut alt d''une image ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Texte alternatif si l''image ne s''affiche pas', TRUE, @q), ('Changer la taille', FALSE, @q), ('Ajouter un lien', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée une liste à puces ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<dl>', FALSE, @q), ('<ul>', TRUE, @q), ('<ol>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée une liste numérotée ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<ul>', FALSE, @q), ('<nl>', FALSE, @q), ('<ol>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise représente un élément de liste ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<li>', TRUE, @q), ('<item>', FALSE, @q), ('<el>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que signifie CSS ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Creative Style Syntax', FALSE, @q), ('Cascading Style Sheets', TRUE, @q), ('Computer Style System', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment lier un fichier CSS ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<css src="style.css">', FALSE, @q), ('<style href="style.css">', FALSE, @q), ('<link rel="stylesheet" href="style.css">', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('En CSS, quel caractère sélectionne une classe ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('.', TRUE, @q), ('#', FALSE, @q), ('@', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('En CSS, quel caractère sélectionne un id ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('$', FALSE, @q), ('#', TRUE, @q), ('.', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle propriété change la couleur du texte ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('font-color', FALSE, @q), ('text-color', FALSE, @q), ('color', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle propriété change la couleur de fond ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('background-color', TRUE, @q), ('bgcolor', FALSE, @q), ('fill', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise met un texte en gras (important) ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<b-text>', FALSE, @q), ('<strong>', TRUE, @q), ('<bold>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle propriété CSS crée une mise en page flexible ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('position: flex', FALSE, @q), ('layout: flex', FALSE, @q), ('display: flex', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Formulaires et tableaux', 'Formulaire :\n<form action="/login" method="post">\n    <label for="email">E-mail</label>\n    <input type="email" id="email" name="email" required>\n    <input type="password" name="mdp">\n    <button type="submit">Envoyer</button>\n</form>\n\nTypes d''input : text, email, password, number, checkbox, radio, date.\n<select> crée une liste déroulante, <textarea> un texte long.\n\nTableau :\n<table>\n    <tr><th>Nom</th><th>Note</th></tr>\n    <tr><td>Yassine</td><td>15</td></tr>\n</table>\n\n<th> = cellule d''en-tête, <td> = cellule normale, <tr> = ligne.', 3, 10, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Formulaires et tableaux', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée un formulaire ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<form>', TRUE, @q), ('<input-form>', FALSE, @q), ('<fieldset-form>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel attribut indique où envoyer le formulaire ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('target', FALSE, @q), ('action', TRUE, @q), ('href', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle méthode envoie les données dans le corps de la requête ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('get', FALSE, @q), ('put-url', FALSE, @q), ('post', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type d''input masque les caractères tapés ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('password', TRUE, @q), ('hidden', FALSE, @q), ('secret', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel attribut rend un champ obligatoire ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('needed', FALSE, @q), ('required', TRUE, @q), ('mandatory', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée une liste déroulante ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<list>', FALSE, @q), ('<dropdown>', FALSE, @q), ('<select>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise permet de saisir un texte long ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<textarea>', TRUE, @q), ('<input type="long">', FALSE, @q), ('<text>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type d''input permet un seul choix parmi plusieurs ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('select', FALSE, @q), ('radio', TRUE, @q), ('checkbox', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type d''input permet de cocher plusieurs cases ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('radio', FALSE, @q), ('toggle', FALSE, @q), ('checkbox', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('À quoi sert l''attribut for de <label> ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Relier le label à un champ par son id', TRUE, @q), ('Faire une boucle', FALSE, @q), ('Donner une couleur', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée une ligne de tableau ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<row>', FALSE, @q), ('<tr>', TRUE, @q), ('<td>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée une cellule d''en-tête ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<td>', FALSE, @q), ('<head>', FALSE, @q), ('<th>', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle balise crée une cellule normale ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('<td>', TRUE, @q), ('<th>', FALSE, @q), ('<cell>', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel attribut donne son nom au champ envoyé au serveur ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('label', FALSE, @q), ('name', TRUE, @q), ('id', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel type d''input vérifie le format d''une adresse e-mail ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('text', FALSE, @q), ('mail-address', FALSE, @q), ('email', TRUE, @q);

INSERT INTO parcours (titre, description, niveau, publie, id_prof) VALUES ('Réseaux informatiques', 'Comprendre comment les ordinateurs communiquent : modèles OSI et TCP/IP, adressage IP et protocoles courants.', 'INTERMEDIAIRE', TRUE, 3);
SET @parcours = LAST_INSERT_ID();

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Les modèles OSI et TCP/IP', 'Le modèle OSI découpe la communication en 7 couches :\n7. Application\n6. Présentation\n5. Session\n4. Transport (TCP, UDP)\n3. Réseau (IP, routeurs)\n2. Liaison de données (Ethernet, switchs, adresses MAC)\n1. Physique (câbles, signaux)\n\nLe modèle TCP/IP en utilise 4 : Accès réseau, Internet, Transport, Application.\n\nTCP est fiable (connexion, accusés de réception).\nUDP est rapide mais sans garantie (vidéo, jeux, DNS).\n\nUn switch relie les machines d''un même réseau local, un routeur relie des réseaux différents.', 1, 10, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Les modèles OSI et TCP/IP', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Combien de couches a le modèle OSI ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('7', TRUE, @q), ('4', FALSE, @q), ('5', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Combien de couches a le modèle TCP/IP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('3', FALSE, @q), ('4', TRUE, @q), ('7', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('À quelle couche OSI appartient IP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Transport (4)', FALSE, @q), ('Physique (1)', FALSE, @q), ('Réseau (3)', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('À quelle couche OSI appartient TCP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Transport (4)', TRUE, @q), ('Réseau (3)', FALSE, @q), ('Session (5)', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle est la couche 1 du modèle OSI ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Liaison', FALSE, @q), ('Physique', TRUE, @q), ('Application', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle est la couche 7 du modèle OSI ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Physique', FALSE, @q), ('Transport', FALSE, @q), ('Application', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole est fiable et orienté connexion ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('TCP', TRUE, @q), ('UDP', FALSE, @q), ('ICMP', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole est rapide mais sans garantie de livraison ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('FTP', FALSE, @q), ('UDP', TRUE, @q), ('TCP', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel équipement relie des réseaux différents ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Switch', FALSE, @q), ('Câble', FALSE, @q), ('Routeur', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel équipement relie les machines d''un même réseau local ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Switch', TRUE, @q), ('Routeur', FALSE, @q), ('Modem DNS', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Les adresses MAC sont utilisées à la couche...', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Application (7)', FALSE, @q), ('Liaison de données (2)', TRUE, @q), ('Réseau (3)', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que signifie LAN ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Large Access Network', FALSE, @q), ('Long Area Node', FALSE, @q), ('Local Area Network', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Que signifie WAN ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Wide Area Network', TRUE, @q), ('Wireless Access Node', FALSE, @q), ('Web Area Network', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment s''appelle l''unité de données de la couche transport TCP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Bit', FALSE, @q), ('Segment', TRUE, @q), ('Trame', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Comment s''appelle l''unité de données de la couche liaison ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Paquet', FALSE, @q), ('Segment', FALSE, @q), ('Trame', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('L''adressage IP', 'Une adresse IPv4 est composée de 4 octets : 192.168.1.10\nChaque nombre va de 0 à 255 (32 bits au total).\n\nLe masque de sous-réseau sépare la partie réseau et la partie machine :\n192.168.1.10 / 255.255.255.0 (notation /24)\n- adresse réseau : 192.168.1.0\n- adresse de broadcast : 192.168.1.255\n- machines possibles : 254\n\nAdresses privées : 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16\n127.0.0.1 = localhost (la machine elle-même).\n\nLa passerelle par défaut est l''adresse du routeur.\nIPv6 utilise 128 bits, par exemple 2001:db8::1.', 2, 12, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : L''adressage IP', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Combien de bits contient une adresse IPv4 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('32', TRUE, @q), ('64', FALSE, @q), ('128', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Combien de bits contient une adresse IPv6 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('64', FALSE, @q), ('128', TRUE, @q), ('32', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle est la valeur maximale d''un octet d''une IPv4 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('256', FALSE, @q), ('999', FALSE, @q), ('255', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('À quoi correspond la notation /24 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('255.255.255.0', TRUE, @q), ('255.255.0.0', FALSE, @q), ('255.0.0.0', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle adresse désigne la machine elle-même ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('0.0.0.0', FALSE, @q), ('127.0.0.1', TRUE, @q), ('192.168.0.1', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Laquelle est une adresse privée ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('8.8.8.8', FALSE, @q), ('142.250.1.1', FALSE, @q), ('192.168.1.20', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Combien de machines peut-on adresser dans un /24 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('254', TRUE, @q), ('256', FALSE, @q), ('255', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle est l''adresse réseau de 192.168.1.10/24 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('192.168.0.0', FALSE, @q), ('192.168.1.0', TRUE, @q), ('192.168.1.1', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle est l''adresse de broadcast de 192.168.1.0/24 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('192.168.1.254', FALSE, @q), ('255.255.255.0', FALSE, @q), ('192.168.1.255', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est le rôle du masque de sous-réseau ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Séparer la partie réseau et la partie machine', TRUE, @q), ('Chiffrer les données', FALSE, @q), ('Donner un nom au réseau', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Qu''est-ce que la passerelle par défaut ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('L''adresse du switch', FALSE, @q), ('L''adresse du routeur', TRUE, @q), ('L''adresse du serveur DNS', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Laquelle est une adresse IPv6 ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('192.168.1.1', FALSE, @q), ('AA-BB-CC-DD-EE-FF', FALSE, @q), ('2001:db8::1', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Laquelle est une adresse MAC ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('00:1A:2B:3C:4D:5E', TRUE, @q), ('10.0.0.1', FALSE, @q), ('::1', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('10.0.0.0/8 fait partie des adresses...', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('de broadcast', FALSE, @q), ('privées', TRUE, @q), ('publiques', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle commande Windows affiche la configuration IP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('ls', FALSE, @q), ('netip', FALSE, @q), ('ipconfig', TRUE, @q);

INSERT INTO micro_cours (titre, contenu, ordre, duree_minutes, id_parcours) VALUES ('Les protocoles courants', 'HTTP / HTTPS (ports 80 / 443) : pages web. HTTPS chiffre les échanges avec TLS.\nDNS (port 53) : traduit un nom (www.exemple.com) en adresse IP.\nDHCP : donne automatiquement une adresse IP aux machines.\nFTP (port 21) : transfert de fichiers.\nSSH (port 22) : connexion à distance sécurisée.\nSMTP (port 25) : envoi d''e-mails. POP3 / IMAP : réception.\nICMP : messages de contrôle, utilisé par la commande ping.\n\nCommandes utiles :\nping 8.8.8.8        test de connexion\ntracert / traceroute   chemin suivi par les paquets\nnslookup exemple.com   interroger le DNS', 3, 10, @parcours);
SET @cours = LAST_INSERT_ID();
INSERT INTO quiz (titre, note_reussite, duree_minutes, id_micro_cours) VALUES ('Quiz : Les protocoles courants', 70, 15, @cours);
SET @quiz = LAST_INSERT_ID();
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole traduit un nom de domaine en adresse IP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('DNS', TRUE, @q), ('DHCP', FALSE, @q), ('FTP', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole attribue automatiquement une adresse IP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('SMTP', FALSE, @q), ('DHCP', TRUE, @q), ('DNS', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est le port par défaut de HTTP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('443', FALSE, @q), ('21', FALSE, @q), ('80', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est le port par défaut de HTTPS ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('443', TRUE, @q), ('80', FALSE, @q), ('22', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole sert à se connecter à distance de façon sécurisée ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('FTP', FALSE, @q), ('SSH', TRUE, @q), ('Telnet', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est le port par défaut de SSH ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('23', FALSE, @q), ('25', FALSE, @q), ('22', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole envoie des e-mails ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('SMTP', TRUE, @q), ('IMAP', FALSE, @q), ('POP3', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole sert à transférer des fichiers ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('ICMP', FALSE, @q), ('FTP', TRUE, @q), ('DNS', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel protocole utilise la commande ping ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('TCP', FALSE, @q), ('HTTP', FALSE, @q), ('ICMP', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quel est le port par défaut du DNS ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('53', TRUE, @q), ('80', FALSE, @q), ('110', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Qu''apporte HTTPS par rapport à HTTP ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('Des images en couleur', FALSE, @q), ('Le chiffrement des échanges', TRUE, @q), ('Une vitesse plus lente', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle commande affiche le chemin suivi par les paquets ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('ping', FALSE, @q), ('ipconfig', FALSE, @q), ('traceroute', TRUE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quelle commande interroge un serveur DNS ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('nslookup', TRUE, @q), ('netstat', FALSE, @q), ('arp', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Quels protocoles servent à recevoir des e-mails ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('DNS et DHCP', FALSE, @q), ('POP3 et IMAP', TRUE, @q), ('SMTP et FTP', FALSE, @q);
INSERT INTO question (enonce, id_quiz) VALUES ('Sur quelle technologie repose le chiffrement de HTTPS ?', @quiz); SET @q = LAST_INSERT_ID();
INSERT INTO choix (texte, correct, id_question) VALUES ('UDP', FALSE, @q), ('ARP', FALSE, @q), ('TLS', TRUE, @q);


-- Yassine a commencé le C et le JavaScript, Imane suit HTML/CSS
-- (parcours 6 = C, 7 = JavaScript, 8 = HTML/CSS, 9 = Réseaux ; micro-cours 14 à 25 ; quiz 5 à 16)
INSERT INTO inscription (id_utilisateur, id_parcours) VALUES (4, 6), (4, 7), (5, 8), (5, 9);
INSERT INTO progression (id_utilisateur, id_micro_cours, statut) VALUES
(4, 14, 'TERMINE'), (4, 15, 'EN_COURS'), (4, 17, 'TERMINE'),
(5, 20, 'TERMINE'), (5, 21, 'TERMINE');
INSERT INTO tentative (note, reussi, id_utilisateur, id_quiz) VALUES
(86.67, TRUE, 4, 5), (60, FALSE, 4, 8), (93.33, TRUE, 4, 8),
(100, TRUE, 5, 11), (80, TRUE, 5, 12);
