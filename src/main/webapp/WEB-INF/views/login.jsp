<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Connexion - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-auth">
    <%@ include file="_auth-logo.jspf" %>

    <div class="auth-centre">
        <div class="formulaire carte">
            <h1>Connexion</h1>
            <p class="petit">Content de vous revoir ! Connectez-vous pour continuer.</p>

            <c:if test="${param.inscrit == '1'}">
                <div class="message info">Compte créé ! Vous pouvez vous connecter.</div>
            </c:if>
            <c:if test="${not empty erreur}">
                <div class="message erreur"><c:out value="${erreur}"/></div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/login">
                <label for="email">Adresse e-mail</label>
                <input type="email" id="email" name="email" placeholder="nom@exemple.com"
                       value="<c:out value='${email}'/>" required>

                <label for="motDePasse">Mot de passe</label>
                <input type="password" id="motDePasse" name="motDePasse" placeholder="••••••••" required>

                <button type="submit">Se connecter</button>
            </form>

            <p class="petit" style="text-align:center; margin-top:24px">
                Pas encore de compte ?
                <a href="${pageContext.request.contextPath}/register">Créer un compte</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>
