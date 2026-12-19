<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Utilisateurs - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../_barre.jspf" %>

<main class="contenu">
    <h1>Gestion des utilisateurs</h1>
    <p class="petit" style="margin-top:-6px; margin-bottom:20px">${utilisateurs.size()} comptes</p>
    <%@ include file="../_messages.jspf" %>

    <div class="carte tableau">
    <table>
        <tr>
            <th>Nom</th>
            <th>E-mail</th>
            <th>Inscrit le</th>
            <th>Rôle</th>
            <th>Actif</th>
            <th></th>
        </tr>
        <c:forEach var="u" items="${utilisateurs}">
            <tr>
                <td style="display:flex; align-items:center; gap:10px">
                    <span class="avatar" style="width:32px; height:32px; font-size:12px">${u.prenom.substring(0, 1)}${u.nom.substring(0, 1)}</span>
                    <strong><c:out value="${u.prenom}"/> <c:out value="${u.nom}"/></strong>
                    <c:if test="${!u.actif}"><span class="etat brouillon">désactivé</span></c:if>
                </td>
                <td><c:out value="${u.email}"/></td>
                <td>${u.dateInscription.toLocalDate()}</td>
                <%-- les champs sont reliés au formulaire de la dernière colonne avec l'attribut form --%>
                <td>
                    <select name="role" form="f${u.id}" style="width:auto">
                        <c:forEach var="r" items="${roles}">
                            <option value="${r}" ${r == u.role ? 'selected' : ''}>${r}</option>
                        </c:forEach>
                    </select>
                </td>
                <td><input type="checkbox" name="actif" form="f${u.id}" ${u.actif ? 'checked' : ''}></td>
                <td>
                    <c:if test="${u.id != sessionScope.user.id}">
                        <form id="f${u.id}" method="post" action="${pageContext.request.contextPath}/admin/utilisateurs">
                            <input type="hidden" name="id" value="${u.id}">
                            <button type="submit">Enregistrer</button>
                        </form>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
    </table>
    </div>
</main>
</body>
</html>
