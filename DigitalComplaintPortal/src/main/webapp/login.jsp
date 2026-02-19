<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Student Login | Digital Complaint Portal</title>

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
    background: linear-gradient(to right, #667eea, #764ba2);
}

.login-container{
    width:380px;
    padding:40px;
    border-radius:15px;
    background:white;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

.login-container h2{
    text-align:center;
    margin-bottom:25px;
    color:#4a4a4a;
}

.error-box{
    background:#ffe6e6;
    color:#cc0000;
    padding:10px;
    border-radius:6px;
    margin-bottom:15px;
    font-size:14px;
    text-align:center;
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
    border-color:#667eea;
    box-shadow:0 0 5px rgba(102,126,234,0.4);
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:25px;
    background:#667eea;
    color:white;
    font-size:16px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#5a67d8;
}

/* Home Button */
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

.footer-text a{
    color:#667eea;
    text-decoration:none;
    font-weight:600;
}

.footer-text a:hover{
    text-decoration:underline;
}
</style>
</head>

<body>

<div class="login-container">
    <h2>Student Login</h2>

    <% 
        String error = request.getParameter("error");
        if ("1".equals(error)) {
    %>
        <div class="error-box">
            Invalid Email or Password
        </div>
    <% } %>

    <form action="LoginServlet" method="post">

        <div class="input-group">
            <label>Email Address</label>
            <input type="email" name="email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <input type="submit" value="Login" class="btn">

    </form>

    <!-- Back to Home Button -->
    <button class="home-btn" onclick="window.location.href='index.jsp'">
        ← Back to Home
    </button>

    <div class="footer-text">
        Don’t have an account? <a href="register.jsp">Register here</a>
    </div>
</div>

</body>
</html>
