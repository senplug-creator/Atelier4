<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="commun/header.jsp" %>

<c:set var="modeModification" value="${not empty etudiant}"/>
<h1 class="h2 mb-4">
    <c:choose><c:when test="${modeModification}"><i class="bi bi-pencil-square"></i> Modifier l'étudiant</c:when>
        <c:otherwise><i class="bi bi-person-plus-fill"></i> Ajouter un étudiant</c:otherwise></c:choose>
</h1>

<c:if test="${not empty erreur}"><div class="alert alert-danger"><c:out value="${erreur}"/></div></c:if>
<form method="post" action="${pageContext.request.contextPath}/etudiants" class="needs-validation" novalidate>
    <input type="hidden" name="id" value="${modeModification ? etudiant.id : 0}">
    <div class="mb-3">
        <label for="nom" class="form-label">Nom</label>
        <input id="nom" type="text" name="nom" class="form-control" required minlength="2" maxlength="80"
               value="${fn:escapeXml(etudiant.nom)}" autocomplete="family-name">
        <div class="invalid-feedback">Le nom est obligatoire (2 caractères minimum).</div>
    </div>
    <div class="mb-3">
        <label for="prenom" class="form-label">Prénom</label>
        <input id="prenom" type="text" name="prenom" class="form-control" required minlength="2" maxlength="80"
               value="${fn:escapeXml(etudiant.prenom)}" autocomplete="given-name">
        <div class="invalid-feedback">Le prénom est obligatoire (2 caractères minimum).</div>
    </div>
    <button type="submit" class="btn btn-success"><i class="bi bi-save"></i> Enregistrer</button>
    <a href="${pageContext.request.contextPath}/etudiants?action=liste" class="btn btn-secondary">Annuler</a>
</form>
<script>
(() => {
    'use strict';
    document.querySelectorAll('.needs-validation').forEach(form => {
        form.addEventListener('submit', event => {
            if (!form.checkValidity()) { event.preventDefault(); event.stopPropagation(); }
            form.classList.add('was-validated');
        });
    });
})();
</script>
<%@ include file="commun/footer.jsp" %>
