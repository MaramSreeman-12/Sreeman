<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Admin Login | Digital Complaint Portal</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI', sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(to right, #232526, #414345);
}

.admin-container{
    width:380px;
    padding:40px;
    border-radius:15px;
    background:white;
    box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

.admin-container h2{
    text-align:center;
    margin-bottom:25px;
    color:#333;
}

.input-group{
    margin-bottom:18px;
}

.input-group label{
    display:block;
    font-size:14px;
    margin-bottom:6px;
    font-weight:600;
}

.input-group input{
    width:100%;
    padding:10px;
    border-radius:8px;
    border:1px solid #ccc;
    outline:none;
    transition:0.3s;
}

.input-group input:focus{
    border-color:#2c3e50;
    box-shadow:0 0 5px rgba(44,62,80,0.3);
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:25px;
    background:#2c3e50;
    color:white;
    font-size:16px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#1a252f;
}

/* Error box */
.error-box{
    background:#ffe5e5;
    color:#c0392b;
    padding:10px;
    border-radius:8px;
    margin-bottom:15px;
    font-size:14px;
    border:1px solid #c0392b;
}

/* Home button */
.home-btn{
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:25px;
    background:#e0e0e0;
    color:#333;
    font-size:14px;
    cursor:pointer;
    transition:0.3s;
}

.home-btn:hover{
    background:#d6d6d6;
}

.footer-text{
    margin-top:18px;
    text-align:center;
    font-size:14px;
}
</style>
</head>

<body>

<div class="admin-container">
    <h2>Administrator Login</h2>

    <% 
        String error = request.getParameter("error");
        if ("invalid".equals(error)) {
    %>
        <div class="error-box">
            Invalid Username or Password
        </div>
    <% } %>

    <form action="AdminLoginServlet" method="post">

        <div class="input-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <input type="submit" value="Login" class="btn">

    </form>

    <!-- Back to Home -->
    <button class="home-btn" onclick="window.location.href='index.jsp'">
        ← Back to Home
    </button>

    <div class="footer-text">
        Digital Complaint Portal – Admin Panel
    </div>
</div>

</body>
</html>
