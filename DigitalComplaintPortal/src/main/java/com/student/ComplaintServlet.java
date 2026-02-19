package com.student;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnection;

@WebServlet("/ComplaintServlet")
public class ComplaintServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;
        PreparedStatement ps = null;

        try {

            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("user_id") == null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }

            int userId = (int) session.getAttribute("user_id");

            String name = request.getParameter("student_name");
            String email = request.getParameter("email");
            String mobile = request.getParameter("mobile");
            String category = request.getParameter("category");
            String department = request.getParameter("department");
            String title = request.getParameter("title");
            String complaint = request.getParameter("complaint");

            con = DBConnection.getConnection();

            String sql = "INSERT INTO complaint " +
                    "(user_id, student_name, email, mobile, category, department, title, complaint, status) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            ps = con.prepareStatement(sql);

            ps.setInt(1, userId);
            ps.setString(2, name);
            ps.setString(3, email);
            ps.setString(4, mobile);
            ps.setString(5, category);
            ps.setString(6, department);
            ps.setString(7, title);
            ps.setString(8, complaint);
            ps.setString(9, "Pending");

            ps.executeUpdate();

            response.sendRedirect(request.getContextPath() + "/complaintsuccess.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/error.jsp");
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
