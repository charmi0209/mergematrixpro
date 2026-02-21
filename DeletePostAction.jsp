<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Security check: Ensure user is logged in
    String userPhone = (String) session.getAttribute("userPhone");
    if (userPhone == null) {
        response.sendRedirect("login.html");
        return;
    }

    String postId = request.getParameter("postId");
    String type = request.getParameter("type");
    String tableName = "";

    // Determine which table to delete from based on the type
    if ("freelance".equalsIgnoreCase(type)) {
        tableName = "FREELANCE_POSTS";
    } else if ("product".equalsIgnoreCase(type)) {
        tableName = "PRODUCT_POSTS";
    }

    if (!tableName.isEmpty() && postId != null) {
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
            
            // Delete the post ensuring it belongs to the logged-in user for security
            String sql = "DELETE FROM " + tableName + " WHERE ID = ? AND PHONE = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(postId));
            ps.setString(2, userPhone);
            
            int result = ps.executeUpdate();
            
            if (result > 0) {
                out.println("<script>alert('Post deleted successfully!'); window.location.href='Profile.jsp';</script>");
            } else {
                out.println("<script>alert('Error: Could not delete post.'); window.location.href='Profile.jsp';</script>");
            }
            
            conn.close();
        } catch (Exception e) {
            out.println("<script>alert('Error: " + e.getMessage() + "'); window.location.href='Profile.jsp';</script>");
        }
    } else {
        response.sendRedirect("Profile.jsp");
    }
%>