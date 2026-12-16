# TP04 — Gestion des étudiants (MVC)

Application Java Web Maven basée sur Jakarta Servlet, JSP et JSTL.

## Prérequis
- JDK 21 (ou supérieur compatible)
- IntelliJ IDEA
- Apache Tomcat 11
- Connexion Internet au premier import Maven pour télécharger les dépendances

## Importer dans IntelliJ IDEA
1. Décompressez `Atelier4-main.zip` dans un dossier.
2. Ouvrez le dossier `Atelier4-main` dans IntelliJ IDEA.
3. Ouvrez `pom.xml`, puis choisissez **Load Maven Project** si IntelliJ le propose.
4. Vérifiez que le Project SDK est configuré sur JDK 21 ou supérieur.

## Lancer avec Tomcat 11
1. Ajoutez une configuration **Tomcat Server > Local**.
2. Dans **Deployment**, ajoutez `Atelier4:war exploded`.
3. Réglez **Application context** sur `/Atelier4`.
4. Démarrez Tomcat.
5. Ouvrez `http://localhost:8080/Atelier4/`.

L'application redirige vers `/etudiants?action=liste`.

## Fonctionnalités
- Afficher la liste des étudiants
- Ajouter un étudiant
- Modifier un étudiant
- Supprimer un étudiant
- Validation des champs côté navigateur et côté serveur
- Messages flash après les opérations

## Remarque sur les données
Les étudiants sont conservés en mémoire dans une liste Java statique. Les données sont donc réinitialisées lorsque l'application est redémarrée. Aucune base de données n'est nécessaire pour ce TP.

## Construction Maven
Depuis le dossier du projet :

```bash
./mvnw clean package
```

Sous Windows :

```bat
mvnw.cmd clean package
```

Le fichier WAR généré sera `target/Atelier4.war`.
