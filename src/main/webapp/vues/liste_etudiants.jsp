<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="commun/header.jsp" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h1 class="h2 mb-0"><i class="bi bi-people-fill"></i> Liste des étudiants</h1>
    <a href="${pageContext.request.contextPath}/etudiants?action=nouveau" class="btn btn-primary">
        <i class="bi bi-plus-lg"></i> Ajouter un étudiant
    </a>
</div>

<c:if test="${not empty sessionScope.messageFlash}">
    <div class="alert alert-${sessionScope.typeFlash} alert-dismissible fade show" role="alert">
        <c:out value="${sessionScope.messageFlash}"/>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Fermer"></button>
    </div>
    <c:remove var="messageFlash" scope="session"/>
    <c:remove var="typeFlash" scope="session"/>
</c:if>

<div class="table-responsive">
<table class="table table-striped table-hover align-middle">
    <thead class="table-dark"><tr><th>ID</th><th>Nom</th><th>Prénom</th><th>Actions</th></tr></thead>
    <tbody>
    <c:forEach var="etudiant" items="${etudiants}">
        <tr>
            <td><c:out value="${etudiant.id}"/></td>
            <td><c:out value="${etudiant.nom}"/></td>
            <td><c:out value="${etudiant.prenom}"/></td>
            <td class="text-nowrap">
                <a href="${pageContext.request.contextPath}/etudiants?action=modifier&amp;id=${etudiant.id}"
                   class="btn btn-sm btn-outline-secondary" title="Modifier"><i class="bi bi-pencil-square"></i></a>
                <a href="${pageContext.request.contextPath}/etudiants?action=supprimer&amp;id=${etudiant.id}"
                   class="btn btn-sm btn-outline-danger" title="Supprimer"
                   onclick="return confirm('Confirmer la suppression de cet étudiant ?');"><i class="bi bi-trash"></i></a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</div>
<c:if test="${empty etudiants}">
    <div class="alert alert-info"><i class="bi bi-info-circle"></i> Aucun étudiant enregistré.</div>
</c:if>
<%@ include file="commun/footer.jsp" %>
