<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>

<%
    // Admin session check
    if(session.getAttribute("admin") == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    int total = 0, pending = 0, resolved = 0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard | Digital Complaint Portal</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI', sans-serif;
    background:#f4f6f9;
}

/* ===== HEADER ===== */
.header{
    background:#1f2d3d;
    color:white;
    padding:15px 30px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.header h2{
    margin:0;
}

.logout{
    background:#e74c3c;
    color:white;
    padding:8px 15px;
    text-decoration:none;
    border-radius:6px;
    font-size:14px;
}

.logout:hover{ background:#c0392b; }

/* ===== DASHBOARD CARDS ===== */
.cards{
    display:flex;
    gap:20px;
    padding:20px;
}

.card{
    flex:1;
    background:white;
    padding:20px;
    border-radius:12px;
    box-shadow:0 5px 10px rgba(0,0,0,0.1);
    text-align:center;
}

.card h3{ margin:10px 0; }
.total{ color:#3498db; }
.pending{ color:#f39c12; }
.resolved{ color:#27ae60; }

/* ===== FILTER ===== */
.filter-box{
    text-align:center;
    margin:10px;
}

select{
    padding:8px 15px;
    border-radius:6px;
}

/* ===== TABLE ===== */
table{
    width:95%;
    margin:20px auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0 5px 10px rgba(0,0,0,0.1);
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

tr.pending-row{ background:#fff8e1; }
tr.resolved-row{ background:#e8f5e9; }

button{
    padding:5px 10px;
    border:none;
    border-radius:4px;
    cursor:pointer;
}

.save-btn{ background:#3498db; color:white; }
.delete-btn{ background:#e74c3c; color:white; }

button:hover{ opacity:0.9; }
</style>

<script>
function filterStatus(){
    let filter = document.getElementById("statusFilter").value;
    let rows = document.querySelectorAll("tbody tr");

    rows.forEach(row => {
        if(filter === "All" || row.dataset.status === filter){
            row.style.display = "";
        }else{
            row.style.display = "none";
        }
    });
}
</script>

</head>

<body>

<!-- HEADER -->
<div class="header">
    <h2>Admin Dashboard</h2>
    <a href="AdminLogoutServlet" class="logout">Logout</a>
</div>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rsCount = st.executeQuery("SELECT status, COUNT(*) cnt FROM complaint GROUP BY status");

while(rsCount.next()){
    total += rsCount.getInt("cnt");
    if("Pending".equalsIgnoreCase(rsCount.getString("status"))) pending = rsCount.getInt("cnt");
    if("Resolved".equalsIgnoreCase(rsCount.getString("status"))) resolved = rsCount.getInt("cnt");
}
%>

<!-- DASHBOARD CARDS -->
<div class="cards">
    <div class="card total">
        <h3>Total Complaints</h3>
        <h1><%=total%></h1>
    </div>

    <div class="card pending">
        <h3>Pending</h3>
        <h1><%=pending%></h1>
    </div>

    <div class="card resolved">
        <h3>Resolved</h3>
        <h1><%=resolved%></h1>
    </div>
</div>

<!-- FILTER -->
<div class="filter-box">
    <label>Filter by Status:</label>
    <select id="statusFilter" onchange="filterStatus()">
        <option>All</option>
        <option>Pending</option>
        <option>Resolved</option>
    </select>
</div>

<!-- TABLE -->
<table>
<thead>
<tr>
    <th>ID</th>
    <th>User</th>
    <th>Title</th>
    <th>Department</th>
    <th>Status</th>
    <th>Update</th>
    <th>Delete</th>
</tr>
</thead>

<tbody>

<%
ResultSet rs = st.executeQuery("SELECT * FROM complaint");

while(rs.next()){
    String status = rs.getString("status");
    String rowClass = status.equals("Resolved") ? "resolved-row" : "pending-row";
%>

<tr class="<%=rowClass%>" data-status="<%=status%>">
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("student_name")%></td>
    <td><%=rs.getString("title")%></td>
    <td><%=rs.getString("department")%></td>
    <td><b><%=status%></b></td>

    <td>
        <form action="UpdateStatusServlet" method="post">
            <input type="hidden" name="id" value="<%=rs.getInt("id")%>">
            <select name="status">
                <option <%=status.equals("Pending")?"selected":""%>>Pending</option>
                <option <%=status.equals("Resolved")?"selected":""%>>Resolved</option>
            </select>
            <button class="save-btn">Save</button>
        </form>
    </td>

    <td>
        <form action="DeleteComplaintServlet" method="post"
              onsubmit="return confirm('Delete this complaint?');">
            <input type="hidden" name="id" value="<%=rs.getInt("id")%>">
            <button class="delete-btn">Delete</button>
        </form>
    </td>
</tr>

<%
}
%>

</tbody>
</table>

</body>
</html>
