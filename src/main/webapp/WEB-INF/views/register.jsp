<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Inscription - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-auth">
    <%@ include file="_auth-logo.jspf" %>

    <div class="auth-centre">
        <div class="formulaire carte">
            <h1>Créer un compte</h1>
            <p class="petit">Inscription gratuite, en moins d'une minute.</p>

            <c:if test="${not empty erreur}">
                <div class="message erreur"><c:out value="${erreur}"/></div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/register">
                <div class="deux-colonnes">
                    <div>
                        <label for="prenom">Prénom</label>
                        <input type="text" id="prenom" name="prenom" value="<c:out value='${prenom}'/>" required>
                    </div>
                    <div>
                        <label for="nom">Nom</label>
                        <input type="text" id="nom" name="nom" value="<c:out value='${nom}'/>" required>
                    </div>
                </div>

                <label for="email">Adresse e-mail</label>
                <input type="email" id="email" name="email" placeholder="nom@exemple.com"
                       value="<c:out value='${email}'/>" required>

                <label for="motDePasse">Mot de passe</label>
                <input type="password" id="motDePasse" name="motDePasse" placeholder="8 caractères minimum" required>

                <label for="confirmation">Confirmer le mot de passe</label>
                <input type="password" id="confirmation" name="confirmation" required>

                <button type="submit">S'inscrire</button>
            </form>

            <p class="petit" style="text-align:center; margin-top:24px">
                Déjà inscrit ?
                <a href="${pageContext.request.contextPath}/login">Se connecter</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>
