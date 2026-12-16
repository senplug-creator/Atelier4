package com.supdeco.atelier4.controleur;

import com.supdeco.atelier4.model.Etudiant;
import com.supdeco.atelier4.service.EtudiantService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "EtudiantControleur", urlPatterns = "/etudiants")
public class EtudiantControleur extends HttpServlet {
    private EtudiantService service;

    @Override
    public void init() {
        service = new EtudiantService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.isBlank()) action = "liste";

        switch (action) {
            case "liste" -> {
                req.setAttribute("etudiants", service.listerTous());
                req.getRequestDispatcher("/vues/liste_etudiants.jsp").forward(req, resp);
            }
            case "nouveau" -> req.getRequestDispatcher("/vues/form_etudiant.jsp").forward(req, resp);
            case "modifier" -> afficherModification(req, resp);
            case "supprimer" -> supprimer(req, resp);
            default -> resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Action inconnue");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String nom = nettoyer(req.getParameter("nom"));
        String prenom = nettoyer(req.getParameter("prenom"));
        String idParam = req.getParameter("id");

        Etudiant etudiant = new Etudiant(nom, prenom);
        boolean modification = idParam != null && !idParam.isBlank() && !"0".equals(idParam);
        boolean succes;
        if (modification) {
            try {
                etudiant.setId(Integer.parseInt(idParam));
            } catch (NumberFormatException e) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Identifiant invalide");
                return;
            }
            succes = service.modifier(etudiant);
        } else {
            succes = service.ajouter(etudiant);
        }

        if (succes) {
            flash(req, "success", modification ? "Étudiant modifié avec succès." : "Étudiant ajouté avec succès.");
            resp.sendRedirect(req.getContextPath() + "/etudiants?action=liste");
        } else {
            req.setAttribute("etudiant", etudiant);
            req.setAttribute("erreur", "Veuillez saisir un nom et un prénom d'au moins 2 caractères.");
            req.getRequestDispatcher("/vues/form_etudiant.jsp").forward(req, resp);
        }
    }

    private void afficherModification(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Integer id = lireId(req, resp);
        if (id == null) return;
        Etudiant etudiant = service.chercherParId(id);
        if (etudiant == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Étudiant introuvable");
            return;
        }
        req.setAttribute("etudiant", etudiant);
        req.getRequestDispatcher("/vues/form_etudiant.jsp").forward(req, resp);
    }

    private void supprimer(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        Integer id = lireId(req, resp);
        if (id == null) return;
        if (service.chercherParId(id) == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Étudiant introuvable");
            return;
        }
        service.supprimer(id);
        flash(req, "success", "Étudiant supprimé avec succès.");
        resp.sendRedirect(req.getContextPath() + "/etudiants?action=liste");
    }

    private Integer lireId(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            return Integer.valueOf(req.getParameter("id"));
        } catch (RuntimeException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Identifiant manquant ou invalide");
            return null;
        }
    }

    private void flash(HttpServletRequest req, String type, String message) {
        req.getSession().setAttribute("typeFlash", type);
        req.getSession().setAttribute("messageFlash", message);
    }

    private String nettoyer(String valeur) {
        return valeur == null ? "" : valeur.trim();
    }
}
