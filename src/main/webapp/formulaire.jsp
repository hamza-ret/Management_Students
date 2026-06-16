<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Student" %>
<%
    Student etudiant = (Student) request.getAttribute("etudiant");
    boolean isModif  = (etudiant != null);
%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title><%= isModif ? "Modifier" : "Ajouter" %> un étudiant</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      font-family: 'Segoe UI', Arial, sans-serif;
      background: #eef2f7;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 30px 20px;
    }

    .carte {
      background: white;
      padding: 36px 32px;
      width: 100%;
      max-width: 460px;
      border-radius: 12px;
      box-shadow: 0 4px 20px rgba(0,0,0,.1);
    }

    .carte h1 {
      font-size: 1.35rem;
      color: #1e3a5f;
      margin-bottom: 28px;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    label {
      display: block;
      margin-bottom: 5px;
      font-size: 13px;
      font-weight: 600;
      color: #374151;
      letter-spacing: .03em;
      text-transform: uppercase;
    }

    input[type="text"],
    input[type="email"] {
      width: 100%;
      padding: 10px 12px;
      margin-bottom: 18px;
      border: 1px solid #d1d5db;
      border-radius: 6px;
      font-size: 14px;
      color: #111827;
      transition: border-color .2s, box-shadow .2s;
      outline: none;
    }

    input[type="text"]:focus,
    input[type="email"]:focus {
      border-color: #2563eb;
      box-shadow: 0 0 0 3px rgba(37,99,235,.15);
    }

    .row-2 {
      display: flex;
      gap: 14px;
    }
    .row-2 > div { flex: 1; }

    .footer {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 6px;
    }

    .btn {
      padding: 10px 22px;
      border: none;
      border-radius: 6px;
      font-size: 14px;
      font-weight: 600;
      cursor: pointer;
      text-decoration: none;
      transition: opacity .2s;
    }
    .btn:hover { opacity: .88; }
    .btn-valider { background: #2563eb; color: white; }
    .btn-retour  { background: #e5e7eb; color: #374151; }
  </style>
</head>
<body>

  <div class="carte">
    <h1><%= isModif ? "✏ Modifier" : "➕ Ajouter" %> un étudiant</h1>

    <form action="etudiants" method="post">

      <% if (isModif) { %>
        <input type="hidden" name="action" value="modifier"/>
        <input type="hidden" name="id"     value="<%= etudiant.getId() %>"/>
      <% } else { %>
        <input type="hidden" name="action" value="ajouter"/>
      <% } %>

      <div class="row-2">
        <div>
          <label>Nom</label>
          <input type="text" name="nom"
                 value="<%= isModif ? etudiant.getNom() : "" %>"
                 placeholder="Ex : Benali" required/>
        </div>
        <div>
          <label>Prénom</label>
          <input type="text" name="prenom"
                 value="<%= isModif ? etudiant.getPrenom() : "" %>"
                 placeholder="Ex : Ahmed" required/>
        </div>
      </div>

      <label>Email</label>
      <input type="email" name="email"
             value="<%= isModif ? etudiant.getEmail() : "" %>"
             placeholder="adresse@email.com" required/>

      <label>Filière</label>
      <input type="text" name="filiere"
             value="<%= isModif ? etudiant.getFiliere() : "" %>"
             placeholder="Ex : Informatique" required/>

      <div class="footer">
        <button type="submit" class="btn btn-valider">
          <%= isModif ? "Mettre à jour" : "Enregistrer" %>
        </button>
        <a href="etudiants" class="btn btn-retour">Annuler</a>
      </div>

    </form>
  </div>

</body>
</html>
