<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${cours.titre}"/> - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="_barre.jspf" %>

<main class="contenu">
    <p>
        <a href="${pageContext.request.contextPath}/parcours/detail?id=${cours.parcours.id}">
            &larr; <c:out value="${cours.parcours.titre}"/>
        </a>
    </p>
    <%@ include file="_messages.jspf" %>

    <div class="lecture">
        <%-- sommaire du parcours --%>
        <aside class="carte sommaire">
            <h3 style="margin-top:0">Sommaire</h3>
            <ol>
                <c:forEach var="m" items="${plan}">
                    <c:set var="st" value="${statuts[m.id]}"/>
                    <li>
                        <a class="${m.id == cours.id ? 'actif' : ''}" href="${pageContext.request.contextPath}/cours?id=${m.id}">
                            <span class="puce ${st}">${st == 'TERMINE' ? '&#10003;' : m.ordre}</span>
                            <c:out value="${m.titre}"/>
                        </a>
                    </li>
                </c:forEach>
            </ol>
        </aside>

        <div>
            <div class="carte">
                <p class="petit">Micro-cours ${position} sur ${total} &middot; ${cours.dureeMinutes} min</p>
                <h1><c:out value="${cours.titre}"/></h1>
                <div class="texte-cours"><c:out value="${cours.contenu}"/></div>
            </div>

            <c:if test="${quiz != null}">
                <div class="encadre-quiz">
                    <div>
                        <strong><c:out value="${quiz.titre}"/></strong>
                        <div class="petit">${quiz.questions.size()} questions &middot; ${quiz.noteReussite} % pour réussir</div>
                    </div>
                    <a class="bouton" href="${pageContext.request.contextPath}/quiz?cours=${cours.id}">Passer le quiz</a>
                </div>
            </c:if>

            <c:if test="${sessionScope.user.role == 'ETUDIANT'}">
                <div class="carte" style="display:flex; justify-content:space-between; align-items:center">
                    <c:choose>
                        <c:when test="${statut == 'TERMINE'}">
                            <span class="statut TERMINE">&#10003; Vous avez terminé ce micro-cours.</span>
                        </c:when>
                        <c:otherwise>
                            <span class="petit">Vous avez fini de lire ce cours ?</span>
                            <form method="post" action="${pageContext.request.contextPath}/cours">
                                <input type="hidden" name="id" value="${cours.id}">
                                <button type="submit" class="bouton">Marquer comme terminé</button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:if>

            <div class="navigation">
                <span>
                    <c:if test="${precedent != null}">
                        <a class="bouton gris" href="${pageContext.request.contextPath}/cours?id=${precedent.id}">&larr; Précédent</a>
                    </c:if>
                </span>
                <span>
                    <c:if test="${suivant != null}">
                        <a class="bouton" href="${pageContext.request.contextPath}/cours?id=${suivant.id}">Suivant &rarr;</a>
                    </c:if>
                </span>
            </div>
        </div>
    </div>
</main>
</body>
</html>
