<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<%
    // Check if user is logged in
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Submit Complaint</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #43cea2, #185a9d);
            margin: 0;
        }

        .container {
            width: 60%;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            color: #185a9d;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
        }

        input, select, textarea {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            margin-top: 15px;
            width: 100%;
            padding: 12px;
            background: #185a9d;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        button:hover {
            background: #0f3c63;
        }

        .track-btn {
            background: #28a745;
        }

        .track-btn:hover {
            background: #1e7e34;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Submit Complaint</h2>

    <!-- Complaint Form -->
    <form action="ComplaintServlet" method="post">

        <label>Name</label>
        <input type="text" name="student_name" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>Mobile</label>
        <input type="text" name="mobile" required>

        <label>Category</label>
        <select name="category" required>
            <option value="">Select Category</option>
            <option>Academic</option>
            <option>Infrastructure</option>
            <option>Hostel</option>
            <option>Transport</option>
            <option>Faculty</option>
            <option>Other</option>
        </select>

        <label>Department</label>
        <select name="department" required>
            <option value="">Select Department</option>
            <option>CSE</option>
            <option>ECE</option>
            <option>EEE</option>
            <option>Mechanical</option>
            <option>Civil</option>
            <option>Administration</option>
        </select>

        <label>Title</label>
        <input type="text" name="title" required>

        <label>Description</label>
        <textarea name="complaint" rows="5" required></textarea>

        <button type="submit">Submit Complaint</button>

    </form>

    <!-- Track Complaint Section -->
    <hr>

    <div style="text-align:center; margin-top:20px;">
        <h3>Want to Check Previous Complaints?</h3>

        <form action="TrackComplaintServlet" method="get">
            <button type="submit" class="track-btn">
                Track My Previous Complaints
            </button>
        </form>
    </div>

</div>

</body>
</html>
