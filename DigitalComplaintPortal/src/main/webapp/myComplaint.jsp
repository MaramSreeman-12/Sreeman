<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>

<%
HttpSession sessionObj = request.getSession(false);

if(sessionObj == null || sessionObj.getAttribute("user_id") == null){
    response.sendRedirect("login.jsp");
    return;
}

int userId = (int) sessionObj.getAttribute("user_id");
%>

<html>
<head>
<title>My Complaints</title>

<style>
body{
    font-family: Arial;
    background:#f4f6f9;
}

h2{
    text-align:center;
}

table{
    width:90%;
    margin:auto;
    border-collapse:collapse;
    background:white;
}

th, td{
    padding:10px;
    border:1px solid #ddd;
    text-align:center;
}

th{
    background:#34495e;
    color:white;
}

.pending{
    background-color:#fff3cd;
}

.resolved{
    background-color:#d4edda;
}
</style>
</head>

<body>

<h2>My Complaints Status</h2>

<table>
<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Complaint</th>
    <th>Status</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    con = DBConnection.getConnection();
    String sql = "SELECT * FROM complaint WHERE user_id=?";
    ps = con.prepareStatement(sql);
    ps.setInt(1, userId);
    rs = ps.executeQuery();

    while(rs.next()) {

        String status = rs.getString("status");
        String rowClass = status.equalsIgnoreCase("Resolved") ? "resolved" : "pending";
%>

<tr class="<%=rowClass%>">
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("title")%></td>
    <td><%=rs.getString("complaint")%></td>
    <td><b><%=status%></b></td>
</tr>

<%
    }
} catch(Exception e){
    e.printStackTrace();
}
%>

</table>

</body>
</html>
