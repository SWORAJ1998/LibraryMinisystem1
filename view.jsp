<%@ page import="java.util.*,com.library.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>📖 Book List | SK Library</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body {
      margin: 0;
      font-family: 'Inter', sans-serif;
      background: #f2f4f8;
      padding: 40px;
      color: #333;
    }

    h2 {
      text-align: center;
      color: #2c3e50;
      font-size: 28px;
      margin-bottom: 30px;
    }

    table {
      width: 90%;
      margin: auto;
      border-collapse: collapse;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
      background: #fff;
      border-radius: 10px;
      overflow: hidden;
    }

    th, td {
      padding: 16px 20px;
      text-align: left;
    }

    th {
      background-color: #34495e;
      color: #fff;
      font-weight: 600;
      font-size: 16px;
    }

    tr:nth-child(even) {
      background-color: #f9f9f9;
    }

    tr:hover {
      background-color: #ecf0f1;
      transition: background 0.3s ease;
    }

    .home-link {
      display: block;
      width: max-content;
      margin: 30px auto 0;
      padding: 12px 25px;
      background: #3498db;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      font-weight: 600;
      transition: background 0.3s;
    }

    .home-link:hover {
      background: #2c80b4;
    }

    @media screen and (max-width: 768px) {
      table, th, td {
        font-size: 14px;
        padding: 10px;
      }

      h2 {
        font-size: 22px;
      }
    }
  </style>
</head>
<body>
  <h2>📚 Book List</h2>

  <table>
    <tr>
      <th>ID</th>
      <th>Title</th>
      <th>Author</th>
    </tr>
    <%
      List<Book> books = BookDao.getAllBooks();
      for (Book b : books) {
    %>
    <tr>
      <td><%= b.getId() %></td>
      <td><%= b.getTitle() %></td>
      <td><%= b.getAuthor() %></td>
    </tr>
    <% } %>
  </table>

  <a href="dashboard.html" class="home-link">🏠 Back to Home</a>
</body>
</html>
