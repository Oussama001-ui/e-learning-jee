<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Erreur - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="carte page-erreur">
    <div class="code">${pageContext.errorData.statusCode}</div>
    <h1>
        ${pageContext.errorData.statusCode == 404 ? "Page introuvable"
          : pageContext.errorData.statusCode == 403 ? "Accès refusé"
          : "Une erreur est survenue"}
    </h1>
    <p class="petit">
        ${pageContext.errorData.statusCode == 404 ? "La page que vous cherchez n'existe pas ou a été déplacée."
          : pageContext.errorData.statusCode == 403 ? "Vous n'avez pas les droits pour voir cette page."
          : "Réessayez dans quelques instants."}
    </p>
    <a class="bouton" href="${pageContext.request.contextPath}/dashboard">Retour au tableau de bord</a>
</div>
</body>
</html>
