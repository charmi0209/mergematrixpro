<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Security: Ensure user is logged in [cite: 111, 112]
    String userPhone = (String) session.getAttribute("userPhone");
    if (userPhone == null) {
        response.sendRedirect("login.html");
        return;
    }

    String postId = request.getParameter("postId");
    String type = request.getParameter("type");
    String tableName = "product".equalsIgnoreCase(type) ? "PRODUCT_POSTS" : "FREELANCE_POSTS";

    if (postId != null) {
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
            
            // Update status to 'Sold' or 'Completed' [cite: 117, 118]
            String statusValue = "product".equalsIgnoreCase(type) ? "Sold" : "Completed";
            String sql = "UPDATE " + tableName + " SET STATUS = ? WHERE ID = ? AND PHONE = ?";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, statusValue);
            ps.setInt(2, Integer.parseInt(postId));
            ps.setString(3, userPhone);
            
            ps.executeUpdate();
            conn.close();
            
            out.println("<script>alert('Status updated successfully!'); window.location.href='Profile.jsp';</script>");
        } catch (Exception e) {
            out.println("<script>alert('Error: " + e.getMessage() + "'); window.location.href='Profile.jsp';</script>");
        }
    } else {
        response.sendRedirect("Profile.jsp");
    }
%>