<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Student Registration | Digital Complaint Portal</title>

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
    background: linear-gradient(to right, #43cea2, #185a9d);
}

.register-container{
    width:400px;
    padding:40px;
    border-radius:15px;
    background:white;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

.register-container h2{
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
    border-color:#43cea2;
    box-shadow:0 0 5px rgba(67,206,162,0.4);
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:25px;
    background:#43cea2;
    color:white;
    font-size:16px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#2bbf93;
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
    color:#43cea2;
    text-decoration:none;
    font-weight:600;
}

.footer-text a:hover{
    text-decoration:underline;
}
</style>
</head>

<body>

<div class="register-container">
    <h2>Student Registration</h2>

    <form action="RegisterServlet" method="post" onsubmit="return validateForm()">

        <div class="input-group">
            <label>Full Name</label>
            <input type="text" name="name" id="name" required>
        </div>

        <div class="input-group">
            <label>Email Address</label>
            <input type="email" name="email" id="email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" id="password" required>
        </div>

        <input type="submit" value="Register" class="btn">

    </form>

    <!-- Back to Home Button -->
    <button class="home-btn" onclick="window.location.href='index.jsp'">
        ← Back to Home
    </button>

    <div class="footer-text">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

<script>
function validateForm() {
    var name = document.getElementById("name").value;
    var password = document.getElementById("password").value;

    if (name.length < 3) {
        alert("Name must be at least 3 characters long.");
        return false;
    }

    if (password.length < 6) {
        alert("Password must be at least 6 characters long.");
        return false;
    }

    return true;
}
</script>

</body>
</html>
