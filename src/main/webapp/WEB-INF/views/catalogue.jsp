<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Catalogue - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="_barre.jspf" %>

<main class="contenu">
    <h1>Catalogue des parcours</h1>
    <p class="petit" style="margin-top:-6px; margin-bottom:20px">${parcours.size()} parcours disponibles</p>
    <%@ include file="_messages.jspf" %>

    <form class="recherche" method="get" action="${pageContext.request.contextPath}/parcours">
        <input type="text" name="q" placeholder="Rechercher un parcours (Java, réseaux, HTML...)" value="<c:out value='${q}'/>">
        <select name="niveau">
            <option value="">Tous les niveaux</option>
            <c:forEach var="n" items="${niveaux}">
                <option value="${n}" ${n == niveau ? 'selected' : ''}>${n}</option>
            </c:forEach>
        </select>
        <button type="submit">Rechercher</button>
    </form>

    <c:if test="${empty parcours}">
        <div class="carte">Aucun parcours ne correspond à votre recherche.</div>
    </c:if>

    <div class="grille">
        <c:forEach var="p" items="${parcours}">
            <div class="carte carte-parcours">
                <div class="couverture">
                    <c:out value="${p.motCle}"/>
                    <span class="niveau ${p.niveau}">${p.niveau}</span>
                </div>
                <div class="corps">
                    <h3><c:out value="${p.titre}"/></h3>
                    <p><c:out value="${p.description}"/></p>
                    <div class="meta">
                        <span>Par <c:out value="${p.professeur}"/></span>
                        <span>${p.nbMicroCours} cours</span>
                        <span>${p.dureeTotale} min</span>
                    </div>
                    <div class="pied">
                        <a class="bouton" href="${pageContext.request.contextPath}/parcours/detail?id=${p.id}">Voir le parcours</a>
                        <c:if test="${inscrits.contains(p.id)}">
                            <span class="etat publie">&#10003; Inscrit</span>
                        </c:if>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</main>
</body>
</html>
