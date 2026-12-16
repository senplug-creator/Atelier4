package com.supdeco.atelier4.service;

import com.supdeco.atelier4.model.Etudiant;
import com.supdeco.atelier4.model.EtudiantDAO;
import java.util.List;

public class EtudiantService {
    private final EtudiantDAO dao = new EtudiantDAO();

    public List<Etudiant> listerTous() { return dao.findAll(); }
    public Etudiant chercherParId(int id) { return dao.findById(id); }

    public boolean ajouter(Etudiant e) {
        if (!valide(e)) return false;
        dao.save(e);
        return true;
    }

    public boolean modifier(Etudiant e) {
        if (!valide(e) || dao.findById(e.getId()) == null) return false;
        dao.update(e);
        return true;
    }

    public void supprimer(int id) { dao.delete(id); }

    private boolean valide(Etudiant e) {
        return e != null && e.getNom() != null && e.getNom().trim().length() >= 2
                && e.getPrenom() != null && e.getPrenom().trim().length() >= 2;
    }
}
