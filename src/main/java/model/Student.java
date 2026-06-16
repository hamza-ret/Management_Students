package model;

// La classe Student représente un étudiant
// Chaque champ = une colonne dans la table MySQL
public class Student {

    private long   id;
    private String nom;
    private String prenom;
    private String email;
    private String filiere;

    // Constructeur vide (obligatoire)
    public Student() {}

    // Constructeur avec tous les champs
    public Student(long id, String nom, String prenom, String email, String filiere) {
        this.id      = id;
        this.nom     = nom;
        this.prenom  = prenom;
        this.email   = email;
        this.filiere = filiere;
    }

    // Getters
    public long   getId()      { return id; }
    public String getNom()     { return nom; }
    public String getPrenom()  { return prenom; }
    public String getEmail()   { return email; }
    public String getFiliere() { return filiere; }

    // Setters
    public void setId(long id)           { this.id = id; }
    public void setNom(String nom)       { this.nom = nom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }
    public void setEmail(String email)   { this.email = email; }
    public void setFiliere(String f)     { this.filiere = f; }
}
