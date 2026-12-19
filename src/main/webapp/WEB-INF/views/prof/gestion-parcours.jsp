<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gérer : <c:out value="${parcours.titre}"/> - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../_barre.jspf" %>

<main class="contenu">
    <p><a href="${pageContext.request.contextPath}/dashboard">&larr; Tableau de bord</a></p>
    <%@ include file="../_messages.jspf" %>

    <div class="carte">
        <h1><c:out value="${parcours.titre}"/></h1>
        <span class="niveau ${parcours.niveau}">${parcours.niveau}</span>
        <span class="etat ${parcours.publie ? 'publie' : 'brouillon'}" style="margin-left:6px">${parcours.publie ? 'Publié' : 'Brouillon'}</span>
        <p><c:out value="${parcours.description}"/></p>

        <form method="post" action="${pageContext.request.contextPath}/prof/parcours">
            <input type="hidden" name="id" value="${parcours.id}">
            <c:choose>
                <c:when test="${parcours.publie}">
                    <input type="hidden" name="action" value="depublier">
                    <button type="submit" class="bouton gris">Retirer du catalogue</button>
                    <a class="bouton gris" href="${pageContext.request.contextPath}/parcours/detail?id=${parcours.id}">Voir dans le catalogue</a>
                </c:when>
                <c:otherwise>
                    <input type="hidden" name="action" value="publier">
                    <button type="submit" class="bouton">Publier le parcours</button>
                </c:otherwise>
            </c:choose>
        </form>
    </div>

    <div class="carte tableau">
        <h2 style="margin:18px 20px 10px">Micro-cours</h2>
        <table>
            <tr><th>#</th><th>Titre</th><th>Durée</th><th>Quiz</th><th></th></tr>
            <c:forEach var="m" items="${parcours.microCours}">
                <tr>
                    <td>${m.ordre}</td>
                    <td><c:out value="${m.titre}"/></td>
                    <td>${m.dureeMinutes} min</td>
                    <td><c:choose><c:when test="${nbQuestions[m.id] > 0}"><span class="etiquette-quiz">${nbQuestions[m.id]} question${nbQuestions[m.id] > 1 ? 's' : ''}</span></c:when><c:otherwise><span class="petit">pas de quiz</span></c:otherwise></c:choose></td>
                    <td><a class="bouton gris" href="${pageContext.request.contextPath}/cours?id=${m.id}">Aperçu</a></td>
                </tr>
            </c:forEach>
            <c:if test="${empty parcours.microCours}">
                <tr><td colspan="5">Aucun micro-cours pour l'instant.</td></tr>
            </c:if>
        </table>
    </div>

    <div class="grille">
        <div class="carte">
            <h2 style="margin-top:0">Ajouter un micro-cours</h2>
            <form method="post" action="${pageContext.request.contextPath}/prof/parcours">
                <input type="hidden" name="id" value="${parcours.id}">
                <input type="hidden" name="action" value="microcours">

                <label for="titre">Titre</label>
                <input type="text" id="titre" name="titre" required>

                <label for="contenu">Contenu</label>
                <textarea id="contenu" name="contenu"></textarea>

                <label for="duree">Durée (minutes)</label>
                <input type="number" id="duree" name="duree" min="1" max="60" value="5">

                <p><button type="submit">Ajouter</button></p>
            </form>
        </div>

        <div class="carte">
            <h2 style="margin-top:0">Ajouter une question de quiz</h2>
            <c:choose>
                <c:when test="${empty parcours.microCours}">
                    <p>Ajoutez d'abord un micro-cours.</p>
                </c:when>
                <c:otherwise>
                    <form method="post" action="${pageContext.request.contextPath}/prof/parcours">
                        <input type="hidden" name="id" value="${parcours.id}">
                        <input type="hidden" name="action" value="question">

                        <label for="microCours">Micro-cours</label>
                        <select id="microCours" name="microCours">
                            <c:forEach var="m" items="${parcours.microCours}">
                                <option value="${m.id}"><c:out value="${m.titre}"/></option>
                            </c:forEach>
                        </select>

                        <label for="enonce">Question</label>
                        <input type="text" id="enonce" name="enonce" required>

                        <label>Réponses (cochez la bonne)</label>
                        <c:forEach begin="0" end="2" var="i">
                            <div style="display:flex; gap:8px; margin-bottom:6px; align-items:center">
                                <input type="radio" name="correct" value="${i}" ${i == 0 ? 'checked' : ''}>
                                <input type="text" name="choix" placeholder="Réponse ${i + 1}">
                            </div>
                        </c:forEach>

                        <p><button type="submit">Ajouter la question</button></p>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</main>
</body>
</html>
