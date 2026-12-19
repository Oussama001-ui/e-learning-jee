<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Résultat du quiz - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="_barre.jspf" %>

<c:set var="nbBonnes" value="${0}"/>
<c:forEach var="q" items="${quiz.questions}">
    <c:forEach var="ch" items="${q.choix}">
        <c:if test="${ch.correct && reponses[q.id] == ch.id}"><c:set var="nbBonnes" value="${nbBonnes + 1}"/></c:if>
    </c:forEach>
</c:forEach>

<main class="contenu" style="max-width:820px">
    <div class="carte score">
        <div class="cercle ${reussi ? '' : 'echec'}">${Math.round(note)} %</div>
        <div>
            <h1><c:out value="${quiz.titre}"/></h1>
            <p><strong>${nbBonnes}</strong> bonnes réponses sur ${quiz.questions.size()}</p>
            <c:choose>
                <c:when test="${reussi}">
                    <div class="message info">Bravo, quiz réussi ! Vous pouvez maintenant terminer le micro-cours.</div>
                </c:when>
                <c:otherwise>
                    <div class="message erreur">Il faut au moins ${quiz.noteReussite} % pour réussir. Relisez le cours et réessayez.</div>
                </c:otherwise>
            </c:choose>
            <a class="bouton" href="${pageContext.request.contextPath}/cours?id=${cours.id}">Retour au cours</a>
            <a class="bouton gris" href="${pageContext.request.contextPath}/quiz?cours=${cours.id}">Recommencer</a>
        </div>
    </div>

    <h2>Correction</h2>
    <c:forEach var="q" items="${quiz.questions}" varStatus="i">
        <div class="carte question">
            <span class="numero">Question ${i.count}</span>
            <h3><c:out value="${q.enonce}"/></h3>
            <c:forEach var="ch" items="${q.choix}">
                <c:choose>
                    <c:when test="${ch.correct}">
                        <div class="option bonne"><c:out value="${ch.texte}"/>
                            <span class="marque">${reponses[q.id] == ch.id ? '&#10003; Votre réponse' : 'Bonne réponse'}</span></div>
                    </c:when>
                    <c:when test="${reponses[q.id] == ch.id}">
                        <div class="option mauvaise"><c:out value="${ch.texte}"/>
                            <span class="marque">&#10007; Votre réponse</span></div>
                    </c:when>
                    <c:otherwise>
                        <div class="option"><c:out value="${ch.texte}"/></div>
                    </c:otherwise>
                </c:choose>
            </c:forEach>
        </div>
    </c:forEach>
</main>
</body>
</html>
