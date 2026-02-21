<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String fullname = request.getParameter("fullname");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
        
        String query = "INSERT INTO USERS (FULLNAME, EMAIL, PHONE, PASSWORD) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(query);
        ps.setString(1, fullname);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, password);
        
        int result = ps.executeUpdate();
        
        if (result > 0) {
            out.println("<script>alert('Registration Successful! Please Login.'); window.location.href='login.html';</script>");
        } else {
            out.println("<script>alert('Registration Failed. Please try again.'); window.location.href='register.html';</script>");
        }
        
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>