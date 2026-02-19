<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Complaint Submitted</title>
    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: linear-gradient(to right, #4facfe, #00f2fe);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .box {
            background: white;
            padding: 40px;
            border-radius: 12px;
            text-align: center;
            width: 400px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        .check {
            font-size: 60px;
            color: green;
        }

        .btn {
            background: #4facfe;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }

        .btn:hover {
            background: #00c6ff;
        }
    </style>
</head>
<body>

<div class="box">
    <div class="check">✔</div>
    <h2>Complaint Submitted Successfully!</h2>
    <p>Status: <b>Pending</b></p>

    <a href="complaint.jsp" class="btn">Submit Another Complaint</a>
</div>

</body>
</html>
