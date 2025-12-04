<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Notes App</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            font-family: "Poppins", sans-serif;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .container {
            text-align: center;
            color: white;
            animation: fadeIn 2s ease-in-out forwards;
            opacity: 0;
        }

        h1 {
            font-size: 60px;
            margin: 0;
            letter-spacing: 3px;
            animation: slideDown 1.5s ease-out forwards;
        }

        p {
            font-size: 20px;
            margin-top: 10px;
            opacity: 0;
            animation: fadeUp 2s ease-in-out forwards;
            animation-delay: 0.5s;
        }

        .loader {
            margin: 40px auto 0;
            width: 80px;
            height: 80px;
            border: 6px solid rgba(255,255,255,0.3);
            border-top-color: #fff;
            border-radius: 50%;
            animation: spin 1.2s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.9); }
            to { opacity: 1; transform: scale(1); }
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-40px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>

    <script>
        // Redirect to servlet after animation
        setTimeout(function () {
            window.location.href = "notes?action=list";
        }, 3000);  // 3 seconds
    </script>
</head>

<body>
    <div class="container">
        <h1>Notes App</h1>
        <p>Loading your notes...</p>
        <div class="loader"></div>
    </div>
</body>
</html>
