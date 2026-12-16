package com.supdeco.atelier4.model;

import java.util.ArrayList;
import java.util.List;

public class EtudiantDAO {
    private static List<Etudiant> bdd = new ArrayList<>();
    private static int compteur = 1;

    // Retourne la liste des Etudiants
    public List<Etudiant> findAll() {
        return new ArrayList<>(bdd);
    }

    // Retourne un etudiant par son id
    public Etudiant findById(int id) {
        for (Etudiant e : bdd) {
            if (e.getId() == id) return e;
        }
        return null;
    }

    // Mise a jour d'un etudiant
    public void update(Etudiant e) {
        Etudiant existant = findById(e.getId());
        if (existant != null) {
            existant.setNom(e.getNom());
            existant.setPrenom(e.getPrenom());
        }
    }
    public void save(Etudiant e) {
        e.setId(compteur++);
        bdd.add(e);
    }

    public void delete(int id) {
        bdd.removeIf(e -> e.getId() == id);
    }
}
