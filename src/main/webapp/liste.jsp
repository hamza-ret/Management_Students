<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Student, java.util.List" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title>Gestion des Étudiants</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      font-family: 'Segoe UI', Arial, sans-serif;
      background: #eef2f7;
      min-height: 100vh;
      padding: 40px 20px;
    }

    .container {
      max-width: 860px;
      margin: 0 auto;
    }

    header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 28px;
    }

    header h1 {
      font-size: 1.6rem;
      color: #1e3a5f;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .btn-ajouter {
      background: #2563eb;
      color: white;
      padding: 9px 20px;
      border-radius: 6px;
      text-decoration: none;
      font-size: 14px;
      font-weight: 600;
      transition: background .2s;
    }
    .btn-ajouter:hover { background: #1d4ed8; }

    .card {
      background: white;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0,0,0,.08);
      overflow: hidden;
    }

    table {
      width: 100%;
      border-collapse: collapse;
    }

    thead tr {
      background: #1e3a5f;
      color: white;
    }

    th {
      padding: 13px 16px;
      text-align: left;
      font-size: 13px;
      letter-spacing: .05em;
      text-transform: uppercase;
    }

    td {
      padding: 12px 16px;
      font-size: 14px;
      color: #374151;
      border-bottom: 1px solid #f0f0f0;
    }

    tr:last-child td { border-bottom: none; }
    tbody tr:hover { background: #f5f8ff; }

    .badge-id {
      background: #e0e7ff;
      color: #3730a3;
      border-radius: 4px;
      padding: 2px 8px;
      font-size: 12px;
      font-weight: 700;
    }

    .badge-filiere {
      background: #d1fae5;
      color: #065f46;
      border-radius: 12px;
      padding: 3px 10px;
      font-size: 12px;
      font-weight: 600;
    }

    .actions { display: flex; gap: 8px; }

    .btn {
      padding: 5px 12px;
      border-radius: 5px;
      font-size: 12px;
      font-weight: 600;
      text-decoration: none;
      transition: opacity .2s;
    }
    .btn:hover { opacity: .85; }
    .btn-modif { background: #fbbf24; color: #1f2937; }
    .btn-suppr { background: #ef4444; color: white; }

    .vide {
      text-align: center;
      padding: 40px;
      color: #9ca3af;
      font-size: 15px;
    }
  </style>
</head>
<body>
<div class="container">

  <header>
    <h1>🎓 Gestion des Étudiants</h1>
    <a href="etudiants?action=formulaireAjout" class="btn-ajouter">+ Ajouter</a>
  </header>

  <div class="card">
    <table>
      <thead>
        <tr>
          <th>ID</th>
          <th>Nom</th>
          <th>Prénom</th>
          <th>Email</th>
          <th>Filière</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
<%
    List<Student> etudiants = (List<Student>) request.getAttribute("etudiants");
    if (etudiants == null || etudiants.isEmpty()) {
%>
        <tr><td colspan="6" class="vide">Aucun étudiant enregistré.</td></tr>
<%
    } else {
        for (Student e : etudiants) {
%>
        <tr>
          <td><span class="badge-id">#<%= e.getId() %></span></td>
          <td><strong><%= e.getNom() %></strong></td>
          <td><%= e.getPrenom() %></td>
          <td><%= e.getEmail() %></td>
          <td><span class="badge-filiere"><%= e.getFiliere() %></span></td>
          <td>
            <div class="actions">
              <a href="etudiants?action=formulaireModif&id=<%= e.getId() %>" class="btn btn-modif">✏ Modifier</a>
              <a href="etudiants?action=supprimer&id=<%= e.getId() %>" class="btn btn-suppr"
                 onclick="return confirm('Supprimer cet étudiant ?')">✕ Supprimer</a>
            </div>
          </td>
        </tr>
<%
        }
    }
%>
      </tbody>
    </table>
  </div>

</div>
</body>
</html>
