<%@ page import="java.util.*,model.Note" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Notes List</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        :root{
            --bg1:#0f172a;
            --bg2:#0b1020;
            --accent-grad:linear-gradient(90deg,#7c3aed,#06b6d4);
            --text: #e6eef8;
            --muted:rgba(255,255,255,0.7);
        }

        body{
            margin:0;
            font-family:'Inter', sans-serif;
            background: linear-gradient(180deg,var(--bg1),var(--bg2));
            color:var(--text);
            padding:40px 20px;
        }

        h2{
            text-align:center;
            font-size:28px;
            margin-bottom:20px;
            animation: fadeIn 1.2s ease;
        }

        @keyframes fadeIn{
            0%{opacity:0; transform:translateY(-10px);}    
            100%{opacity:1; transform:translateY(0);}    
        }

        a.add-btn{
            display:inline-block;
            padding:10px 18px;
            margin-bottom:25px;
            background: var(--accent-grad);
            color:white;
            border-radius:12px;
            text-decoration:none;
            font-weight:600;
            transition: transform .3s, box-shadow .3s;
        }
        a.add-btn:hover{
            transform: translateY(-4px);
            box-shadow:0 12px 24px rgba(0,0,0,0.3);
        }

        table{
            width:100%;
            max-width:900px;
            margin:auto;
            border-collapse:collapse;
            background: rgba(255,255,255,0.06);
            border-radius:14px;
            overflow:hidden;
            box-shadow:0 12px 40px rgba(0,0,0,0.4);
            animation: slideUp .9s ease;
        }

        @keyframes slideUp{
            0%{opacity:0; transform: translateY(20px);}  
            100%{opacity:1; transform: translateY(0);}  
        }

        th{
            background: rgba(255,255,255,0.08);
            padding:14px 10px;
            font-size:15px;
            letter-spacing:.5px;
        }

        td{
            padding:14px 12px;
            background: rgba(255,255,255,0.03);
            border-bottom:1px solid rgba(255,255,255,0.05);
            transition: background .25s;
        }

        tr:hover td{
            background: rgba(255,255,255,0.08);
        }

        a.action{
            color:#38bdf8;
            font-weight:600;
            text-decoration:none;
            margin:0 6px;
            transition:color .3s, transform .3s;
        }
        a.action:hover{
            color:#7c3aed;
            transform:scale(1.1);
        }

        .container{
            text-align:center;
        }
    </style>
</head>
<body>

<h2>Online Notes Keeper</h2>

<div class="container">
    <a href="notes?action=new" class="add-btn">+ Add New Note</a>
</div>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Content</th>
        <th>Actions</th>
    </tr>

    <% List<Note> list = (List<Note>) request.getAttribute("listNotes");
       for (Note n : list) { %>

    <tr>
        <td><%= n.getId() %></td>
        <td><%= n.getTitle() %></td>
        <td><%= n.getContent() %></td>
        <td>
            <a class="action" href="notes?action=edit&id=<%= n.getId() %>">Edit</a>|
            <a class="action" href="notes?action=delete&id=<%= n.getId() %>">Delete</a>
        </td>
    </tr>

    <% } %>
</table>

</body>
</html>