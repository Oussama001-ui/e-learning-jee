<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${parcours.titre}"/> - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="_barre.jspf" %>

<main class="contenu">
    <p><a href="${pageContext.request.contextPath}/parcours">&larr; Retour au catalogue</a></p>
    <%@ include file="_messages.jspf" %>

    <c:set var="dureeTotale" value="${0}"/>
    <c:forEach var="m" items="${parcours.microCours}">
        <c:set var="dureeTotale" value="${dureeTotale + m.dureeMinutes}"/>
    </c:forEach>

    <div class="carte entete-parcours">
        <div class="couverture">
            <c:out value="${parcours.motCle}"/>
            <span class="niveau ${parcours.niveau}">${parcours.niveau}</span>
        </div>
        <div class="corps">
            <h1><c:out value="${parcours.titre}"/></h1>
            <p style="color:#4b5563; line-height:1.6"><c:out value="${parcours.description}"/></p>
            <div class="meta">
                <span>Par <c:out value="${parcours.prof.prenom}"/> <c:out value="${parcours.prof.nom}"/></span>
                <span>${parcours.microCours.size()} micro-cours</span>
                <span>${dureeTotale} min au total</span>
            </div>

            <c:choose>
                <c:when test="${dejaInscrit}">
                    <div class="progression" style="margin-top:18px"><div style="width: ${progression.pourcentage}%"></div></div>
                    <div class="meta">
                        <span>Votre progression : <strong>${progression.pourcentage} %</strong></span>
                        <span>${progression.nbTermines} / ${progression.nbMicroCours} terminés</span>
                    </div>
                    <c:if test="${progression.pourcentage == 100}">
                        <p><a class="bouton" href="${pageContext.request.contextPath}/certificat?parcours=${parcours.id}">Voir mon certificat</a></p>
                    </c:if>
                </c:when>
                <c:when test="${sessionScope.user.role == 'ETUDIANT'}">
                    <form method="post" action="${pageContext.request.contextPath}/parcours/inscription" style="margin-top:18px">
                        <input type="hidden" name="id" value="${parcours.id}">
                        <button type="submit">S'inscrire à ce parcours</button>
                    </form>
                </c:when>
            </c:choose>
        </div>
    </div>

    <div class="carte">
        <h2 style="margin-top:0">Programme</h2>
        <ul class="programme">
            <c:forEach var="m" items="${parcours.microCours}">
                <c:set var="st" value="${statuts[m.id]}"/>
                <li>
                    <span class="puce ${st}">${st == 'TERMINE' ? '&#10003;' : m.ordre}</span>
                    <span class="titre">
                        <c:choose>
                            <c:when test="${dejaInscrit || sessionScope.user.role != 'ETUDIANT'}">
                                <a href="${pageContext.request.contextPath}/cours?id=${m.id}"><strong><c:out value="${m.titre}"/></strong></a>
                            </c:when>
                            <c:otherwise><strong><c:out value="${m.titre}"/></strong></c:otherwise>
                        </c:choose>
                        <br><span class="petit">${m.dureeMinutes} min</span>
                    </span>
                    <c:if test="${dejaInscrit}">
                        <span class="statut ${st}">
                            <c:choose>
                                <c:when test="${st == 'TERMINE'}">Terminé</c:when>
                                <c:when test="${st == 'EN_COURS'}">En cours</c:when>
                                <c:otherwise>À faire</c:otherwise>
                            </c:choose>
                        </span>
                    </c:if>
                </li>
            </c:forEach>
        </ul>
    </div>
</main>
</body>
</html>
