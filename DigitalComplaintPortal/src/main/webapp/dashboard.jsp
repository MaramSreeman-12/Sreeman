<%@ page session="true" %>
<%
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(to right,#1d976c,#93f9b9);
    text-align: center;
    margin:0;
    padding:50px;
}

.box {
    background:white;
    padding:40px;
    width:400px;
    margin:auto;
    border-radius:12px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

a {
    display:block;
    margin:15px 0;
    padding:12px;
    background:#1d976c;
    color:white;
    text-decoration:none;
    border-radius:8px;
}

a:hover {
    background:#148a5f;
}
</style>
</head>

<body>

<div class="box">
    <h2>Welcome, <%= session.getAttribute("user_name") %></h2>

    <a href="complaint.jsp">Submit New Complaint</a>
    <a href="TrackComplaintServlet">Track My Complaints</a>
    <a href="logout.jsp">Logout</a>
</div>

</body>
</html>
