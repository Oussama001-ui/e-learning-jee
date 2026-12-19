<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${quiz.titre}"/> - Learn with us</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="_barre.jspf" %>

<main class="contenu" style="max-width:820px">
    <p><a href="${pageContext.request.contextPath}/cours?id=${cours.id}">&larr; Retour au cours</a></p>

    <div class="carte quiz-entete">
        <div style="display:flex; justify-content:space-between; align-items:center">
            <div>
                <h1 style="font-size:22px; margin:0"><c:out value="${quiz.titre}"/></h1>
                <span class="petit">
                    ${quiz.questions.size()} questions &middot; ${quiz.noteReussite} % pour réussir
                    &middot; ${quiz.dureeMinutes} min conseillées
                </span>
            </div>
            <strong><span id="nbRepondues">0</span> / ${quiz.questions.size()}</strong>
        </div>
        <div class="progression"><div id="barreQuiz" style="width:0%"></div></div>
    </div>

    <form id="formQuiz" method="post" action="${pageContext.request.contextPath}/quiz?cours=${cours.id}">
        <c:forEach var="q" items="${quiz.questions}" varStatus="i">
            <div class="carte question">
                <span class="numero">Question ${i.count}</span>
                <h3><c:out value="${q.enonce}"/></h3>
                <c:forEach var="ch" items="${q.choix}">
                    <label class="option">
                        <input type="radio" name="q${q.id}" value="${ch.id}" required>
                        <c:out value="${ch.texte}"/>
                    </label>
                </c:forEach>
            </div>
        </c:forEach>
        <c:if test="${sessionScope.user.role == 'ETUDIANT'}">
            <div class="valider"><button type="submit">Valider mes réponses</button></div>
        </c:if>
    </form>

    <c:if test="${not empty tentatives}">
        <div class="carte tableau">
            <h2 style="margin:18px 20px 10px">Mes dernières tentatives</h2>
            <table>
                <tr><th>Date</th><th>Note</th><th>Résultat</th></tr>
                <c:forEach var="t" items="${tentatives}">
                    <tr>
                        <td>${t.datePassage.toLocalDate()} à ${t.datePassage.toLocalTime().withNano(0)}</td>
                        <td><strong>${t.note} %</strong></td>
                        <td><span class="etat ${t.reussi ? 'publie' : 'brouillon'}">${t.reussi ? 'Réussi' : 'Échoué'}</span></td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </c:if>
</main>

<script>
    // compteur de questions répondues
    var total = ${quiz.questions.size()};
    document.getElementById("formQuiz").addEventListener("change", function () {
        var nb = document.querySelectorAll("#formQuiz input[type=radio]:checked").length;
        document.getElementById("nbRepondues").textContent = nb;
        document.getElementById("barreQuiz").style.width = (nb * 100 / total) + "%";
    });
</script>
</body>
</html>
