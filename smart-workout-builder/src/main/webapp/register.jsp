<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>🔥 BEASTMODE – Register</title>
    <link href="https://fonts.googleapis.com/css2?family=Oswald:wght@400;500;600;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .register-container {
            max-width: 450px;
            margin: 80px auto;
            background: #1e1e1e;
            padding: 35px 30px;
            border-radius: 0;
            box-shadow: 0 0 0 2px #333, 0 20px 40px rgba(0,0,0,0.8);
            border-left: 8px solid #ff3a1a;
        }
        .register-container h2 {
            font-family: 'Oswald', sans-serif;
            text-align: center;
            color: #ff5722;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 2.2rem;
            margin-bottom: 25px;
        }
        .register-container label {
            color: #ddd;
            text-transform: uppercase;
            font-weight: 600;
            font-size: 0.9rem;
            display: block;
            margin-bottom: 5px;
        }
        .register-container input {
            width: 100%;
            background: #2a2a2a;
            border: 2px solid #444;
            border-radius: 0;
            padding: 14px 16px;
            color: white;
            font-size: 1rem;
            margin-bottom: 20px;
            box-sizing: border-box;
        }
        .register-container input:focus {
            border-color: #ff3a1a;
            box-shadow: 0 0 10px rgba(255,58,26,0.3);
            outline: none;
        }
        .register-container button {
            width: 100%;
            background: linear-gradient(135deg, #ff3a1a, #c00000);
            border: 1px solid #ff9900;
            padding: 16px;
            font-size: 1.3rem;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-top: 10px;
            color: white;
            cursor: pointer;
            font-family: 'Oswald', sans-serif;
        }
        .register-container button:hover {
            background: linear-gradient(135deg, #ff5722, #d00000);
            box-shadow: 0 0 15px #ff3a1a;
        }
        .error-message {
            color: #ff3a1a;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
            text-transform: uppercase;
        }
    </style>
</head>
<body>
<header>
    <h1>🔥 BEASTMODE</h1>
    <p>JOIN THE IRON ARMY</p>
</header>
<main>
    <div class="register-container">
        <h2>REGISTER</h2>
        <form action="register" method="post">
            <label>FULL NAME</label>
            <input type="text" name="fullName" required>
            <label>USERNAME</label>
            <input type="text" name="username" required>
            <label>PASSWORD</label>
            <input type="password" name="password" required>
            <label>CONFIRM PASSWORD</label>
            <input type="password" name="confirmPassword" required>
            <button type="submit">CREATE ACCOUNT</button>
        </form>
        <div class="error-message">${erreur != null ? erreur : ""}</div>
        <p style="text-align:center; margin-top:20px; color:#666;">
            <a href="login.jsp" style="color:#ff9900; text-decoration:none;">BACK TO LOGIN</a>
        </p>
    </div>
</main>
<footer>
    <p>&copy; 2026 BEASTMODE. NO PAIN, NO GAIN.</p>
</footer>
</body>
</html>