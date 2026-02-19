<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Digital Complaint Portal</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #11998e, #38ef7d);
    min-height:100vh;
    display:flex;
    flex-direction:column;
}

/* ===== HERO SECTION ===== */
.hero{
    flex:1;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    text-align:center;
    color:white;
    padding:40px 20px;
}

.hero h1{
    font-size:45px;
    margin-bottom:15px;
    letter-spacing:1px;
}

.hero p{
    font-size:18px;
    font-style:italic;
    margin-bottom:40px;
    opacity:0.9;
}

/* ===== BUTTONS ===== */
.buttons{
    display:flex;
    flex-wrap:wrap;
    gap:15px;
    justify-content:center;
}

.buttons a{
    text-decoration:none;
    padding:14px 30px;
    border-radius:50px;
    font-size:16px;
    font-weight:600;
    transition:0.3s ease;
    min-width:180px;
}

.student-login{
    background:white;
    color:#11998e;
}

.student-register{
    background:#004d40;
    color:white;
}

.admin-portal{
    background:#2c3e50;
    color:white;
}

.buttons a:hover{
    transform:translateY(-4px);
    box-shadow:0 8px 20px rgba(0,0,0,0.3);
}

/* ===== FEATURES SECTION ===== */
.features{
    background:white;
    padding:60px 20px;
    text-align:center;
}

.features h2{
    margin-bottom:40px;
    font-size:28px;
    color:#333;
}

.feature-container{
    display:flex;
    flex-wrap:wrap;
    justify-content:center;
    gap:30px;
}

.feature-box{
    width:280px;
    padding:25px;
    border-radius:15px;
    background:#f9f9f9;
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
    transition:0.3s;
}

.feature-box:hover{
    transform:translateY(-8px);
    box-shadow:0 12px 25px rgba(0,0,0,0.15);
}

.feature-box h3{
    margin-bottom:15px;
    font-size:18px;
}

.feature-box p{
    font-size:14px;
    color:#555;
}

/* ===== FOOTER ===== */
footer{
    background:#004d40;
    color:white;
    text-align:center;
    padding:15px;
    font-size:14px;
}

/* ===== RESPONSIVE ===== */
@media(max-width:768px){
    .hero h1{
        font-size:32px;
    }

    .buttons{
        flex-direction:column;
    }

    .buttons a{
        width:100%;
    }
}
</style>
</head>

<body>

<!-- HERO SECTION -->
<div class="hero">
    <h1>Digital Complaint Portal</h1>
    <p>“Your Voice Matters — We Listen, We Resolve, We Improve.”</p>

    <div class="buttons">
        <a href="login.jsp" class="student-login">Student Login</a>
        <a href="register.jsp" class="student-register">Student Register</a>
        <a href="adminLogin.jsp" class="admin-portal">Administrator Portal</a>
    </div>
</div>

<!-- FEATURES SECTION -->
<div class="features">
    <h2>Portal Features</h2>

    <div class="feature-container">

        <div class="feature-box">
            <h3>📩 Easy Complaint Submission</h3>
            <p>Submit complaints anytime through a simple and user-friendly interface.</p>
        </div>

        <div class="feature-box">
            <h3>🔍 Real-Time Tracking</h3>
            <p>Track complaint progress and receive status updates instantly.</p>
        </div>

        <div class="feature-box">
            <h3>🔒 Secure & Transparent</h3>
            <p>Data protection with transparent resolution workflow.</p>
        </div>

        <div class="feature-box">
            <h3>⚡ Fast Resolution</h3>
            <p>Efficient complaint handling by authorized administrators.</p>
        </div>

    </div>
</div>

<footer>
    © 2026 Digital Complaint Portal | Developed for College Project
</footer>

</body>
</html>
