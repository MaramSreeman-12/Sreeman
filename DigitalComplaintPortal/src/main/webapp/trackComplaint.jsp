<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>
<%@ page session="true" %>

<%
    // Session Check
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer userId = (Integer) session.getAttribute("user_id");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Track My Complaints</title>

    <style>
        body{
            font-family: Arial;
            background: linear-gradient(to right, #43cea2, #185a9d);
            margin: 0;
        }

        .container{
            width: 80%;
            margin: 40px auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.3);
        }

        h2{
            text-align:center;
            color:#185a9d;
        }

        table{
            width:100%;
            border-collapse: collapse;
            margin-top:20px;
        }

        th, td{
            padding:10px;
            border:1px solid #ddd;
            text-align:center;
        }

        th{
            background:#2c3e50;
            color:white;
        }

        tr:nth-child(even){
            background:#f2f2f2;
        }

        .pending{
            color:orange;
            font-weight:bold;
        }

        .resolved{
            color:green;
            font-weight:bold;
        }

        .back-btn{
            margin-top:20px;
            text-align:center;
        }

        .back-btn a{
            text-decoration:none;
            padding:10px 20px;
            background:#185a9d;
            color:white;
            border-radius:5px;
        }

        .back-btn a:hover{
            background:#0f3c63;
        }
    </style>
</head>

<body>

<div class="container">

<h2>My Complaint Status</h2>

<table>
<tr>
    <th>ID</th>
    <th>Category</th>
    <th>Department</th>
    <th>Title</th>
    <th>Status</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;
boolean hasData = false;

try {
    con = DBConnection.getConnection();
    ps = con.prepareStatement("SELECT * FROM complaint WHERE user_id=? ORDER BY id DESC");
    ps.setInt(1, userId);
    rs = ps.executeQuery();

    while(rs.next()){
        hasData = true;
        String status = rs.getString("status");
        String statusClass = status.equalsIgnoreCase("Resolved") ? "resolved" : "pending";
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("category")%></td>
    <td><%=rs.getString("department")%></td>
    <td><%=rs.getString("title")%></td>
    <td class="<%=statusClass%>"><%=status%></td>
</tr>

<%
    }

    if(!hasData){
%>
<tr>
    <td colspan="5">No complaints found.</td>
</tr>
<%
    }

} catch(Exception e){
    e.printStackTrace();
}
finally{
    if(rs!=null) try{ rs.close(); }catch(Exception e){}
    if(ps!=null) try{ ps.close(); }catch(Exception e){}
    if(con!=null) try{ con.close(); }catch(Exception e){}
}
%>

</table>

<div class="back-btn">
    <a href="complaint.jsp">Back to Submit Complaint</a>
</div>

</div>

</body>
</html>
