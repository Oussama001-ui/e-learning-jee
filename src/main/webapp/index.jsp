<%-- page d'accueil : on envoie directement vers le tableau de bord (ou le login) --%>
<% response.sendRedirect(request.getContextPath() + "/dashboard"); %>
