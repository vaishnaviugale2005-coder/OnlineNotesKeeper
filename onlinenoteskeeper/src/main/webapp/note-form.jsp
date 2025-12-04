<%@ page import="model.Note" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Note Form</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root{
            --bg1: #0f172a; /* deep navy */
            --bg2: #0b1020; /* darker */
            --card: rgba(255,255,255,0.06);
            --glass: rgba(255,255,255,0.04);
            --accent: linear-gradient(90deg,#7c3aed,#06b6d4);
            --muted: rgba(255,255,255,0.7);
        }
        /* animated gradient background */
        @keyframes gradientShift{
            0%{background-position:0% 50%}
            50%{background-position:100% 50%}
            100%{background-position:0% 50%}
        }
        html,body{
            height:100%;
            margin:0;
            font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, 'Helvetica Neue', Arial;
            background: radial-gradient(1200px 600px at 10% 10%, rgba(124,58,237,0.12), transparent),
                        radial-gradient(900px 500px at 90% 90%, rgba(6,182,212,0.08), transparent),
                        linear-gradient(180deg,var(--bg1),var(--bg2));
            color: #e6eef8;
            -webkit-font-smoothing:antialiased;
            -moz-osx-font-smoothing:grayscale;
        }

        .wrap{
            min-height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            padding:40px 20px;
            box-sizing:border-box;
        }

        .card{
            width:100%;
            max-width:720px;
            background: linear-gradient(180deg, rgba(255,255,255,0.03), rgba(255,255,255,0.02));
            border-radius:18px;
            padding:28px;
            box-shadow: 0 10px 30px rgba(2,6,23,0.7), inset 0 1px 0 rgba(255,255,255,0.02);
            border: 1px solid rgba(255,255,255,0.04);
            transform: translateY(0);
            transition: transform 350ms cubic-bezier(.2,.9,.2,1), box-shadow 250ms;
        }
        .card:hover{ transform: translateY(-6px); box-shadow:0 20px 50px rgba(2,6,23,0.85);} 

        .header{
            display:flex;
            align-items:center;
            gap:16px;
            margin-bottom:18px;
        }
        .logo{
            width:56px;height:56px;border-radius:12px;
            background:var(--accent);
            display:flex;align-items:center;justify-content:center;
            font-weight:700;font-size:18px;color:white;
            box-shadow: 0 6px 18px rgba(124,58,237,0.18);
            transform: rotate(-6deg);
        }
        h2{margin:0;font-size:20px;letter-spacing:0.2px}
        p.lead{margin:0;color:var(--muted);font-size:13px}

        form{display:block;margin-top:18px}
        .field{margin-bottom:14px;position:relative}

        label{display:block;font-size:13px;margin-bottom:8px;color:rgba(230,238,248,0.85)}
        input[type=text], textarea{
            width:100%;
            padding:12px 14px;
            border-radius:12px;
            border:1px solid rgba(255,255,255,0.04);
            background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
            color: #eaf6ff;
            box-sizing:border-box;
            outline:none;
            transition: box-shadow 220ms, transform 220ms, border-color 220ms;
            resize:vertical;
            min-height:44px;
            font-size:14px;
        }
        input[type=text]:focus, textarea:focus{
            box-shadow: 0 6px 24px rgba(6,182,212,0.06), 0 2px 6px rgba(124,58,237,0.04);
            border-color: rgba(6,182,212,0.35);
            transform: translateY(-2px);
        }
        textarea{min-height:120px;padding-top:14px;padding-bottom:14px}

        /* subtle floating helper */
        .hint{
            font-size:12px;color:rgba(230,238,248,0.6);margin-top:6px
        }

        .actions{display:flex;gap:12px;align-items:center;margin-top:6px}
        .btn{
            padding:10px 16px;border-radius:12px;border:0;cursor:pointer;font-weight:600;
            background: linear-gradient(90deg,#7c3aed,#06b6d4);color:white;box-shadow:0 6px 18px rgba(7,16,39,0.36);
            transition: transform 180ms ease, box-shadow 180ms ease, opacity 180ms;
        }
        .btn:active{transform: translateY(1px) scale(0.995)}
        .btn.secondary{
            background: transparent;border:1px solid rgba(255,255,255,0.06);color:var(--muted);
        }
        .btn.secondary:hover{transform:translateY(-3px);}

        /* small responsive */
        @media (max-width:520px){
            .card{padding:18px;border-radius:14px}
            .logo{width:46px;height:46px}
            h2{font-size:18px}
        }

        /* animated floating ornament */
        .float-ornament{
            position:absolute;right:-40px;top:-40px;width:140px;height:140px;border-radius:22px;pointer-events:none;
            background: radial-gradient(circle at 30% 30%, rgba(124,58,237,0.16), transparent 30%),
                        radial-gradient(circle at 70% 70%, rgba(6,182,212,0.12), transparent 30%);
            filter: blur(18px);opacity:0.9;transform:rotate(12deg);
            animation: bob 6s ease-in-out infinite;
        }
        @keyframes bob{0%{transform:translateY(0) rotate(12deg)}50%{transform:translateY(-8px) rotate(10deg)}100%{transform:translateY(0) rotate(12deg)}}

        /* nice little focus ring for accessibility */
        input:focus, textarea:focus{box-shadow:0 0 0 4px rgba(6,182,212,0.06), 0 6px 24px rgba(2,6,23,0.6)}

    </style>
</head>
<body>
<div class="wrap">
    <div class="card" role="region" aria-label="Note form">
        <div class="float-ornament" aria-hidden="true"></div>
        <div class="header">
            <div class="logo">N</div>
            <div>
                <h2><%-- server-side title --%>
                    <%= (request.getAttribute("note") != null) ? "Edit Note" : "Add Note" %>
                </h2>
                <p class="lead">Quickly add or edit a personal note. Your changes are saved to the notes list.</p>
            </div>
        </div>

        <form action="notes" method="get" autocomplete="off">
            <input type="hidden" name="action" value="<%= (request.getAttribute("note") != null) ? "update" : "insert" %>">
            <% if (request.getAttribute("note") != null) { %>
                <input type="hidden" name="id" value="<%= ((Note)request.getAttribute("note")).getId() %>">
            <% } %>

            <div class="field">
                <label for="title">Title</label>
                <input id="title" type="text" name="title" value="<%= (request.getAttribute("note") != null) ? ((Note)request.getAttribute("note")).getTitle() : "" %>" required>
                <div class="hint">Give your note a short, descriptive title.</div>
            </div>

            <div class="field">
                <label for="content">Content</label>
                <textarea id="content" name="content" rows="6"><%= (request.getAttribute("note") != null) ? ((Note)request.getAttribute("note")).getContent() : "" %></textarea>
                <div class="hint">Write whatever you need — ideas, reminders, to-dos. Markdown is supported if your app parses it.</div>
            </div>

            <div class="actions">
                <input class="btn" type="submit" value="Save">
                <a class="btn secondary" href="notes?action=list" role="button">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>