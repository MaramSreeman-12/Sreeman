<%@ page import="java.sql.*,com.db.DBConnection" %>
<%
Connection con = DBConnection.getConnection();
if(con != null){
    out.println("✅ Database Connected Successfully");
}else{
    out.println("❌ Database Connection Failed");
}
%>