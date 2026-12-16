
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Gestion des étudiants - SUPDECO</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>

<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">

        <!-- Logo et nom de SUPDECO -->
        <a class="navbar-brand d-flex align-items-center"
           href="${pageContext.request.contextPath}/etudiants?action=liste">

            <img src="${pageContext.request.contextPath}/images/logo-supdeco.png"
                 alt="Logo SUPDECO"
                 style="height: 45px; width: auto; max-width: 150px; object-fit: contain;"
                 class="me-2">

            <span>SUPDECO | Gestion</span>
        </a>

        <!-- Menu de navigation -->
        <div class="navbar-nav">
            <a class="nav-link"
               href="${pageContext.request.contextPath}/etudiants?action=liste">
                <i class="bi bi-people-fill me-1"></i>
                Étudiants
            </a>
        </div>

    </div>
</nav>

<main class="container pb-4">
