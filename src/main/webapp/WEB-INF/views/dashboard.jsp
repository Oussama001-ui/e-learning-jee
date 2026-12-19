<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tableau de bord - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="_barre.jspf" %>

<main class="contenu">
    <%@ include file="_messages.jspf" %>

    <%-- ===================== ÉTUDIANT ===================== --%>
    <c:if test="${sessionScope.user.role == 'ETUDIANT'}">
        <%-- petits calculs pour le bandeau --%>
        <c:set var="nbCoursTermines" value="${0}"/>
        <c:forEach var="p" items="${mesParcours}">
            <c:set var="nbCoursTermines" value="${nbCoursTermines + p.nbTermines}"/>
        </c:forEach>
        <c:set var="nbBadges" value="${0}"/>
        <c:forEach var="b" items="${badges}">
            <c:if test="${b.obtenu}"><c:set var="nbBadges" value="${nbBadges + 1}"/></c:if>
        </c:forEach>

        <section class="hero">
            <div>
                <h1>Bonjour <c:out value="${sessionScope.user.prenom}"/> !</h1>
                <p>Continuez là où vous vous êtes arrêté. Chaque micro-cours compte.</p>
            </div>
            <div class="hero-stats">
                <div class="hero-stat"><strong>${mesParcours.size()}</strong><span>parcours suivis</span></div>
                <div class="hero-stat"><strong>${nbCoursTermines}</strong><span>cours terminés</span></div>
                <div class="hero-stat"><strong>${nbBadges} / ${badges.size()}</strong><span>badges</span></div>
            </div>
        </section>

        <h2>Mes parcours</h2>
        <c:choose>
            <c:when test="${empty mesParcours}">
                <div class="carte">
                    Vous n'êtes inscrit à aucun parcours pour l'instant.
                    <a href="${pageContext.request.contextPath}/parcours">Voir le catalogue</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="grille">
                    <c:forEach var="p" items="${mesParcours}">
                        <div class="carte carte-parcours">
                            <div class="couverture">
                                <c:out value="${p.motCle}"/>
                                <span class="niveau ${p.niveau}">${p.niveau}</span>
                            </div>
                            <div class="corps">
                                <h3><c:out value="${p.titre}"/></h3>
                                <div class="progression"><div style="width: ${p.pourcentage}%"></div></div>
                                <div class="meta">
                                    <span>${p.nbTermines} / ${p.nbMicroCours} micro-cours</span>
                                    <strong>${p.pourcentage} %</strong>
                                </div>
                                <div class="pied">
                                    <a class="bouton" href="${pageContext.request.contextPath}/parcours/detail?id=${p.id}">
                                        ${p.pourcentage == 0 ? 'Commencer' : 'Continuer'}
                                    </a>
                                    <c:if test="${p.pourcentage == 100}">
                                        <a class="bouton" href="${pageContext.request.contextPath}/certificat?parcours=${p.id}">Certificat</a>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>

        <h2>Mes badges</h2>
        <div class="grille" style="grid-template-columns: repeat(4, 1fr)">
            <c:forEach var="b" items="${badges}">
                <div class="carte badge ${b.obtenu ? '' : 'non-obtenu'}">
                    <div class="medaille">&#9733;</div><br>
                    <strong><c:out value="${b.nom}"/></strong>
                    <div class="petit"><c:out value="${b.description}"/></div>
                </div>
            </c:forEach>
        </div>
    </c:if>

    <%-- ===================== PROFESSEUR : bandeau ===================== --%>
    <c:if test="${sessionScope.user.role == 'PROF'}">
        <c:set var="nbInscrits" value="${0}"/>
        <c:forEach var="p" items="${parcoursProf}">
            <c:set var="nbInscrits" value="${nbInscrits + p.nbInscrits}"/>
        </c:forEach>
        <section class="hero">
            <div>
                <h1>Bonjour <c:out value="${sessionScope.user.prenom}"/> !</h1>
                <p>Gérez vos parcours, ajoutez des micro-cours et des quiz.</p>
            </div>
            <div class="hero-stats">
                <div class="hero-stat"><strong>${parcoursProf.size()}</strong><span>parcours</span></div>
                <div class="hero-stat"><strong>${nbInscrits}</strong><span>inscriptions</span></div>
            </div>
        </section>
    </c:if>

    <%-- ===================== ADMIN : chiffres ===================== --%>
    <c:if test="${sessionScope.user.role == 'ADMIN'}">
        <section class="hero">
            <div>
                <h1>Bonjour <c:out value="${sessionScope.user.prenom}"/> !</h1>
                <p>Vue d'ensemble de la plateforme.</p>
            </div>
            <a class="bouton blanc" href="${pageContext.request.contextPath}/admin/utilisateurs">Gérer les utilisateurs</a>
        </section>
        <div class="grille stats">
            <c:forEach var="s" items="${stats}" varStatus="i">
                <div class="carte stat">
                    <div>
                        <div class="nombre">${s.value}</div>
                        <div class="petit"><c:out value="${s.key}"/></div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>

    <%-- ===================== PROF et ADMIN : parcours ===================== --%>
    <c:if test="${sessionScope.user.role != 'ETUDIANT'}">
        <div style="display:flex; justify-content:space-between; align-items:center">
            <h2>${sessionScope.user.role == 'ADMIN' ? 'Tous les parcours' : 'Mes parcours'}</h2>
            <a class="bouton" href="${pageContext.request.contextPath}/prof/parcours/nouveau">+ Nouveau parcours</a>
        </div>
        <div class="carte tableau">
            <table>
                <tr>
                    <th>Titre</th>
                    <th>Niveau</th>
                    <c:if test="${sessionScope.user.role == 'ADMIN'}"><th>Professeur</th></c:if>
                    <th>Micro-cours</th>
                    <th>Inscrits</th>
                    <th>État</th>
                    <th></th>
                </tr>
                <c:forEach var="p" items="${parcoursProf}">
                    <tr>
                        <td><strong><c:out value="${p.titre}"/></strong></td>
                        <td><span class="niveau ${p.niveau}">${p.niveau}</span></td>
                        <c:if test="${sessionScope.user.role == 'ADMIN'}"><td><c:out value="${p.professeur}"/></td></c:if>
                        <td>${p.nbMicroCours}</td>
                        <td>${p.nbInscrits}</td>
                        <td><span class="etat ${p.publie ? 'publie' : 'brouillon'}">${p.publie ? 'Publié' : 'Brouillon'}</span></td>
                        <td><a class="bouton gris" href="${pageContext.request.contextPath}/prof/parcours?id=${p.id}">Gérer</a></td>
                    </tr>
                </c:forEach>
                <c:if test="${empty parcoursProf}">
                    <tr><td colspan="7">Aucun parcours pour l'instant.</td></tr>
                </c:if>
            </table>
        </div>
    </c:if>
</main>
</body>
</html>
