<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Nouveau parcours - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../_barre.jspf" %>

<main class="contenu">
    <div class="carte" style="max-width:640px; margin:0 auto">
        <h1>Nouveau parcours</h1>

        <c:if test="${not empty erreur}">
            <div class="message erreur"><c:out value="${erreur}"/></div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/prof/parcours/nouveau">
            <label for="titre">Titre</label>
            <input type="text" id="titre" name="titre" maxlength="150" value="<c:out value='${titre}'/>" required>

            <label for="description">Description</label>
            <textarea id="description" name="description"><c:out value="${description}"/></textarea>

            <label for="niveau">Niveau</label>
            <select id="niveau" name="niveau">
                <c:forEach var="n" items="${niveaux}">
                    <option value="${n}">${n}</option>
                </c:forEach>
            </select>

            <p class="petit">Le parcours est créé en brouillon : il sera visible après publication.</p>
            <button type="submit">Créer le parcours</button>
        </form>
    </div>
</main>
</body>
</html>
