<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Certificat - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="_barre.jspf" %>

<main class="contenu" style="max-width:900px">
    <div class="certificat">
        <div class="titre-certificat">Certificat de réussite</div>
        <p style="margin-top:30px">La plateforme Learn with us certifie que</p>
        <div class="nom"><c:out value="${etudiant.prenom}"/> <c:out value="${etudiant.nom}"/></div>
        <p>a terminé avec succès le parcours</p>
        <h1><c:out value="${parcours.titre}"/></h1>
        <p class="petit">
            Niveau ${parcours.niveau} &middot; ${parcours.microCours.size()} micro-cours &middot;
            Professeur : <c:out value="${parcours.prof.prenom}"/> <c:out value="${parcours.prof.nom}"/>
        </p>
        <div class="sceau">&#9733;</div>
        <p class="petit">Délivré le ${date}</p>
    </div>
    <p class="pas-imprimer" style="text-align:center; margin-top:24px">
        <button onclick="window.print()">Imprimer / enregistrer en PDF</button>
    </p>
</main>
</body>
</html>
