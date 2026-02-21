<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
        
        String query = "SELECT * FROM USERS WHERE PHONE=? AND PASSWORD=?";
        PreparedStatement ps = conn.prepareStatement(query);
        ps.setString(1, phone);
        ps.setString(2, password);
        
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            // Setting session attributes for personalization on Dashboard
            session.setAttribute("userPhone", rs.getString("PHONE"));
            session.setAttribute("userName", rs.getString("FULLNAME"));
            session.setAttribute("userEmail", rs.getString("EMAIL"));
            
            response.sendRedirect("Dashboard.jsp");
        } else {
            out.println("<script>alert('Invalid Phone Number or Password'); window.location.href='login.html';</script>");
        }
        
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>